package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class TaskDao {
	//
	@Autowired
	SqlSession sqlsession;

	// 일일 업무보고 목록 조회
	public List<HashMap<String, Object>> taskInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("task.taskInqyDao1010", paramMap);
		return defaultList;
	}

	// 일일 업무보고 상세 조회
	public List<HashMap<String, Object>> taskInqyDao1020(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("task.taskInqyDao1020", paramMap);
		return defaultList;
	}

	// 일일 업무보고 목록 조회
	public List<HashMap<String, Object>> taskInqyDao3010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("task.taskInqyDao3010", paramMap);
		return defaultList;
	}

	// 일일 업무보고 상세 조회
	public List<HashMap<String, Object>> taskInqyDao3020(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("task.taskInqyDao3020", paramMap);
		return defaultList;
	}

	// 일일 업무보고 단건 조회
	public HashMap<String, Object> taskInqyDao3030(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("task.taskInqyDao3030", paramMap);
		return defaultInfo;
	}

	// 일일 업무보고 중복 조회
	public HashMap<String, Object> taskInqyDao3040(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("task.taskInqyDao3040", paramMap);
		return defaultInfo;
	}

	// 일일 업무보고 등록
	public int taskProcDao3010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.insert("task.taskProcDao3010", paramMap);
		return resInt;
	}

	// 일일 업무보고 수정
	public int taskProcDao3020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("task.taskProcDao3020", paramMap);
		return resInt;
	}

	// 일일 업무보고 삭제
	public int taskProcDao3030(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.delete("task.taskProcDao3030", paramMap);
		return resInt;
	}
}
