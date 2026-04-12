package com.spring.springGreen2.controller;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * 화면에 보여 줄 문구를 한곳에서 관리합니다. (회원/공통 알림 등)
 */
@Controller
@RequestMapping("/message")
public class MessageController {

	public static final String KEY_LOGIN_AFTER_JOIN = "login.afterJoin";
	public static final String KEY_LOGIN_FAIL = "login.fail";
	public static final String KEY_JOIN_DUPLICATE_LOGIN_ID = "join.duplicateLoginId";
	public static final String KEY_JOIN_DUPLICATE_EMAIL = "join.duplicateEmail";
	public static final String KEY_JOIN_INVALID_INPUT = "join.invalidInput";

	private static final Map<String, String> MESSAGES;

	static {
		Map<String, String> m = new HashMap<>();
		m.put(KEY_LOGIN_AFTER_JOIN, "회원가입이 완료되었습니다. 로그인해 주세요.");
		m.put(KEY_LOGIN_FAIL, "아이디 또는 비밀번호가 올바르지 않습니다.");
		m.put(KEY_JOIN_DUPLICATE_LOGIN_ID, "이미 사용 중인 아이디입니다.");
		m.put(KEY_JOIN_DUPLICATE_EMAIL, "이미 사용 중인 이메일입니다.");
		m.put(KEY_JOIN_INVALID_INPUT, "필수 항목을 모두 입력해 주세요.");
		MESSAGES = Collections.unmodifiableMap(m);
	}

	/**
	 * 메시지 키에 해당하는 문구를 반환합니다. 없으면 키 문자열을 그대로 돌려줍니다.
	 */
	public static String text(String key) {
		String v = MESSAGES.get(key);
		return v != null ? v : key;
	}

	/**
	 * {@link com.spring.springGreen2.service.MemberService#join} 가 돌려주는 오류 코드를 화면용 문장으로 바꿉니다.
	 */
	public static String joinErrorText(String serviceErrorCode) {
		if (serviceErrorCode == null) {
			return null;
		}
		switch (serviceErrorCode) {
		case "duplicateLoginId":
			return text(KEY_JOIN_DUPLICATE_LOGIN_ID);
		case "duplicateEmail":
			return text(KEY_JOIN_DUPLICATE_EMAIL);
		case "invalidInput":
			return text(KEY_JOIN_INVALID_INPUT);
		default:
			return text(KEY_JOIN_INVALID_INPUT);
		}
	}
}
