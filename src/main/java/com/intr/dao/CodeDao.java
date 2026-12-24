package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class CodeDao {
	//
	@Autowired
	SqlSession sqlsession;

	// 그룹코드 목록 조회
	public List<HashMap<String, Object>> codeInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("code.codeInqyDao1010", paramMap);
		return defaultList;
	}

	// 그룹코드 상세 조회
	public HashMap<String, Object> codeInqyDao1020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("code.codeInqyDao1020", paramMap);
		//
		return defaultInfo;
	}
	
	// 그룹코드 등록
	public int codeProcDao1010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.insert("code.codeProcDao1010", paramMap);
		return resInt;
	}

	// 그룹코드 수정
	public int codeProcDao1020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("code.codeProcDao1020", paramMap);
		return resInt;
	}

	// 그룹코드 삭제
	public int codeProcDao1030(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.delete("code.codeProcDao1030", paramMap);
		return resInt;
	}

	// 코드 목록 조회
	public List<HashMap<String, Object>> codeInqyDao2010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("code.codeInqyDao2010", paramMap);
		return defaultList;
	}

	// 코드 상세 조회
	public HashMap<String, Object> codeInqyDao2020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("code.codeInqyDao2020", paramMap);
		//
		return defaultInfo;
	}

	// 그룹키 중복 조회
	public List<HashMap<String, Object>> codeInqyDao2030(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("code.codeInqyDao2030", paramMap);
		return defaultList;
	}
	
	// 코드 등록
	public int codeProcDao2010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.insert("code.codeProcDao2010", paramMap);
		return resInt;
	}

	// 코드 수정
	public int codeProcDao2020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("code.codeProcDao2020", paramMap);
		return resInt;
	}

	// 코드 삭제
	public int codeProcDao2030(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.delete("code.codeProcDao2030", paramMap);
		return resInt;
	}
}
