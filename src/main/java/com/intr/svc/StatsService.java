package com.intr.svc;

import java.util.HashMap;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;

public interface StatsService {
	// 입·퇴사 현황
	void statsInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 통계 조회
	void statsInqyService1020(Model model, HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception;	// 엑셀 다운로드

	// 프로젝트 공수 현황
	void statsInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 통계 조회
	void statsInqyService2020(Model model, HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception;	// 엑셀 다운로드
}
