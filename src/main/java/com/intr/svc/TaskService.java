package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface TaskService {
	// [관리자] 일일 업무보고
	void taskInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 			// 업무 조회
	void taskInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 업무 상세
	
	// [관리자] 주간 업무보고
	void taskInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 업무 조회
	void taskInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 업무 상세

	// [사용자] 일일 업무보고
	void taskInqyService3010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 일일 업무보고 달력 조회
	void taskInqyService3020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 일일 업무보고 상세
	void taskInqyService3030(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 일일 업무보고 수정
	String taskProcService3010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 일일 업무보고 등록
	String taskProcService3020(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 일일 업무보고 수정
	String taskProcService3030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 일일 업무보고 삭제

	// [사용자] 주간 업무보고
	void taskInqyService4010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 주간 업무보고 목록 조회
	void taskInqyService4020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 주간 업무보고 상세
	void taskInqyService4030(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 일일 업무보고 취합
	String taskProcService4010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 주간 업무보고 저장
	String taskProcService4030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 주간 업무보고 삭제
}
