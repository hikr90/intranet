package com.intr.security;

import java.util.HashMap;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.intr.dao.MainDao;

@Service
public class CustomUserDetailsService implements UserDetailsService {
	private final MainDao mainDao;

	public CustomUserDetailsService(MainDao mainDao) {
		this.mainDao = mainDao;
	}

	// 로그인 사용자 조회
	@Override
	public UserDetails loadUserByUsername(String empId) {
		HashMap<String, Object> tempMap = new HashMap<String, Object>();
		tempMap.put("empId", empId);
		CustomUserDetails loginInfo = mainDao.mainInqyDao1010(tempMap);
		//
		if (loginInfo == null) {
			throw new UsernameNotFoundException("LOGIN.FAIL");
		}
		return loginInfo;
	}
}
