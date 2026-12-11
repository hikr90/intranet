package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface CalService {
	// 캘린더
	void calInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 일정 관리
	//
	String calProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 개인 일정 등록
	String calProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception;	// 개인 일정 수정
	String calProcService1030(Model model, HashMap<String, Object> paramMap) throws Exception;	// 개인 일정 삭제
}
