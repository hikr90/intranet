package com.intr.ctr;

import java.util.HashMap;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.intr.svc.CoreService;
import com.intr.svc.MtgService;
import com.intr.svc.UtilService;
import com.intr.utils.Const;

@Controller
public class MtgController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	UtilService utilService;
	
	@Autowired
	MtgService mtgService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 회의 목록 조회
	@RequestMapping("/intrMtgInqy1010.do")
	public String intrMtgInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 회의 목록 조회
			//--------------------------------------------------------------------------------------------
			mtgService.mtgInqyService1010(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 공통코드 (회의실 종류) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Loc", "locList");
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_MTG + Const.INTR_MTG_LIST_1010;
	}

	// 회의 목록 재조회
	@RequestMapping("/intrMtgInqy1011.do")
	public String intrMtgInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 회의 목록 조회
			//--------------------------------------------------------------------------------------------
			mtgService.mtgInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 공통코드 (회의실 종류) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Loc", "locList");
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_MTG + Const.INTR_MTG_LIST_1011;
	}

	// 회의 상세 조회
	@RequestMapping("/intrMtgInqy1020.do")
	public String intrMtgInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의 상세 조회
			//--------------------------------------------------------------------------------------------
			mtgService.mtgInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 상세 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1092;
	}

	// 회의실 예약 시간 조회
	@RequestMapping("/intrMtgInqy1030.do")
	@ResponseBody
	public List<HashMap<String, Object>> intrMtgInqy1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의실 예약 시간 조회
			//--------------------------------------------------------------------------------------------
			defaultList = mtgService.mtgInqyService1030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 회의실 예약 시간 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultList;
	}

	// 회의 등록 처리
	@RequestMapping("/intrMtgProc1010.do")
	@ResponseBody
	public String intrMtgProc1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = mtgService.mtgProcService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 회의 삭제 처리
	@RequestMapping("/intrMtgProc1020.do")
	@ResponseBody
	public String intrMtgProc1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의 삭제
			//--------------------------------------------------------------------------------------------
			defaultStr = mtgService.mtgProcService1020(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 회의 수정 처리
	@RequestMapping("/intrMtgProc1030.do")
	@ResponseBody
	public String intrMtgProc1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의 수정
			//--------------------------------------------------------------------------------------------
			defaultStr = mtgService.mtgProcService1030(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
