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
	
	// 사원 목록 화면
	@RequestMapping("/intrInsaInqy1010.do")
	public String intrInsaInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 인사 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_INSA + Const.INTR_INSA_LIST_1010;
	}
}
