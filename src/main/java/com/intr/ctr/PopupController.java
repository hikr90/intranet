package com.intr.ctr;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.UUID;

import jakarta.servlet.http.HttpSession;

import org.json.simple.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.intr.dao.AprvDao;
import com.intr.dao.CalDao;
import com.intr.dao.CodeDao;
import com.intr.dao.RoleDao;
import com.intr.dao.EmpDao;
import com.intr.dao.FileDao;
import com.intr.dao.LogDao;
import com.intr.dao.ProjDao;
import com.intr.dao.QueryDao;
import com.intr.svc.MtgService;
import com.intr.svc.UtilService;
import com.intr.utils.Const;

@Controller
public class PopupController {
	//
	@Autowired
	UtilService utilService;

	@Autowired
	MtgService mtgService;

	@Autowired
	RoleDao roleDao;

	@Autowired
	CodeDao codeDao;
	
	@Autowired
	FileDao fileDao;
	
	@Autowired
	EmpDao empDao;
	
	@Autowired
	ProjDao projDao;
	
	@Autowired
	AprvDao aprvDao;
		
	@Autowired
	QueryDao queryDao;
	
	@Autowired
	LogDao logDao;

	@Autowired
	CalDao calDao;
	// 
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 담당자 조회
	@RequestMapping("/intrPopupInqy1011.do")
	public String intrPopupInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 담당자 조회
			//--------------------------------------------------------------------------------------------
			defaultList = roleDao.roleInqyDao3010(paramMap);
			model.addAttribute("empList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 담당자 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1011;
	}

	// 아이디 찾기 팝업 조회
	@RequestMapping("/intrPopupInqy1021.do")
	public String intrPopupInqy1021(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 팝업(아이디 찾기) 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1021;
	}

