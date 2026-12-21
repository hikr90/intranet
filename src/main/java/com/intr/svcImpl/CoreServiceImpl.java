package com.intr.svcImpl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.CoreDao;
import com.intr.dao.UtilDao;
import com.intr.svc.CoreService;
import com.intr.svc.UtilService;
import com.intr.security.CustomUserDetails;
import com.intr.security.SecurityUtil;

@Service
@Transactional(rollbackFor = Exception.class)
public class CoreServiceImpl implements CoreService{
	//
	@Autowired
	HttpServletRequest request;
	
	@Autowired
	UtilService utilService;
	
	@Autowired
	CoreDao coreDao;
	
	@Autowired
	UtilDao utilDao;
	
	// 메뉴 조회
	public void coreInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> tempMap = null;
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails empInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 정보 세션 조회
			//--------------------------------------------------------------------------------------------
			HttpSession session = request.getSession();
			String menuType = (String)session.getAttribute("menuType");
			String menuCd = (String)paramMap.get("menuCd");
			String leadMenuCd = (String)paramMap.get("leadMenuCd");
			String menuPos = "";

			// 사용자, 관리자 구분
			if(menuType!=null) {
				paramMap.put("menuType", menuType);
			}
			
			// 상단, 좌측 구분
			menuPos =  utilService.nvlProc((String)paramMap.get("menuPos"));
			if(menuPos.equals("top")) {
				session.setAttribute("setUpprMenu", menuCd);
				session.setAttribute("setMenu", leadMenuCd);
			} else {
				//
				if(!utilService.isNull(menuCd)) {
					session.setAttribute("setMenu", menuCd);
				}
			}

			//--------------------------------------------------------------------------------------------
			// 로그인 정보 세션 조회
			//--------------------------------------------------------------------------------------------
			empInfo = SecurityUtil.getLoginInfo();
			if(empInfo!=null) {
				paramMap.put("loginIdx", empInfo.getEmpIdx());
			}
			
			//--------------------------------------------------------------------------------------------
			// 상단 메뉴 조회
			//--------------------------------------------------------------------------------------------
			tempMap = new HashMap<String, Object>();
			tempMap.put("loginIdx", utilService.nvlProc((String)paramMap.get("loginIdx")));
			tempMap.put("menuType", utilService.nvlProc((String)paramMap.get("menuType")));
			//
			defaultList = coreDao.coreInqyDao1010(tempMap);
			model.addAttribute("menuList", defaultList);

			//--------------------------------------------------------------------------------------------
			// 좌측 메뉴 조회
			//--------------------------------------------------------------------------------------------
			Map<String, HashMap<String, Object>> menusByCode = new HashMap<>();
			Map<String, List<HashMap<String, Object>>> childrenByCode = new HashMap<>();

			// 메뉴 그룹화
			for (HashMap<String, Object> menu : defaultList) {
				String code = (String) menu.get("menuCd");
				String parentCode = (String) menu.get("upprMenuCd");
				menusByCode.put(code, menu);
				List<HashMap<String, Object>> children = childrenByCode.get(parentCode);
				if (children == null) {
					children = new ArrayList<HashMap<String, Object>>();
					childrenByCode.put(parentCode, children);
				}
				children.add(menu);
			}

			// 펼치기 메뉴 지정
			Set<String> openMenus = new HashSet<>();
			String selectedCode = (String) session.getAttribute("setMenu");
			while (menusByCode.containsKey(selectedCode) && openMenus.add(selectedCode)) {
				selectedCode = (String) menusByCode.get(selectedCode).get("upprMenuCd");
			}
			//
			model.addAttribute("sidebarRoot", menusByCode.get(session.getAttribute("setUpprMenu")));
			model.addAttribute("sidebarChildren", childrenByCode);
			model.addAttribute("sidebarOpen", openMenus);
			
		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 전체 메뉴 조회
	public void coreInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 전체 메뉴 조회
			//--------------------------------------------------------------------------------------------
			defaultList = coreDao.coreInqyDao1020(paramMap);
			model.addAttribute("tMenuList", defaultList);
			
		} catch (Exception e) {
			//
			throw e;
		}
	}
	
	// 메뉴 세션 저장
	public void coreInqyService1030(String menuType) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 세션 저장
			//--------------------------------------------------------------------------------------------
			HttpSession session = request.getSession();
			session.setAttribute("menuType", menuType);
			
		} catch (Exception e) {
			//
			throw e;
		}
	}
}
