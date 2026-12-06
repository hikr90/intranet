package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.DutyDao;
import com.intr.dao.MainDao;
import com.intr.svc.DutyService;
import com.intr.svc.FileService;
import com.intr.svc.MainService;
import com.intr.svc.UtilService;

@Service
@Transactional(rollbackFor = Exception.class)
public class DutyServiceImpl implements DutyService {
	//
	@Autowired
	MainService mainService;

	@Autowired
	UtilService utilService;

	@Autowired
	FileService fileService;
	
	@Autowired
	MainDao mainDao;

	@Autowired
	DutyDao dutyDao;

	@Autowired
	HttpServletRequest request;

	// 담당업무 조회
	public void dutyInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 페이징 처리
			// --------------------------------------------------------------------------------------------
			utilService.setPaging(model, paramMap);

			// --------------------------------------------------------------------------------------------
			// 담당업무 조회
			// --------------------------------------------------------------------------------------------
			defaultList = dutyDao.dutyInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 담당업무 등록 조회
	public void dutyInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 담당업무 등록 조회
			// --------------------------------------------------------------------------------------------
			defaultInfo = dutyDao.dutyInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 담당업무 저장 처리
	public String dutyProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 담당업무 저장 처리
			// --------------------------------------------------------------------------------------------
			resInt = dutyDao.dutyProcDao1010(paramMap);
			//
			if (resInt > 0) {
				resStr = "YES";
			}

			// --------------------------------------------------------------------------------------------
			// 결과 반환
			// --------------------------------------------------------------------------------------------
			defaultStr = String.format("[{'res':'%s'}]", resStr);

		} catch (Exception e) {
			//
			throw e;
		}

		return defaultStr;
	}

	// 담당업무 삭제 처리
	public String dutyProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 담당업무 삭제 처리
			// --------------------------------------------------------------------------------------------
			resInt = dutyDao.dutyProcDao1020(paramMap);
			//
			if (resInt > 0) {
				resStr = "YES";
			}

			// --------------------------------------------------------------------------------------------
			// 결과 반환
			// --------------------------------------------------------------------------------------------
			defaultStr = String.format("[{'res':'%s'}]", resStr);

		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}
}
