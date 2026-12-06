package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class InsaDao {
	//
	@Autowired
	SqlSession sqlsession;
	
	// 부서 목록 조회
	public List<HashMap<String, Object>> insaInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("insa.insaInqyDao1010", paramMap);
		return defaultList;
	}
	
	// 직급 목록 조회
	public List<HashMap<String, Object>> insaInqyDao1020(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("insa.insaInqyDao1020", paramMap);
		return defaultList;
	}
}
