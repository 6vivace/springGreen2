package com.spring.springGreen2.service;

import javax.inject.Inject;

import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;

import com.spring.springGreen2.dao.MemberDAO;
import com.spring.springGreen2.util.EncryptUtil;
import com.spring.springGreen2.vo.MemberVO;

@Service
public class MemberService {

	@Inject
	MemberDAO dao;

	/**
	 * @return 오류 코드(duplicateLoginId, duplicateEmail, invalidInput) 또는 null이면 성공
	 */
	public String join(MemberVO vo) {
		if (vo == null || StringUtils.isAnyBlank(vo.getLoginId(), vo.getPassword(), vo.getName(), vo.getEmail())) {
			return "invalidInput";
		}
		if (dao.findByLoginId(vo.getLoginId()) != null) {
			return "duplicateLoginId";
		}
		if (dao.findByEmail(vo.getEmail()) != null) {
			return "duplicateEmail";
		}
		vo.setPasswordHash(EncryptUtil.sha256Hex(vo.getPassword()));
		vo.setPassword(null);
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
		String hash = EncryptUtil.sha256Hex(vo.getPassword());
		if (!hash.equals(member.getPasswordHash())) {
			return null;
		}
		member.setPassword(null);
		member.setPasswordHash(null);
		return member;
	}
}
