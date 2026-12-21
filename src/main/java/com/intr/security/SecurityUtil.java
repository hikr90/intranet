package com.intr.security;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

public final class SecurityUtil {
	private SecurityUtil() {}

	// 로그인 직원 조회
	public static CustomUserDetails getLoginInfo() {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		if (authentication != null && authentication.getPrincipal() instanceof CustomUserDetails user) {
			return user;
		}
		return null;
	}
}
