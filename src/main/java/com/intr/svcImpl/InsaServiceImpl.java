package com.intr.svcImpl;

import java.util.HashMap;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.InsaDao;
import com.intr.svc.InsaService;
import com.intr.svc.MainService;
import com.intr.svc.UtilService;

@Service
@Transactional(rollbackFor = Exception.class)
public class InsaServiceImpl implements InsaService {
	//
	@Autowired
	MainService mainService;

	@Autowired
	UtilService utilService;

	@Autowired
	InsaDao insaDao;

	@Autowired
	HttpServletRequest request;

	// 사원 목록 조회
	public void insaInqyService1010(Model model, HashMap<String, Object> paramMap, boolean isEmployed) throws Exception {
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 인사 목록
			// --------------------------------------------------------------------------------------------

		} catch (Exception e) {
			//
			throw e;
		}
	}
}
