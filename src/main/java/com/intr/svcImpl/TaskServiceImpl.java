package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import org.json.simple.JSONArray;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.TaskDao;
import com.intr.svc.TaskService;
import com.intr.svc.UtilService;
import com.intr.security.CustomUserDetails;
import com.intr.security.SecurityUtil;

@Service
@Transactional(rollbackFor = Exception.class)
public class TaskServiceImpl implements TaskService{
	//
	@Autowired
	TaskDao taskDao;

	@Autowired
	UtilService utilService;

	// 일일 업무보고 목록 조회
	public void taskInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 페이징 처리
			//--------------------------------------------------------------------------------------------
			utilService.setPaging(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao1010(paramMap);
			model.addAttribute("defaultList",defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 상세 조회
	public void taskInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao1020(paramMap);
			model.addAttribute("defaultList",defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 달력 조회
	public void taskInqyService3010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 달력 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao3010(paramMap);
			model.addAttribute("defaultList", JSONArray.toJSONString(defaultList).replace("<", "\\u003C"));

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 상세 조회
	public void taskInqyService3020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao3020(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 수정 조회
	public void taskInqyService3030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 수정 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = taskDao.taskInqyDao3030(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 등록
	public String taskProcService3010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		HashMap<String, Object> defaultInfo = null;
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 중복 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = taskDao.taskInqyDao3040(paramMap);
			//
			if (defaultInfo != null) {
				resStr = "EXISTS";
			} else {
				//--------------------------------------------------------------------------------------------
				// 일일 업무보고 등록 처리
				//--------------------------------------------------------------------------------------------
				resInt = taskDao.taskProcDao3010(paramMap);
			}
			//
			if (resInt > 0) {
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

	// 일일 업무보고 수정
	public String taskProcService3020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 수정
			//--------------------------------------------------------------------------------------------
			resInt = taskDao.taskProcDao3020(paramMap);

			//--------------------------------------------------------------------------------------------
			// 결과 반환
			//--------------------------------------------------------------------------------------------
			if (resInt == 1) {
				resStr = "YES";
			}

			defaultStr = String.format("[{'res':'%s'}]", resStr);

		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}

	// 일일 업무보고 삭제
	public String taskProcService3030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		String defaultStr = "";
		String resStr = "NO";
		int resInt = 0;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 삭제
			//--------------------------------------------------------------------------------------------
			resInt = taskDao.taskProcDao3030(paramMap);

			//--------------------------------------------------------------------------------------------
			// 결과 반환
			//--------------------------------------------------------------------------------------------
			if (resInt == 1) {
				resStr = "YES";
			}

			defaultStr = String.format("[{'res':'%s'}]", resStr);

		} catch (Exception e) {
			//
			throw e;
		}
		//
		return defaultStr;
	}
}
