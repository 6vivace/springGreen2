package com.spring.springGreen2.controller;

import java.io.IOException;
import java.util.UUID;
import java.util.concurrent.TimeUnit;

import javax.inject.Inject;
import javax.mail.MessagingException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.spring.springGreen2.service.MailService;
import com.spring.springGreen2.service.MemberService;
import com.spring.springGreen2.vo.MemberVO;

@Controller
@RequestMapping("/member")
public class MemberController {

	private static final String SESSION_EMAIL_CERT_KEY = "emailCertKey";
	private static final String SESSION_EMAIL_CERT_CREATED_AT = "emailCertCreatedAt";
	private static final String SESSION_EMAIL_CERT_VERIFIED_EMAIL = "emailCertVerifiedEmail";
	private static final long EMAIL_CERT_TTL_MILLIS = TimeUnit.MINUTES.toMillis(5);

	@Inject
	MemberService service;

	@Inject
	MailService mailService;

	@GetMapping("/memberJoin")
	public String joinForm() {
		return "member/memberJoin";
	}
	
	//아이디 중복 확인
	@ResponseBody
	@GetMapping(value = "/midExists", produces = "text/plain; charset=utf-8")
	public String midExists(@RequestParam("loginId") String loginId) {
	  // DB 연결 전이므로 무조건 "0" (중복 없음) 반환
	  // 나중에 DB 연결 시: return service.existsMid(mid) ? "1" : "0";
		boolean exists = service.existsLoginId(loginId); 
    return exists ? "1" : "0";
	}
	
	//닉네임 중복 확인
	@ResponseBody
	@GetMapping(value = "/nickNameExists", produces = "text/plain; charset=utf-8")
	public String nickNameExists(@RequestParam("nickName") String nickName) {
	  return "0";
	}

	@PostMapping("/memberJoin")
	public String join(MemberVO vo, MultipartFile photoFile, HttpServletRequest request, HttpSession session, Model model)
	    throws IOException {
    
    // 세션에서 인증된 이메일 가져오기
    String verifiedEmail = (String) session.getAttribute(SESSION_EMAIL_CERT_VERIFIED_EMAIL);
    
    // 디버깅 로그 추가 (콘솔에서 확인용)
		  System.out.println("가입시도 VO 메일: [" + (vo != null ? vo.getEmail() : "null") + "]");
		  System.out.println("세션 저장 메일: [" + verifiedEmail + "]");

    // 이메일 비교 시 trim() 추가하여 공백 제거 후 비교
    if (verifiedEmail == null || vo == null || vo.getEmail() == null || 
      !vo.getEmail().trim().equals(verifiedEmail.trim())) {
      
      model.addAttribute("joinErrorMessage", "이메일 인증 정보가 일치하지 않습니다. 다시 인증해주세요.");
      // 비밀번호가 지워지는 원인: 다시 폼으로 리턴하기 때문
      return "member/memberJoin"; 
    }
    
    // 2. [선택사항 처리] 클라이언트에서 넘어온 데이터 가공
    String[] hobbies = request.getParameterValues("hobby");
    if (hobbies != null) {
        vo.setHobby(String.join("/", hobbies)); // ex) 등산/운동/독서
    }
    
    // [중요] 디버깅 로그를 통해 값이 진짜 넘어오는지 확인하세요!
//	    System.out.println("가입 시도 - 비밀번호 값: " + vo.getPassword());

    // 실제 가입 서비스 호출
    String uploadDir = request.getSession().getServletContext().getRealPath("/resources/data/member/");
    String err = service.join(vo, photoFile, uploadDir);
    
    if (err != null) {
//	        System.out.println("가입 서비스 에러: " + err);
        model.addAttribute("joinErrorMessage", "가입 처리 중 오류가 발생했습니다: " + err);
        model.addAttribute("memberVO", vo);
        return "member/memberJoin";
    }
    
    session.removeAttribute(SESSION_EMAIL_CERT_VERIFIED_EMAIL);
    return "redirect:/member/memberLogin?joined=1";
	}

