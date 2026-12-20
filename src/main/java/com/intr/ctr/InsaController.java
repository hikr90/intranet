package com.intr.ctr;

import java.util.HashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.intr.svc.CoreService;
import com.intr.svc.InsaService;
import com.intr.utils.Const;

@Controller
public class InsaController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	InsaService insaService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 부서 목록
	@RequestMapping("/intrInsaInqy1010.do")
	public String intrInsaInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 부서 목록 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 부서 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_LIST_1010;
	}

	// 부서 목록 재조회
	@RequestMapping("/intrInsaInqy1011.do")
	public String intrInsaInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 부서 목록 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 부서 목록 재조회 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_LIST_1011;
	}

	// 부서 상세
	@RequestMapping("/intrInsaInqy1020.do")
	public String intrInsaInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 부서 상세 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 부서 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_DETL_1010;
	}

	// 직급 목록
	@RequestMapping("/intrInsaInqy2010.do")
	public String intrInsaInqy2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 직급 목록 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 직급 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_LIST_2010;
	}

	// 직급 목록 재조회
	@RequestMapping("/intrInsaInqy2011.do")
	public String intrInsaInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 직급 목록 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 직급 목록 재조회 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_LIST_2011;
	}

	// 직급 상세
	@RequestMapping("/intrInsaInqy2020.do")
	public String intrInsaInqy2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 직급 상세 조회
			//--------------------------------------------------------------------------------------------
			insaService.insaInqyService2020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 직급 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_DETL_2010;
	}
}
