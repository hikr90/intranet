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

import com.intr.svc.CodeService;
import com.intr.svc.CoreService;
import com.intr.utils.Const;

@Controller
public class CodeController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	CodeService codeService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 그룹코드 목록 조회
	@RequestMapping("/intrCodeInqy1010.do")
	public String intrCodeInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 그룹코드 목록 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_LIST_1010;
	}

	// 그룹코드 트리 목록 화면
	@RequestMapping("/intrCodeInqy1011.do")
	public String intrCodeInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 그룹코드 목록 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 트리 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_LIST_1011;
	}

	// 그룹코드 등록 화면
	@RequestMapping("/intrCodeInqy1020.do")
	public String intrCodeInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 등록 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_1020;
	}

	// 그룹코드 상세 화면
	@RequestMapping("/intrCodeInqy1030.do")
	public String intrCodeInqy1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 그룹코드 상세 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_1010;
	}

	// 그룹코드 수정 화면
	@RequestMapping("/intrCodeInqy1040.do")
	public String intrCodeInqy1040(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 그룹코드 상세 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 수정 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_1030;
	}
	
	// 그룹키 중복 조회
	@RequestMapping("/intrCodeInqy1050.do")
	@ResponseBody
	public String intrCodeInqy1050(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 그룹키 중복 조회
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeInqyService1030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹키 중복 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 그룹코드 등록 처리
	@RequestMapping("/intrCodeProc1010.do")
	@ResponseBody
	public String intrCodeProc1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 그룹코드 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 그룹코드 수정 처리
	@RequestMapping("/intrCodeProc1020.do")
	@ResponseBody
	public String intrCodeProc1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 그룹코드 수정 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 그룹코드 삭제 처리
	@RequestMapping("/intrCodeProc1030.do")
	@ResponseBody
	public String intrCodeProc1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 그룹코드 삭제
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService1030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 그룹코드 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 코드 목록 조회
	@RequestMapping("/intrCodeInqy2010.do")
	public String intrCodeInqy2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 코드 목록 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_LIST_2010;
	}

	// 코드 트리 목록 화면
	@RequestMapping("/intrCodeInqy2011.do")
	public String intrCodeInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 코드 목록 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 트리 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_LIST_2011;
	}

	// 코드 등록 화면
	@RequestMapping("/intrCodeInqy2020.do")
	public String intrCodeInqy2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 등록 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_2020;
	}

	// 코드 상세 화면
	@RequestMapping("/intrCodeInqy2030.do")
	public String intrCodeInqy2030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 코드 상세 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService2020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_2010;
	}

	// 코드 수정 화면
	@RequestMapping("/intrCodeInqy2040.do")
	public String intrCodeInqy2040(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 코드 상세 조회
			//--------------------------------------------------------------------------------------------
			codeService.codeInqyService2020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 수정 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_CODE + Const.INTR_CODE_DETL_2030;
	}
	
	// 코드 등록 처리
	@RequestMapping("/intrCodeProc2010.do")
	@ResponseBody
	public String intrCodeProc2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 코드 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 코드 수정 처리
	@RequestMapping("/intrCodeProc2020.do")
	@ResponseBody
	public String intrCodeProc2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 코드 수정 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService2020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 코드 삭제 처리
	@RequestMapping("/intrCodeProc2030.do")
	@ResponseBody
	public String intrCodeProc2030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 코드 삭제
			//--------------------------------------------------------------------------------------------
			defaultStr = codeService.codeProcService2030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 코드 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
