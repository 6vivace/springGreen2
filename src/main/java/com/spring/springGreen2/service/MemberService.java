package com.spring.springGreen2.service;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

import javax.inject.Inject;

import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.spring.springGreen2.dao.MemberDAO;
import com.spring.springGreen2.util.EncryptUtil;
import com.spring.springGreen2.vo.MemberVO;

@Service
public class MemberService {

	@Inject
	MemberDAO dao;



	//1. 중복 체크 및 필수값 검증을 수행하는 공통 메서드 (새로 삽입)
	@SuppressWarnings("unused")
	private String validateJoin(MemberVO vo) {
	if (vo == null || StringUtils.isAnyBlank(vo.getLoginId(), vo.getPassword(), vo.getName(), vo.getEmail())) {
	       return "invalidInput";
	  }
	  // 객체 전체를 가져오는 find보다 존재 여부(count)만 확인하는 게 더 빠릅니다.
	  if (dao.countByLoginId(vo.getLoginId()) > 0) {
	    return "duplicateLoginId";
	  }
	  if (dao.countByEmail(vo.getEmail()) > 0) {
	    return "duplicateEmail";
	  }
	  return null; // 에러 없음
	}
	
	//2. 비밀번호 암호화 공통 메서드 (새로 삽입)
	@SuppressWarnings("unused")
	private void encryptPassword(MemberVO vo) {
	  vo.setPassword(EncryptUtil.sha256Hex(vo.getPassword()));
	  vo.setPassword(null); // 보안을 위해 원본 비밀번호는 삭제
	}
	
	
	/**
	 * 가입 + 프로필 사진 저장(학습용).
	 *
	 * @param uploadDir 예: ServletContext.getRealPath("/resources/data/member/")
	 */
	@Transactional
	public String join(MemberVO vo, MultipartFile photoFile, String uploadDir) throws IOException {
		// 1.필수 값 체크
		if (vo == null || StringUtils.isAnyBlank(vo.getLoginId(), vo.getPassword(), vo.getName(), vo.getEmail())) {
			return "invalidInput";
		}
		// 2.아이디 중복 체크
		if (dao.findByLoginId(vo.getLoginId()) != null) {
			return "duplicateLoginId";
		}
		
//		  if (dao.findByEmail(vo.getEmail()) != null) { return "duplicateEmail"; }
		 
		// 3.사진 처리
		String savedName = "noimage.jpg";
		if (photoFile != null && photoFile.getOriginalFilename() != null && !photoFile.getOriginalFilename().isEmpty()) {
			savedName = saveProfilePhoto(photoFile, uploadDir, vo.getLoginId());
		}
		vo.setPhoto(savedName);

		// 4.비밀번호 암호화 후 저장
		vo.setPassword(EncryptUtil.sha256Hex(vo.getPassword()));
//		vo.setPassword(null);
		
		// 5.DB저장
		dao.insertMember(vo);
		return null;
	}

	public MemberVO login(MemberVO vo) {
		if (vo == null || StringUtils.isAnyBlank(vo.getLoginId(), vo.getPassword())) {
			return null;
		}
		MemberVO member = dao.findByLoginId(vo.getLoginId());
		if (member == null) {
			return null;
		}
		
		// 1. 입력받은 평문 비밀번호를 암호화
		String hash = EncryptUtil.sha256Hex(vo.getPassword());
		
		// 2. DB에서 가져온 값과 비교 (getPasswordHash 대신 getPassword 사용)
    // 만약 DB에서 가져온 멤버 객체의 password 필드에 암호문이 담겨있어야 합니다.
		if (!hash.equals(member.getPassword())) {
			return null;
		}
		
		// 3. 성공 시 보안을 위해 비번 필드 초기화
		member.setPassword(null);
//		member.setPasswordHash(null);
		return member;
	}

	public boolean existsLoginId(String loginId) {
		if (StringUtils.isBlank(loginId)) return false;
		return dao.countByLoginId(loginId) > 0;
	}

	public boolean existsEmail(String email) {
		if (StringUtils.isBlank(email)) return false;
		return dao.countByEmail(email) > 0;
	}

	private String saveProfilePhoto(MultipartFile photoFile, String uploadDir, String loginId) throws IOException {
		String original = photoFile.getOriginalFilename();
		String ext = "";
		int dot = original.lastIndexOf('.');
		if (dot != -1) {
			ext = original.substring(dot);
		}
		String savedName = loginId + "_" + UUID.randomUUID().toString().substring(0, 8) + ext;

		if (uploadDir == null) {
			throw new IllegalArgumentException("uploadDir must not be null");
		}
		File dir = new File(uploadDir);
		if (!dir.exists()) {
			dir.mkdirs();
		}
		File dest = new File(dir, savedName);
		photoFile.transferTo(dest);
		return savedName;
	}
}
