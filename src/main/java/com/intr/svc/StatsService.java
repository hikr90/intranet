package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface StatsService {
	// 입·퇴사 현황 조회
	void empInqyService2040(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 부서 현황
	void statsInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;
}