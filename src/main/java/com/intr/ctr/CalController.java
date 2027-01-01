package com.intr.ctr;

import java.util.HashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.intr.svc.CalService;
import com.intr.svc.CoreService;
import com.intr.svc.UtilService;
import com.intr.utils.Const;

@Controller
public class CalController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	CalService calService;
	
	@Autowired
	UtilService utilService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 일정 관리 조회
	@RequestMapping("/intrCalInqy1010.do")
	public String intrCalInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 일정 관리 조회
			//--------------------------------------------------------------------------------------------
			calService.calInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 공통코드 (일정 구분) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Cal", "calList");

			//--------------------------------------------------------------------------------------------
			// 공통코드 (공개 범위) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Scop", "scopList");
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 일정 관리 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CAL + Const.INTR_CAL_LIST_1010;
	}

	// 일정 달력 재조회
	@RequestMapping("/intrCalInqy1011.do")
	@ResponseBody
	public String intrCalInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일정 관리 조회
			//--------------------------------------------------------------------------------------------
			calService.calInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 일정 달력 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		return (String) model.asMap().get("defaultList");
	}

	// 개인 일정 등록 처리
	@RequestMapping("/intrCalProc1010.do")
	@ResponseBody
	public String intrCalProc1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 기안 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = calService.calProcService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 개인 일정 등록 처리
	@RequestMapping("/intrCalProc1020.do")
	@ResponseBody
	public String intrCalProc1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 기안 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = calService.calProcService1020(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 개인 일정 등록 처리
	@RequestMapping("/intrCalProc1030.do")
	@ResponseBody
	public String intrCalProc1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 기안 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = calService.calProcService1030(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
