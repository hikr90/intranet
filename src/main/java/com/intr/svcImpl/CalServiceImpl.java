package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import org.json.simple.JSONArray;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.CalDao;
import com.intr.svc.CalService;
import com.intr.svc.UtilService;
import com.intr.security.CustomUserDetails;
import com.intr.security.SecurityUtil;

@Service
@Transactional(rollbackFor = Exception.class)
public class CalServiceImpl implements CalService {
	//
	@Autowired
	UtilService utilService;
	
	@Autowired
	CalDao calDao;

	// 일정 관리 조회
	public void calInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일정 관리 조회
			//--------------------------------------------------------------------------------------------
			defaultList = calDao.calInqyDao1010(paramMap);
			model.addAttribute("defaultList", JSONArray.toJSONString(defaultList).replace("<", "\\u003C"));
			
			//--------------------------------------------------------------------------------------------
			// 공통코드 (일정 구분) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Cal", "calList");
			
		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 개인 일정 등록 처리
	public String calProcService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 개인 일정 등록 처리
			//--------------------------------------------------------------------------------------------
			resInt = calDao.calProcDao1010(paramMap);
			//
			if(resInt>0) {
				resStr = "YES";
			}
			
			//--------------------------------------------------------------------------------------------
			// 결과 반환
			//--------------------------------------------------------------------------------------------
			defaultStr = String.format("[{'res':'%s'}]", resStr);
			
		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 개인 일정 등록 처리
	public String calProcService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 개인 일정 등록 처리
			//--------------------------------------------------------------------------------------------
			resInt = calDao.calProcDao1020(paramMap);
			//
			if(resInt>0) {
				resStr = "YES";
			}
			
			//--------------------------------------------------------------------------------------------
			// 결과 반환
			//--------------------------------------------------------------------------------------------
			defaultStr = String.format("[{'res':'%s'}]", resStr);
			
		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}
	
	// 개인 일정 등록 처리
	public String calProcService1030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 개인 일정 등록 처리
			//--------------------------------------------------------------------------------------------
			resInt = calDao.calProcDao1030(paramMap);
			//
			if(resInt>0) {
				resStr = "YES";
			}
			
			//--------------------------------------------------------------------------------------------
			// 결과 반환
			//--------------------------------------------------------------------------------------------
			defaultStr = String.format("[{'res':'%s'}]", resStr);
			
		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}
}
