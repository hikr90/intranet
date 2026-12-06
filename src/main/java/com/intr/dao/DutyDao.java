package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class DutyDao {
	//
	@Autowired
	SqlSession sqlsession;
	
	// 담당업무 조회
	public List<HashMap<String, Object>> dutyInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("duty.dutyInqyDao1010", paramMap);
		return defaultList;
	}
	
	// 담당업무 등록 조회
	public HashMap<String, Object> dutyInqyDao1020(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("duty.dutyInqyDao1020",paramMap);
		return defaultInfo;
	}
	

	// 담당업무 저장 처리
	public int dutyProcDao1010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("duty.dutyProcDao1010", paramMap);
		return resInt;
	}
	
	// 담당업무 삭제 처리
	public int dutyProcDao1020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.delete("duty.dutyProcDao1020", paramMap);
		return resInt;
	}
}
