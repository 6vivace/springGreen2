package com.spring.springGreen2.dao;

import com.spring.springGreen2.vo.MemberVO;

public interface MemberDAO {

	void insertMember(MemberVO vo);

	MemberVO findByLoginId(String loginId);

	MemberVO findByEmail(String email);

	int countByLoginId(String loginId);

	int countByEmail(String email);
}
