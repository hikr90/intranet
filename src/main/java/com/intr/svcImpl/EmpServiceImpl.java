package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import com.intr.security.CustomUserDetails;
import com.intr.security.SecurityUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.intr.dao.EmpDao;
import com.intr.dao.FileDao;
import com.intr.dao.InsaDao;
import com.intr.dao.MainDao;
import com.intr.svc.EmpService;
import com.intr.svc.FileService;
import com.intr.svc.MainService;
import com.intr.svc.UtilService;

import com.intr.utils.Const;

@Service
@Transactional(rollbackFor = Exception.class)
public class EmpServiceImpl implements EmpService {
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
	EmpDao empDao;
	
	@Autowired
	InsaDao insaDao;

	@Autowired
	FileDao fileDao;
	
	@Autowired
	HttpServletRequest request;
	
	@Autowired
	PasswordEncoder pwdEncoder;

	// 사원 목록 조회
	public void empInqyService1010(Model model, HashMap<String, Object> paramMap, boolean isEmployed) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 페이징 처리
			// --------------------------------------------------------------------------------------------
			if (isEmployed) {
				paramMap.put("srchHireCd", Const.HIRE_0010);
			}
			utilService.setPaging(model, paramMap);

			// --------------------------------------------------------------------------------------------
			// 사원 목록
			// --------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

			// --------------------------------------------------------------------------------------------
			// 공통코드 (재직여부) 조회
			// --------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Hire", "hireList");

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 부서 직급 조회
	public void empInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 부서 목록 조회
			// --------------------------------------------------------------------------------------------
			defaultList = insaDao.insaInqyDao3010(paramMap);
			model.addAttribute("orgList", defaultList);

			// --------------------------------------------------------------------------------------------
			// 직급 목록 조회
			// --------------------------------------------------------------------------------------------
			defaultList = insaDao.insaInqyDao3020(paramMap);
			model.addAttribute("rankList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 사원 상세 조회
	public void empInqyService1030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 사원 상세 정보
			// --------------------------------------------------------------------------------------------
			defaultInfo = empDao.empInqyDao1040(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 사원 아이디 중복 조회
	public String empInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		String defaultStr = "";
		String resStr = "NO";
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 사원 아이디 중복 조회
			// --------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1050(paramMap);
			//
			if (defaultList.size() > 0) {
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

	// 사원 트리 조회
	public void empInqyService2030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 부서 사원 트리 조회
			// --------------------------------------------------------------------------------------------
			defaultList = empDao.empInqyDao1060(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 사원 등록
	public String empProcService1010(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		String fileId = "";
		int resInt = 0;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 비밀번호 해시 처리
			// --------------------------------------------------------------------------------------------
			paramMap.put("empPwd", pwdEncoder.encode((String) paramMap.get("empPwd")));
			
			// --------------------------------------------------------------------------------------------
			// 파일 등록
			// --------------------------------------------------------------------------------------------
			fileId = fileService.fileUpload(model, paramMap, request);
			paramMap.put("fileId", fileId);

			// --------------------------------------------------------------------------------------------
			// 사원 등록
			// --------------------------------------------------------------------------------------------
			resInt = empDao.empProcDao1010(paramMap);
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

	// 사원 수정
	public String empProcService1020(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		String defaultStr = "";
		String resStr = "NO";
		String fileId = "";
		int resInt = 0;
		String empPwd = utilService.nvlProc((String) paramMap.get("empPwd"));
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 기존 사원 정보 조회
			// --------------------------------------------------------------------------------------------
			defaultInfo = empDao.empInqyDao1040(paramMap);
			paramMap.put("fileId", defaultInfo.get("fileId"));
			
			// --------------------------------------------------------------------------------------------
			// 비밀번호 해시 처리
			// --------------------------------------------------------------------------------------------
			if (!empPwd.isEmpty()) {
				paramMap.put("empPwd", pwdEncoder.encode((String) paramMap.get("empPwd")));
			}
			
			// --------------------------------------------------------------------------------------------
			// 이미지 수정
			// --------------------------------------------------------------------------------------------
			fileId = fileService.fileUpload(model, paramMap, request);
			paramMap.put("fileId", fileId);

			// --------------------------------------------------------------------------------------------
			// 사원 수정
			// --------------------------------------------------------------------------------------------
			resInt = empDao.empProcDao1020(paramMap);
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

	// 사원 복직, 퇴사 처리
	public String empProcService1030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 사원 복직, 퇴사 처리
			// --------------------------------------------------------------------------------------------
			resInt = empDao.empProcDao1030(paramMap);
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

	// 사원 삭제
	public String empProcService1040(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		HashMap<String, Object> fileMap = new HashMap<String, Object>();
		String defaultStr = "";
		String resStr = "NO";
		String fileId = "";
		int resInt = 0;
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 기존 사원 정보 조회
			// --------------------------------------------------------------------------------------------
			defaultInfo = empDao.empInqyDao1040(paramMap);
			fileId = utilService.nvlProc((String) defaultInfo.get("fileId"));
			
			// --------------------------------------------------------------------------------------------
			// 사원 삭제
			// --------------------------------------------------------------------------------------------
			resInt = empDao.empProcDao1040(paramMap);
			//
			if (resInt > 0) {
				// 이미지 삭제
				if (!fileId.isEmpty()) {
					fileMap.put("fileId", fileId);
					fileDao.fileProcDao1030(fileMap);
				}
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

	// 사원 비밀번호 수정
	public String empProcService1050(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		String hashedPwd = "";
		String newPwd = utilService.nvlProc((String) paramMap.get("newPwd"));
		int resInt = 0;
		//
		try {
			// 세션 조회
			HttpSession session = request.getSession();
			CustomUserDetails emp = SecurityUtil.getLoginInfo();
			
			// 메일 인증
			if (paramMap.containsKey("resetKey")) {
				synchronized (session) {
					// 인증 정보 조회
					@SuppressWarnings("unchecked")
					HashMap<String, Object> authMap = (HashMap<String, Object>)session.getAttribute("recovery");
					// 
					if (authMap == null 																							// 인증정보 없음
						|| (Boolean)authMap.get("findId") 																// 아이디 찾기 인증
						|| authMap.get("code") != null 																		// 인증번호 검증되지 않음
						|| !authMap.get("key").equals(paramMap.get("resetKey")) 						// 발급한 인증키와 일치하지않음
						|| System.currentTimeMillis() >= (Long)authMap.get("expiresAt")) {		// 인증시간 만료
						resStr = "EXPIRED";
						return String.format("[{'res':'%s'}]", resStr);
					}
					paramMap.put("chngPwdId", authMap.get("empId"));
					session.removeAttribute("recovery");
				}
				
			} else if (emp != null) {
				// 마이페이지
				paramMap.put("chngPwdId", emp.getEmpId());
				
			} else {
				// 인증, 마이페이지가 아닌 경우
				return String.format("[{'res':'%s'}]", resStr);
			}

			// --------------------------------------------------------------------------------------------
			// 비밀번호 해시 처리
			// --------------------------------------------------------------------------------------------
			hashedPwd = pwdEncoder.encode(newPwd);
			paramMap.put("chngPwd", hashedPwd);

			// --------------------------------------------------------------------------------------------
			// 사원 수정
			// --------------------------------------------------------------------------------------------
			resInt = empDao.empProcDao1050(paramMap);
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
}
