package com.intr.security;

import org.springframework.security.authentication.InternalAuthenticationServiceException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import com.intr.svc.UtilService;

@Component
public class AesPasswordEncoder implements PasswordEncoder {
	private final UtilService utilService;

	public AesPasswordEncoder(UtilService utilService) {
		this.utilService = utilService;
	}

	// 기존 직원 비밀번호 암호화
	@Override
	public String encode(CharSequence rawPassword) {
		try {
			return utilService.encryptProc(rawPassword.toString());
			
		} catch (Exception e) {
			throw new InternalAuthenticationServiceException("PROC.ERROR", e);
		}
	}

	// 기존 직원 비밀번호 검증
	@Override
	public boolean matches(CharSequence rawPassword, String encodedPassword) {
		try {
			return rawPassword != null && encodedPassword != null
					&& rawPassword.toString().equals(utilService.decryptProc(encodedPassword));
		} catch (Exception e) {
			throw new InternalAuthenticationServiceException("PROC.ERROR", e);
		}
	}
}
