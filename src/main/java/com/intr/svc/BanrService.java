package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;
import org.springframework.web.multipart.MultipartHttpServletRequest;

public interface BanrService {
	// 배너
	void banrInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception;		// 목록
	void banrInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception;	// 상세
	//
	String banrProcService1010(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception; 	// 등록
	String banrProcService1020(Model model, String[] deleteList) throws Exception; 	// 삭제
	String banrProcService1030(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception; 	// 수정

}
