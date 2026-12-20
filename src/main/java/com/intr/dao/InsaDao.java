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

	// 부서 상세 조회
	public HashMap<String, Object> insaInqyDao1020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("insa.insaInqyDao1020", paramMap);
		return defaultInfo;
	}

	// 직급 목록 조회
	public List<HashMap<String, Object>> insaInqyDao2010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("insa.insaInqyDao2010", paramMap);
		return defaultList;
	}

	// 직급 상세 조회
	public HashMap<String, Object> insaInqyDao2020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("insa.insaInqyDao2020", paramMap);
		return defaultInfo;
	}

	// (공통) 부서 목록 조회
	public List<HashMap<String, Object>> insaInqyDao3010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("insa.insaInqyDao3010", paramMap);
		return defaultList;
	}

	// (공통) 직급 목록 조회
	public List<HashMap<String, Object>> insaInqyDao3020(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("insa.insaInqyDao3020", paramMap);
		return defaultList;
	}
}