	@GetMapping("/memberLogin")
	public String loginForm(@RequestParam(value = "joined", required = false) String joined, Model model) {
		if ("1".equals(joined)) {
			model.addAttribute("loginInfo", MessageController.text(MessageController.KEY_LOGIN_AFTER_JOIN));
		}
		return "member/memberLogin";
	}

	@PostMapping("/memberLogin")
	public String login(MemberVO vo, String idSave, HttpServletResponse response, HttpSession session, Model model) {
    MemberVO loginUser = service.login(vo);
		
		if (loginUser != null) {
			// 1. 쿠키 처리 (아이디 저장)
      Cookie cookieMid = new Cookie("cMid", loginUser.getLoginId());
      cookieMid.setPath("/");
      if("on".equals(idSave)) cookieMid.setMaxAge(60*60*24*7);
      else cookieMid.setMaxAge(0);
      response.addCookie(cookieMid);
			
      // 2. 세션 처리 (여기에 level 정보를 정확히 매핑)
			session.setAttribute("user", loginUser);
			session.setAttribute("sLevel", loginUser.getLevel());
			
			String strLevel = "";
      if(loginUser.getLevel() == 0) strLevel = "관리자";
      else if(loginUser.getLevel() == 1) strLevel = "우수회원";
      else if(loginUser.getLevel() == 2) strLevel = "정회원";
      else if(loginUser.getLevel() == 3) strLevel = "준회원";
      session.setAttribute("strLevel", strLevel);
			return "redirect:/";
		}
		model.addAttribute("loginError", MessageController.text(MessageController.KEY_LOGIN_FAIL));
		return "member/memberLogin";
	}

	@ResponseBody
	@GetMapping("/loginIdExists")
	public int loginIdExists(@RequestParam("loginId") String loginId) {
		return service.existsLoginId(loginId) ? 1 : 0;
	}

	@ResponseBody
	@GetMapping("/emailExists")
	public int emailExists(@RequestParam("email") String email) {
		return service.existsEmail(email) ? 1 : 0;
	}

	@ResponseBody
	@PostMapping("/emailCertSend")
	public int emailCertSend(HttpSession session, @RequestParam("email") String email) {
		String key = UUID.randomUUID().toString().substring(0, 8);
		session.setAttribute(SESSION_EMAIL_CERT_KEY, key);
		session.setAttribute(SESSION_EMAIL_CERT_CREATED_AT, System.currentTimeMillis());
		session.removeAttribute(SESSION_EMAIL_CERT_VERIFIED_EMAIL);

		try {
			mailService.sendText(email, "이메일 인증키 안내", "인증키: " + key + "\n(유효시간 5분)");
			return 1;
		} catch (MessagingException e) {
			return 0;
		}
	}

	@ResponseBody
	@PostMapping("/emailCertVerify")
	public int emailCertVerify(HttpSession session, @RequestParam("email") String email, @RequestParam("key") String key) {
		String savedKey = (String) session.getAttribute(SESSION_EMAIL_CERT_KEY);
		Long createdAt = (Long) session.getAttribute(SESSION_EMAIL_CERT_CREATED_AT);
		if (savedKey == null || createdAt == null) return 0;

		if (System.currentTimeMillis() - createdAt > EMAIL_CERT_TTL_MILLIS) {
			session.removeAttribute(SESSION_EMAIL_CERT_KEY);
			session.removeAttribute(SESSION_EMAIL_CERT_CREATED_AT);
			session.removeAttribute(SESSION_EMAIL_CERT_VERIFIED_EMAIL);
			return 0;
		}
		if (!savedKey.equals(key)) return 0;

		session.setAttribute(SESSION_EMAIL_CERT_VERIFIED_EMAIL, email);
		session.removeAttribute(SESSION_EMAIL_CERT_KEY);
		session.removeAttribute(SESSION_EMAIL_CERT_CREATED_AT);
		return 1;
	}

	@GetMapping("/memberLogout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}
}
