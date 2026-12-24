package com.intr.svc;

import java.util.HashMap;

import org.springframework.ui.Model;

public interface CodeService {

	// 그룹코드
	void codeInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 목록 조회
	void codeInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 상세 조회
	String codeInqyService1030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 중복 조회
	String codeProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 등록 처리
	String codeProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 수정 처리
	String codeProcService1030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 삭제 처리

	// 코드
	void codeInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 목록 조회
	void codeInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception; 		// 상세 조회
	String codeProcService2010(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 등록 처리
	String codeProcService2020(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 수정 처리
	String codeProcService2030(Model model, HashMap<String, Object> paramMap) throws Exception; 	// 삭제 처리
}
