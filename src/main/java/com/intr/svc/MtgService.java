package com.intr.svc;

import java.util.HashMap;
import java.util.List;

import org.springframework.ui.Model;

public interface MtgService {
	// 회의
	void mtgInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 목록 조회
	void mtgInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception;		// 상세 조회
	List<HashMap<String, Object>> mtgInqyService1030(Model model, HashMap<String, Object> paramMap) throws Exception;	// 회의실 예약 시간 조회
	//
	String mtgProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 등록
	String mtgProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 삭제
	String mtgProcService1030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 수정
}
