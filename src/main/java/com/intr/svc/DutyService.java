package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface DutyService {
	// 담당 업무
	void dutyInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 목록 조회
	void dutyInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 등록 조회
	
	String dutyProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 저장
	String dutyProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 삭제
}