	// 비밀번호 찾기 팝업 조회 
	@RequestMapping("/intrPopupInqy1022.do")
	public String intrPopupInqy1022(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//
		} catch (Exception e) {
			//
			logger.debug("Exception : 팝업(비밀번호 찾기) 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1022;
	}
	
	// 계정 찾기 인증번호 확인
	@RequestMapping(value="/intrPopupInqy1023.do", method=RequestMethod.POST)
	@ResponseBody
	public String intrPopupInqy1023(HttpSession session, Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		//
		try {
			synchronized (session) {
				// 인증 정보 조회
				@SuppressWarnings("unchecked")
				HashMap<String, Object> authMap = (HashMap<String, Object>)session.getAttribute("recovery");
				//
				if (authMap == null																						// 인증정보 없음
					|| !authMap.get("key").equals(paramMap.get("key"))							// 발급한 인증키와 불일치
					|| authMap.get("code") == null																	// 이미 사용한 인증번호
					|| System.currentTimeMillis() >= (Long)authMap.get("expiresAt")) {	// 인증시간 만료
					resStr = "EXPIRED";
					return String.format("[{'res':'%s'}]", resStr);
				}

				// 인증번호 확인
				if (!authMap.get("code").equals(paramMap.get("inputCode"))) {
					return String.format("[{'res':'%s'}]", resStr);
				}

				// --------------------------------------------------------------------------------------------
				// 인증 결과 처리
				// --------------------------------------------------------------------------------------------
				resStr = "YES";
				if ((Boolean)authMap.get("findId")) {
					// 아이디 찾기
					String findId = JSONObject.escape((String)authMap.get("empId")).replace("'", "\\u0027");
					session.removeAttribute("recovery");
					defaultStr = String.format("[{'res':'%s','findId':'%s'}]", resStr, findId);
					
				} else {
					// 인증 결과와 비밀번호 변경 요청을 연결하는 일회성 키 발급
					String key = UUID.randomUUID().toString();
					authMap.put("key", key);
					authMap.remove("code");
					authMap.put("expiresAt", System.currentTimeMillis() + 300000L);
					//
					session.setAttribute("recovery", authMap);
					defaultStr = String.format("[{'res':'%s','resetKey':'%s'}]", resStr, key);
				}
			}
		} catch (Exception e) {
			//
			logger.debug("Exception : 계정 찾기 인증번호 확인 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}

		return defaultStr;
	}

	// 프로젝트 조회
	@RequestMapping("/intrPopupInqy1030.do")
	public String intrPopupInqy1030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 프로젝트 조회
			//--------------------------------------------------------------------------------------------
			defaultList = projDao.projInqyDao1010(paramMap);
			model.addAttribute("projList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 프로젝트 목록 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1031;
	}
	
	// 결재선 선택 팝업 조회
	@RequestMapping("/intrPopupInqy1041.do")
	public String intrPopupInqy1041(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 부서 사원 트리 조회
			//--------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1060(paramMap);
			model.addAttribute("empList",defaultList);

			//--------------------------------------------------------------------------------------------
			// 결재선 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = aprvDao.aprvInqyDao3010(paramMap);
			model.addAttribute("defaultList",defaultList);

			//--------------------------------------------------------------------------------------------
			// 공통코드 (결재선) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Type", "typeList");
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 선택 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1041;
	}
	
	// 결재선 팝업 조회
	@RequestMapping("/intrPopupInqy1042.do")
	public String intrPopupInqy1042(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 팝업 조회
			//--------------------------------------------------------------------------------------------
			defaultList = aprvDao.aprvInqyDao1030(paramMap);
			model.addAttribute("lineList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1042;
	}
	
	// 결재선 상세 조회
	@RequestMapping("/intrPopupInqy1043.do")
	public String intrPopupInqy1043(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재선 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultList = aprvDao.aprvInqyDao3020(paramMap);
			model.addAttribute("aprvlineList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재선 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1043;
	}
	
	// 결재의견 팝업 조회
	@RequestMapping("/intrPopupInqy1050.do")
	public String intrPopupInqy1050(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 결재의견 팝업 조회
			//--------------------------------------------------------------------------------------------
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 결재 의견 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1051;
	}
	
	// 물품 등록 팝업 조회
	@RequestMapping("/intrPopupInqy1061.do")
	public String intrPopupInqy1061(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 물품 등록 팝업 조회
			//--------------------------------------------------------------------------------------------
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 물품 등록 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1061;
	}
	
	// 물품 조회 팝업 조회
	@RequestMapping("/intrPopupInqy1062.do")
	public String intrPopupInqy1062(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 물품 조회 팝업 조회
			//--------------------------------------------------------------------------------------------
			defaultList = aprvDao.aprvInqyDao1040(paramMap);
			model.addAttribute("itemList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 물품 조회 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1062;
	}
	
	// 정산내역 등록 팝업 조회
	@RequestMapping("/intrPopupInqy1071.do")
	public String intrPopupInqy1071(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 정산내역 팝업 조회
			//--------------------------------------------------------------------------------------------
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 정산내역 등록 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1071;
	}
	
	// 정산내역 조회 팝업 조회
	@RequestMapping("/intrPopupInqy1072.do")
	public String intrPopupInqy1072(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 정산내역 조회 팝업 조회
			//--------------------------------------------------------------------------------------------
			defaultList = aprvDao.aprvInqyDao1050(paramMap);
			model.addAttribute("corpList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 정산내역 조회 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1072;
	}
	
	// 일정 상세 팝업 조회
	@RequestMapping("/intrPopupInqy1081.do")
	public String intrPopupInqy1081(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일정 관리 팝업 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = aprvDao.aprvInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 일정 상세 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1081;
	}
	
	// 회의 등록 팝업 조회
	@RequestMapping("/intrPopupInqy1091.do")
	public String intrPopupInqy1091(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 공통코드 (회의실 종류) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Loc", "locList");

		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 등록 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1091;
	}

	// 회의 수정 팝업 조회
	@RequestMapping("/intrPopupInqy1093.do")
	public String intrPopupInqy1093(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 회의 상세 조회
			//--------------------------------------------------------------------------------------------
			mtgService.mtgInqyService1020(model, paramMap);
			
			//--------------------------------------------------------------------------------------------
			// 공통코드 (회의실 종류) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Loc", "locList");

		} catch (Exception e) {
			//
			logger.debug("Exception : 회의 수정 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_1093;
	}
	
	// 비밀번호 변경 팝업 조회 (마이페이지)
	@RequestMapping("/intrPopupInqy2011.do")
	public String intrPopupInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 팝업(마이페이지 비밀번호 변경) 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2011;
	}
	
	// 로그 메세지 상세
	@RequestMapping("/intrPopupInqy2021.do")
	public String intrPopupInqy2021(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 로그 메세지 상세
			//--------------------------------------------------------------------------------------------
			defaultInfo = logDao.logInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 로그 메세지 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2021;
	}
	
	// 개인 일정 등록 팝업 조회
	@RequestMapping("/intrPopupInqy2031.do")
	public String intrPopupInqy2031(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 공통코드 (공개 범위) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Scop", "scopList");
			model.addAttribute("defaultScopeCd", Const.SCOP_0010);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 등록 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2031;
	}
	
	// 개인 일정 상세 팝업 조회
	@RequestMapping("/intrPopupInqy2032.do")
	public String intrPopupInqy2032(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 개인 일정 상세
			//--------------------------------------------------------------------------------------------
			defaultInfo = calDao.calInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

			//--------------------------------------------------------------------------------------------
			// 공통코드 (공개 범위) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Scop", "scopList");
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2032;
	}
	
	// 개인 일정 수정 팝업 조회
	@RequestMapping("/intrPopupInqy2033.do")
	public String intrPopupInqy2033(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 개인 일정 상세
			//--------------------------------------------------------------------------------------------
			defaultInfo = calDao.calInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

			//--------------------------------------------------------------------------------------------
			// 공통코드 (공개 범위) 조회
			//--------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Scop", "scopList");

		} catch (Exception e) {
			//
			logger.debug("Exception : 개인 일정 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2033;
	}

	// 조직도 팝업 조회
	@RequestMapping("/intrPopupInqy2041.do")
	public String intrPopupInqy2041(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 조직도 팝업 조회
			//--------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1060(paramMap);
			model.addAttribute("empList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 조직도 팝업 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2041;
	}
	
	// 조직도 트리 조회
	@RequestMapping("/intrPopupInqy2042.do")
	public String intrPopupInqy2042(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 조직도 트리 조회
			//--------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1060(paramMap);
			model.addAttribute("empList", defaultList);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 조직도 트리 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2042;
	}
	
	// 조직도 사원 조회
	@RequestMapping("/intrPopupInqy2043.do")
	@ResponseBody
	public HashMap<String, Object> intrPopupInqy2043(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 조직도 트리 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = empDao.empInqyDao1040(paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 조직도 사원 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
		}
		//
		return defaultInfo;
	}
	
	// API 조회
	@SuppressWarnings("unchecked")
	@RequestMapping("/intrPopupInqy2051.do")
	public String intrPopupInqy2051(Model model, @RequestParam HashMap<String, Object> paramMap) {
		//
		List<HashMap<String, Object>> defaultList = null;
		List<HashMap<String, Object>> emptyList = new ArrayList<HashMap<String, Object>>();
		JSONObject jObj = new JSONObject();
		//
		try {
			//--------------------------------------------------------------------------------------------
			// API 조회
			//--------------------------------------------------------------------------------------------
			defaultList = queryDao.queryInqyDao1010(paramMap);
			
			if(defaultList.size() > 0) {
				// 데이터 조회 성공
				jObj.put("totalCnt", String.valueOf(defaultList.size()));
				jObj.put("isSuccess", "SUCCESS");	
				jObj.put("message", "쿼리 조회에 성공하였습니다.");
				jObj.put("data", defaultList);
				
			} else {
				// 검색 결과 없음
				jObj.put("totalCnt", "0");
				jObj.put("isSuccess", "FAIL");
	            jObj.put("message", "검색 결과가 없습니다.");
				jObj.put("data", defaultList);
			}
			
		} catch (Exception e) {
			logger.debug("Exception : API 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			
			// 쿼리 에러
			jObj.put("totalCnt", "0");
			jObj.put("isSuccess", "ERROR");
            jObj.put("message", "입력한 쿼리를 실행시킬 수 없습니다.");
			jObj.put("data", emptyList);
			
		} finally {
			model.addAttribute("jObj", jObj.toJSONString());
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2051;
	}

	// 그룹코드 목록 조회
	@RequestMapping("/intrPopupInqy2061.do")
	public String intrPopupInqy2061(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 그룹코드 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = codeDao.codeInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
		logger.debug("Exception : 그룹코드 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_POPUP + Const.INTR_POPUP_INQY_2061;
	}
}
