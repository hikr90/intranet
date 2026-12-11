package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class CalDao {
	//
	@Autowired
	SqlSession sqlsession;
	
	// 일정 관리 조회
	public List<HashMap<String, Object>> calInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("cal.calInqyDao1010", paramMap);
		return defaultList;
	}

	// 개인 일정 상세 조회
	public HashMap<String, Object> calInqyDao1020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("cal.calInqyDao1020", paramMap);
		return defaultInfo;
	}

	// 개인 일정 등록 처리
	public int calProcDao1010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.insert("cal.calProcDao1010", paramMap);
		return resInt;
	}

	// 개인 일정 수정 처리
	public int calProcDao1020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("cal.calProcDao1020", paramMap);
		return resInt;
	}

	// 개인 일정 삭제 처리
	public int calProcDao1030(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.delete("cal.calProcDao1030", paramMap);
		return resInt;
	}
}
