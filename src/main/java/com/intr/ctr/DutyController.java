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

import com.intr.svc.CoreService;
import com.intr.svc.DutyService;
import com.intr.utils.Const;

@Controller
public class DutyController {
	//
	@Autowired
	CoreService coreService;
	
	@Autowired
	DutyService dutyService;
	
	// 
	private final Logger logger = LoggerFactory.getLogger(getClass());
	
	// 담당업무 조회 목록 화면
	@RequestMapping("/intrDutyInqy1010.do")
	public String intrDutyInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 담당업무 조회
			//--------------------------------------------------------------------------------------------
			dutyService.dutyInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 사원 담당업무 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_DUTY + Const.INTR_DUTY_LIST_1010;
	}

	// 담당업무 목록 재조회
	@RequestMapping("/intrDutyInqy1011.do")
	public String intrDutyInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 담당업무 조회
			//--------------------------------------------------------------------------------------------
			dutyService.dutyInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 담당업무 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_DUTY + Const.INTR_DUTY_LIST_1011;
	}
	
	// 담당업무 등록 화면
	@RequestMapping("/intrDutyInqy1020.do")
	public String intrDutyInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 담당업무 등록 조회
			//--------------------------------------------------------------------------------------------
			dutyService.dutyInqyService1020(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 사원 담당업무 등록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_DUTY + Const.INTR_DUTY_DETL_1010;
	}
	
	// 담당업무 저장 처리
	@RequestMapping("/intrDutyProc1010.do")
	@ResponseBody
	public String intrDutyProc1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 담당업무 저장 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = dutyService.dutyProcService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 담당업무 저장 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 담당업무 삭제 처리
	@RequestMapping("/intrDutyProc1020.do")
	@ResponseBody
	public String intrDutyProc1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 담당업무 삭제 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = dutyService.dutyProcService1020(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 담당업무 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
