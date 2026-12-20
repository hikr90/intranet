package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.InsaDao;
import com.intr.svc.InsaService;

@Service
@Transactional(rollbackFor = Exception.class)
public class InsaServiceImpl implements InsaService{
	//
	@Autowired
	InsaDao insaDao;

	// 부서 목록 조회
	public void insaInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 부서 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = insaDao.insaInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 부서 상세 조회
	public void insaInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 부서 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = insaDao.insaInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 직급 목록 조회
	public void insaInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 직급 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = insaDao.insaInqyDao2010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 직급 상세 조회
	public void insaInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 직급 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = insaDao.insaInqyDao2020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}
}
