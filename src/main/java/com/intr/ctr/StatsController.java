package com.intr.ctr;

import java.util.HashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.intr.svc.CoreService;
import com.intr.svc.StatsService;
import com.intr.utils.Const;

@Controller
public class StatsController {
	@Autowired
	CoreService coreService;

	@Autowired
	StatsService statsService;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 입·퇴사 현황 조회
	@RequestMapping("/intrStatsInqy1010.do")
	public String intrStatsInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 입·퇴사 현황 조회
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 입·퇴사 현황 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_STATS + Const.INTR_STATS_LIST_1010;
	}

	// 입·퇴사 현황 목록 재조회
	@RequestMapping("/intrStatsInqy1011.do")
	public String intrStatsInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 입·퇴사 현황 조회
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 입·퇴사 현황 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_STATS + Const.INTR_STATS_LIST_1011;
	}
	
	// 입·퇴사 현황 엑셀 다운로드
	@RequestMapping("/intrStatsInqy1020.do")
	public void intrStatsInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 입·퇴사 현황 엑셀 다운로드
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService1020(model, paramMap, request, response);

		} catch (Exception e) {
			//
			logger.debug("Exception : 입·퇴사 현황 엑셀 다운로드 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
	}

	// 프로젝트 공수 현황 조회
	@RequestMapping("/intrStatsInqy2010.do")
	public String intrStatsInqy2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 프로젝트 공수 현황 조회
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 프로젝트 공수 현황 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_STATS + Const.INTR_STATS_LIST_2010;
	}

	// 프로젝트 공수 현황 목록 재조회
	@RequestMapping("/intrStatsInqy2011.do")
	public String intrStatsInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 프로젝트 공수 현황 조회
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService2010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 프로젝트 공수 현황 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_STATS + Const.INTR_STATS_LIST_2011;
	}

	// 프로젝트 공수 현황 엑셀 다운로드
	@RequestMapping("/intrStatsInqy2020.do")
	public void intrStatsInqy2020(Model model, @RequestParam HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception {
		try {
			//--------------------------------------------------------------------------------------------
			// 프로젝트 공수 현황 엑셀 다운로드
			//--------------------------------------------------------------------------------------------
			statsService.statsInqyService2020(model, paramMap, request, response);

		} catch (Exception e) {
			//
			logger.debug("Exception : 프로젝트 공수 현황 엑셀 다운로드 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
	}
}
