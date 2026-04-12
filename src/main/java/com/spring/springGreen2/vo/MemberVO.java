package com.spring.springGreen2.vo;

import java.util.Date;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString(exclude = { "password", "passwordHash" })
public class MemberVO {

	private Long id;
	private String loginId;
	private String password;
	private String passwordHash;
	private String name;
	private String email;
	private Date joinedAt;
}
