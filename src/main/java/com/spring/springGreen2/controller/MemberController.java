package com.spring.springGreen2.controller;

import javax.inject.Inject;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spring.springGreen2.service.MemberService;
import com.spring.springGreen2.vo.MemberVO;

@Controller
@RequestMapping("/member")
public class MemberController {

	@Inject
	MemberService service;

	@GetMapping("/memberJoin")
	public String joinForm() {
		return "member/memberJoin";
	}

	@PostMapping("/memberJoin")
	public String join(MemberVO vo, Model model) {
		String err = service.join(vo);
		if (err != null) {
			model.addAttribute("joinErrorMessage", MessageController.joinErrorText(err));
			return "member/memberJoin";
		}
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
	public String login(MemberVO vo, HttpSession session, Model model) {
		MemberVO loginUser = service.login(vo);
		if (loginUser != null) {
			session.setAttribute("user", loginUser);
			return "redirect:/";
		}
		model.addAttribute("loginError", MessageController.text(MessageController.KEY_LOGIN_FAIL));
		return "member/memberLogin";
	}

	@GetMapping("/memberLogout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}
}
