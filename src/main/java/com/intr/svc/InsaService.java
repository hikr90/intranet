package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface InsaService {
	//
	void insaInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 부서 목록 조회
	void insaInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception;		// 부서 상세 조회	
	void insaInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 직급 목록 조회
	void insaInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception;	// 직급 상세 조회
}
