package com.intr.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class EmpDao {
	//
	@Autowired
	SqlSession sqlsession;
	
	// 사원 목록
	public List<HashMap<String, Object>> empInqyDao1010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1010", paramMap);
		return defaultList;
	}
	
	// 사용자 정보 조회 (정보 찾기)
	public HashMap<String, Object> empInqyDao1020(HashMap<String, Object> paramMap) {
		HashMap<String, Object> defatulInfo = null;
		defatulInfo = sqlsession.selectOne("emp.empInqyDao1020", paramMap);
		//
		return defatulInfo;
	}
	
	// 관리자 계정 조회
	public HashMap<String, Object> empInqyDao1030() {
		HashMap<String, Object> defatulInfo = null;
		defatulInfo = sqlsession.selectOne("emp.empInqyDao1030");
		//
		return defatulInfo;
	}
	
	// 부서 목록 조회
	public List<HashMap<String, Object>> empInqyDao1040(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1040", paramMap);
		return defaultList;
	}
	
	// 직급 목록 조회
	public List<HashMap<String, Object>> empInqyDao1050(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1050", paramMap);
		return defaultList;
	}
	
	// 부서 목록 (전체) 조회
	public List<HashMap<String, Object>> empInqyDao1060(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1060", paramMap);
		return defaultList;
	}
	
	// 사원 상세 조회
	public HashMap<String, Object> empInqyDao1070(HashMap<String, Object> paramMap) {
		//
		HashMap<String, Object> defaultInfo = null;
		defaultInfo = sqlsession.selectOne("emp.empInqyDao1070",paramMap);
		return defaultInfo;
	}
	
	// 사원 아이디 중복 조회
	public List<HashMap<String, Object>> empInqyDao1080(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1080", paramMap);
		return defaultList;
	}
	
	// 부서 사원 트리 조회
	public List<HashMap<String, Object>> empInqyDao1090(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao1090", paramMap);
		return defaultList;
	}
	
	// 부서 현황
	public List<HashMap<String, Object>> empInqyDao2010(HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		defaultList = sqlsession.selectList("emp.empInqyDao2010");
		return defaultList;
	}
	
	// 사원 등록
	public int empProcDao1010(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.insert("emp.empProcDao1010", paramMap);
		return resInt;
	}
	
	// 사원 수정
	public int empProcDao1020(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("emp.empProcDao1020", paramMap);
		return resInt;
	}
	
	// 사원 복직, 퇴사 처리
	public int empProcDao1030(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("emp.empProcDao1030", paramMap);
		return resInt;
	}
	
	// 사원 삭제 처리
	public int empProcDao1040(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("emp.empProcDao1040", paramMap);
		return resInt;
	}
	
	// 사원  비밀번호 수정
	public int empProcDao1050(HashMap<String, Object> paramMap) {
		//
		int resInt = 0;
		resInt = sqlsession.update("emp.empProcDao1050", paramMap);
		return resInt;
	}
}
