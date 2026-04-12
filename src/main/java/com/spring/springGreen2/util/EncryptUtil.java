package com.spring.springGreen2.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * 비밀번호 등 평문을 SHA-256으로 해시하여 16진 문자열로 반환합니다.
 */
public final class EncryptUtil {

	private EncryptUtil() {
	}

	/**
	 * UTF-8 바이트 기준 SHA-256 해시를 소문자 16진 문자열(64자)로 반환합니다.
	 *
	 * @param plain 평문 비밀번호
	 * @return SHA-256 hex 문자열
	 * @throws IllegalArgumentException plain이 null인 경우
	 */
	public static String sha256Hex(String plain) {
		if (plain == null) {
			throw new IllegalArgumentException("plain must not be null");
		}
		try {
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			byte[] digest = md.digest(plain.getBytes(StandardCharsets.UTF_8));
			return toHex(digest);
		} catch (NoSuchAlgorithmException e) {
			throw new IllegalStateException("SHA-256 algorithm not available", e);
		}
	}

	private static String toHex(byte[] bytes) {
		char[] hex = "0123456789abcdef".toCharArray();
		char[] out = new char[bytes.length * 2];
		for (int i = 0, j = 0; i < bytes.length; i++) {
			int v = bytes[i] & 0xff;
			out[j++] = hex[v >>> 4];
			out[j++] = hex[v & 0x0f];
		}
		return new String(out);
	}
}
