package com.intr.dao;

import java.util.HashMap;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.intr.security.CustomUserDetails;

@Repository
public class MainDao {
	//
	@Autowired
	SqlSession sqlsession;
	
	// 로그인 사용자 조회
	public CustomUserDetails mainInqyDao1010(HashMap<String, Object> paramMap) {
		//
		CustomUserDetails defaultInfo = null;
		defaultInfo = sqlsession.selectOne("main.mainInqyDao1010", paramMap);
		//
		return defaultInfo;
	}
}
