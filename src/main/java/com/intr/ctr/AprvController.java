package com.intr.ctr;

import java.util.HashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.intr.svc.AprvService;
import com.intr.svc.CoreService;
import com.intr.svc.TempService;
import com.intr.utils.Const;

@Controller
public class AprvController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	AprvService aprvService;

	@Autowired
	TempService tempService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 기안 양식 목록 조회
	@RequestMapping("/intrAprvInqy1010.do")
	public String intrAprvInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 기안 양식 목록 조회
			//--------------------------------------------------------------------------------------------
			tempService.tempInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 기안 양식 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}	
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_1010;
	}

	// 기안 양식 목록 재조회
	@RequestMapping("/intrAprvInqy1011.do")
	public String intrAprvInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 기안 양식 목록 조회
			//--------------------------------------------------------------------------------------------
			tempService.tempInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 기안 양식 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_1011;
	}
	
	// 기안 작성 조회
	@RequestMapping("/intrAprvInqy1020.do")
	public String intrAprvInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String viewName = "";
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 기안 작성 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = aprvService.aprvInqyService1020(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 양식별 화면 선택
			//--------------------------------------------------------------------------------------------
			String temptypeCd = (String)defaultInfo.get("temptypeCd");
			//
			switch(temptypeCd) {
				case Const.TEMP_LEAV:
					viewName = Const.INTR_APRV_DETL_1010;
					break;
				case Const.TEMP_EXP:
					viewName = Const.INTR_APRV_DETL_1011;
					break;
				case Const.TEMP_ITEM:
					viewName = Const.INTR_APRV_DETL_1012;
					break;
				case Const.TEMP_CORP:
					viewName = Const.INTR_APRV_DETL_1013;
					break;
			}

		} catch (Exception e) {
			//
			logger.debug("Exception : 기안 작성 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + viewName;
	}

	// 결재 목록 조회
	@RequestMapping("/intrAprvInqy2010.do")
	public String intrAprvInqy2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 결재 목록 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService2010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_2010;
	}

	// 결재 목록 재조회
	@RequestMapping("/intrAprvInqy2011.do")
	public String intrAprvInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 결재 목록 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService2010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_2011;
	}
	
	// 기안 상세 조회
	@RequestMapping("/intrAprvInqy2020.do")
	public String intrAprvInqy2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String viewName = "";
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 기안 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = aprvService.aprvInqyService2020(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 양식별 화면 선택
			//--------------------------------------------------------------------------------------------
			String temptypeCd = (String)defaultInfo.get("temptypeCd");
			boolean tempYn = Const.STEP_0050.equals(defaultInfo.get("aprvstepCd"));
			//
			switch(temptypeCd) {
				case Const.TEMP_LEAV:
					viewName = tempYn ? Const.INTR_APRV_DETL_1010 : Const.INTR_APRV_DETL_2010;
					break;
				case Const.TEMP_EXP:
					viewName = tempYn ? Const.INTR_APRV_DETL_1011 : Const.INTR_APRV_DETL_2011;
					break;
				case Const.TEMP_ITEM:
					viewName = tempYn ? Const.INTR_APRV_DETL_1012 : Const.INTR_APRV_DETL_2012;
					break;
				case Const.TEMP_CORP:
					viewName = tempYn ? Const.INTR_APRV_DETL_1013 : Const.INTR_APRV_DETL_2013;
					break;
			}

		} catch (Exception e) {
			//
			logger.debug("Exception : 기안 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + viewName;
	}

	// 결재선 관리 조회
	@RequestMapping("/intrAprvInqy3010.do")
	public String intrAprvInqy3010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 결재선 관리 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService3010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 관리 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_3010;
	}
	
	// 결재선 관리 재조회
	@RequestMapping("/intrAprvInqy3011.do")
	public String intrAprvInqy3011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 관리 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService3010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 관리 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_3011;
	}
	
	// 결재선 등록 조회
	@RequestMapping("/intrAprvInqy3012.do")
	public String intrAprvInqy3012(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 상세 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService3020(model, paramMap);			
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 등록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_3012;
	}
	
	// 결재선 상세 조회
	@RequestMapping("/intrAprvInqy3013.do")
	public String intrAprvInqy3013(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 결재선 상세 조회
			//--------------------------------------------------------------------------------------------
			aprvService.aprvInqyService3030(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_APRV + Const.INTR_APRV_LIST_3013;
	}

	
	// 기안 등록 처리
	@RequestMapping("/intrAprvProc1010.do")
	@ResponseBody
	public String intrAprvProc1010(Model model, @RequestParam HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 기안 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = aprvService.aprvProcService1010(model, paramMap, request);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 기안 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 결재 처리
	@RequestMapping("/intrAprvProc1020.do")
	@ResponseBody
	public String intrAprvProc1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = aprvService.aprvProcService3010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 결재 삭제 처리
	@RequestMapping(value="/intrAprvProc1030.do", method=RequestMethod.POST)
	@ResponseBody
	public String intrAprvProc1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재 삭제 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = aprvService.aprvProcService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 결재 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 결재선 저장 처리
	@RequestMapping("/intrAprvProc2010.do")
	@ResponseBody
	public String intrAprvProc2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 저장 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = aprvService.aprvProcService4010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 저장 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 결재선 삭제 처리
	@RequestMapping("/intrAprvProc2020.do")
	@ResponseBody
	public String intrAprvProc2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 삭제 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = aprvService.aprvProcService4020(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
