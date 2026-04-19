package com.spring.springGreen2.vo;

import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString(exclude = "password")
//@ToString(exclude = { "password", "passwordHash" })
public class MemberVO {

	private int idx;
	private String loginId;
	private String password;
//	private String passwordHash;
	private String name;
	private String nickName;
	private String email;
	
	private String photo;
	private String gender;
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private Date birthday;
	private String tel;
	private String address;
	private String hobby;
	private String content;

	private int level;
	private int point;
	private int todayCnt;
	private Date lastDate;
	private Date startDate;
	private int visitCnt;
	private String userInfor;
	private String userDel;
}
