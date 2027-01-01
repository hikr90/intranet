package com.intr.ctr;

import java.net.URL;
import java.util.HashMap;
import java.util.List;

import jakarta.servlet.http.HttpServletResponse;

import org.apache.commons.io.IOUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.intr.dao.FileDao;
import com.intr.svc.BanrService;
import com.intr.svc.CoreService;
import com.intr.utils.Const;

@Controller
public class BanrController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	BanrService banrService;

	@Autowired
	FileDao fileDao;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 배너 목록 화면
	@RequestMapping("/intrBanrInqy1010.do")
	public String intrBanrInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 배너 목록 조회
			//--------------------------------------------------------------------------------------------
			banrService.banrInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_BANR + Const.INTR_BANR_LIST_1010;
	}

	// 배너 목록 재조회
	@RequestMapping("/intrBanrInqy1011.do")
	public String intrBanrInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 배너 목록 조회
			//--------------------------------------------------------------------------------------------
			banrService.banrInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_BANR + Const.INTR_BANR_LIST_1011;
	}

	// 배너 등록 화면 조회
	@RequestMapping("/intrBanrInqy1020.do")
	public String intrBanrInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 등록 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_BANR + Const.INTR_BANR_DETL_1020;
	}

	// 배너 상세 화면 조회
	@RequestMapping("/intrBanrInqy1030.do")
	public String intrBanrInqy1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 배너 상세 조회
			//--------------------------------------------------------------------------------------------
			banrService.banrInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_BANR + Const.INTR_BANR_DETL_1010;
	}

	// 배너 수정 화면 조회
	@RequestMapping("/intrBanrInqy1040.do")
	public String intrBanrInqy1040(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 수정할 배너 상세 조회
			//--------------------------------------------------------------------------------------------
			banrService.banrInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 수정 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_BANR + Const.INTR_BANR_DETL_1030;
	}

	// 배너 사진 조회
	@SuppressWarnings("deprecation")
	@RequestMapping("/intrBanrInqy1099.do")
	public void intrBanrInqy1099(Model model, @RequestParam HashMap<String, Object> paramMap, HttpServletResponse response) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 배너 이미지 조회
			// --------------------------------------------------------------------------------------------
			defaultList = fileDao.fileInqyDao1020((String)paramMap.get("fileId"));

			// --------------------------------------------------------------------------------------------
			// URL객체 생성 (예외사항 추가)
			// --------------------------------------------------------------------------------------------
			URL fileUrl = new URL("file:" + (String) defaultList.get(0).get("filePath") + (String) defaultList.get(0).get("saveFileNm"));
					
			// --------------------------------------------------------------------------------------------
			// 파일 입출력 (응답객체로 뿌려진 파일 데이터 JSP로 전송)
			// --------------------------------------------------------------------------------------------
			IOUtils.copy(fileUrl.openStream(), response.getOutputStream());

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 사진 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
	}

	// 배너 등록 처리
	@RequestMapping("/intrBanrProc1010.do")
	@ResponseBody
	public String intrBanrProc1010(Model model, @RequestParam HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 배너 등록
			//--------------------------------------------------------------------------------------------
			defaultStr = banrService.banrProcService1010(model, paramMap, request);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 배너 삭제 처리
	@RequestMapping("/intrBanrProc1020.do")
	@ResponseBody
	public String intrBanrProc1020(Model model, @RequestParam String [] deleteList, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 배너 삭제
			//--------------------------------------------------------------------------------------------
			defaultStr = banrService.banrProcService1020(model, deleteList);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 배너 수정 처리
	@RequestMapping("/intrBanrProc1030.do")
	@ResponseBody
	public String intrBanrProc1030(Model model, @RequestParam HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 배너 수정
			//--------------------------------------------------------------------------------------------
			defaultStr = banrService.banrProcService1030(model, paramMap, request);

		} catch (Exception e) {
			//
			logger.debug("Exception : 배너 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
