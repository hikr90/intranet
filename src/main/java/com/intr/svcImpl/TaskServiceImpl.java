package com.intr.svcImpl;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.DayOfWeek;
import java.time.temporal.TemporalAdjusters;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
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
			model.addAttribute("srchSdt", paramMap.get("srchSdt"));
			model.addAttribute("srchEdt", paramMap.get("srchEdt"));
			paramMap.put("taskType", "DAY");
			//
			utilService.setPaging(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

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
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 주간 업무보고 목록 조회
	public void taskInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			// 검색 연월의 첫 금요일이 속한 주부터 조회
			YearMonth month = YearMonth.now();
			model.addAttribute("thisYear", month.getYear());
			//
			if (paramMap.get("srchYear") != null && paramMap.get("srchMonth") != null) {
				month = YearMonth.of(Integer.parseInt(paramMap.get("srchYear").toString()), Integer.parseInt(paramMap.get("srchMonth").toString()));
			}
			//
			LocalDate first = month.atDay(1).with(TemporalAdjusters.nextOrSame(DayOfWeek.FRIDAY)).with(DayOfWeek.MONDAY);
			paramMap.put("firstDt", first.toString());
			paramMap.put("lastDt", month.atEndOfMonth().toString());
			paramMap.put("srchYear", month.getYear());
			paramMap.put("srchMonth", month.getMonthValue());
			paramMap.put("taskType", "WEEK");
			//
			model.addAttribute("srchYear", month.getYear());
			model.addAttribute("srchMonth", month.getMonthValue());

			//--------------------------------------------------------------------------------------------
			// 페이징 처리
			//--------------------------------------------------------------------------------------------
			utilService.setPaging(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao2010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 주간 업무보고 상세 조회
	public void taskInqyService2020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = taskDao.taskInqyDao2020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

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

	// 주간 업무보고 목록 조회
	public void taskInqyService4010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 검색 연월 및 주차 조회 기간 설정
			//--------------------------------------------------------------------------------------------
			LocalDate today = LocalDate.now();
			YearMonth month = YearMonth.from(today);
			if (paramMap.get("srchYear") != null && paramMap.get("srchMonth") != null) {
				month = YearMonth.of(Integer.parseInt(paramMap.get("srchYear").toString()), Integer.parseInt(paramMap.get("srchMonth").toString()));
			}
			
			// 해당 월의 첫 금요일이 속한 주부터 표시
			LocalDate first = month.atDay(1).with(TemporalAdjusters.nextOrSame(DayOfWeek.FRIDAY)).with(DayOfWeek.MONDAY);
			paramMap.put("firstDt", first.toString());
			paramMap.put("lastDt", month.atEndOfMonth().toString());
			//
			model.addAttribute("srchYear", month.getYear());
			model.addAttribute("srchMonth", month.getMonthValue());
			model.addAttribute("thisYear", today.getYear());
			model.addAttribute("thisWeek", month.equals(YearMonth.from(today)) ? today.with(DayOfWeek.MONDAY).toString() : "");

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao4010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 주간 업무보고 상세 조회
	public void taskInqyService4020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			defaultInfo = taskDao.taskInqyDao4020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 일일 업무보고 취합 조회
	public void taskInqyService4030(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		CustomUserDetails loginInfo = SecurityUtil.getLoginInfo();
		paramMap.put("empIdx", loginInfo.getEmpIdx());

		// 업무내용 중복 제거 및 순서 유지
		LinkedHashMap<String, LinkedHashSet<String>> projects = new LinkedHashMap<>();
		HashMap<String, String> titles = new HashMap<>();
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 취합 조회
			//--------------------------------------------------------------------------------------------
			defaultList = taskDao.taskInqyDao4030(paramMap);
			
			// (1) 프로젝트 별로 업무 내용 취합
			for (HashMap<String, Object> row : defaultList) {
				String projId = row.get("projId").toString();
				titles.put(projId, (String) row.get("projTitle"));
				// 줄바꿈 기준 문자열 나눔
				for (String line : row.get("tdyWork").toString().split("\\R")) {
					// 공백 및 구분자 제거
					String work = line.strip().replaceFirst("^◎+", "").strip();
					if (!work.isEmpty()) {
						// 해당 프로젝트가 없다면 새로운 업무 목록 생성, 있다면 추가
						if (!projects.containsKey(projId)) {
							projects.put(projId, new LinkedHashSet<>());
						}
						//
						projects.get(projId).add(work);
					}
				}
			}

			// (2) 취합한 업무를 화면에 표시할 문자열로 변경
			StringBuilder content = new StringBuilder();
			for (String projId : projects.keySet()) {
				// 프로젝트 간 줄바꿈
				if (!content.isEmpty()) {
					content.append("\n\n");
				}
				// 프로젝트명 작성
				content.append("[").append(titles.get(projId)).append("]");
				
				// 업무 내용 추가
				for (String work : projects.get(projId)) {
					content.append("\n◎ ").append(work);
				}
			}
			//
			model.addAttribute("twekWork", content.toString());

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 주간 업무보고 저장
	public String taskProcService4010(Model model, HashMap<String, Object> paramMap) throws Exception {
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
			// 주간 업무보고 저장
			//--------------------------------------------------------------------------------------------
			resInt = taskDao.taskProcDao4010(paramMap);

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

	// 주간 업무보고 삭제
	public String taskProcService4030(Model model, HashMap<String, Object> paramMap) throws Exception {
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
			// 주간 업무보고 삭제
			//--------------------------------------------------------------------------------------------
			resInt = taskDao.taskProcDao4030(paramMap);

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
