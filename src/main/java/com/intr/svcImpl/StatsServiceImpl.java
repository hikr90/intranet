package com.intr.svcImpl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.InsaDao;
import com.intr.dao.ProjDao;
import com.intr.dao.StatsDao;
import com.intr.svc.FileService;
import com.intr.svc.StatsService;
import com.intr.svc.UtilService;

@Service
@Transactional(rollbackFor = Exception.class)
public class StatsServiceImpl implements StatsService {
	@Autowired
	StatsDao statsDao;

	@Autowired
	UtilService utilService;
	
	@Autowired
	InsaDao insaDao;

	@Autowired
	ProjDao projDao;

	@Autowired
	FileService fileService;

	// 입·퇴사 현황 조회
	public void statsInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		List<HashMap<String, Object>> defaultList = null;
		HashMap<String, Object> statList = new HashMap<String, Object>();
		String key = "";
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 입·퇴사 현황 목록 조회
			// --------------------------------------------------------------------------------------------
			defaultList = statsDao.statsInqyDao1030(paramMap);
			//
			for (HashMap<String, Object> row : defaultList) {
				key = row.get("orgNm") + "_" + row.get("yearMm");
				statList.put(key, row);
			}
			//
			model.addAttribute("statList", statList);

			
			// --------------------------------------------------------------------------------------------
			// 통계 연도 조회
			// --------------------------------------------------------------------------------------------
			defaultList = statsDao.statsInqyDao1040(paramMap);
			model.addAttribute("yearList", defaultList);

			// --------------------------------------------------------------------------------------------
			// 공통코드 (재직여부) 조회
			// --------------------------------------------------------------------------------------------
			utilService.getCodeList(model, "Hire", "hireList");

			// --------------------------------------------------------------------------------------------
			// 통계 연월 조회
			// --------------------------------------------------------------------------------------------
			defaultList = statsDao.statsInqyDao1050(paramMap);
			model.addAttribute("ymList", defaultList);

			// --------------------------------------------------------------------------------------------
			// 부서 조회
			// --------------------------------------------------------------------------------------------
			defaultList = insaDao.insaInqyDao3010(paramMap);
			model.addAttribute("orgList", defaultList);
			
		} catch (Exception e) {
			throw e;
		}
	}
	
	// 입·퇴사 현황 엑셀 다운로드
	@SuppressWarnings("unchecked")
	public void statsInqyService1020(Model model, HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception {
		List<Map<String, Object>> defaultList = new ArrayList<Map<String, Object>>();
		List<Map<String, Object>> orgList = null;
		List<Map<String, Object>> ymList = null;
		Map<String, Map<String, Object>> statList = null;
		Map<String, String> colMap = new LinkedHashMap<String, String>();
		HashMap<String, Object> excelMap = new HashMap<String, Object>();
		//
		String hireNm = (String)paramMap.get("srchHireNm");
		boolean hireOnly = "Y".equals(hireNm);
		boolean leavOnly = "N".equals(hireNm);
		String unit = "입사 / 퇴사";
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 입·퇴사 현황 조회
			// --------------------------------------------------------------------------------------------
			statsInqyService1010(model, paramMap);
			orgList = (List<Map<String, Object>>)model.getAttribute("orgList");
			ymList = (List<Map<String, Object>>)model.getAttribute("ymList");
			statList = (Map<String, Map<String, Object>>)model.getAttribute("statList");

			// --------------------------------------------------------------------------------------------
			// 조회 조건별 단위 설정
			// --------------------------------------------------------------------------------------------
			if (hireOnly) {
				unit = "입사";
			} else if (leavOnly) {
				unit = "퇴사";
			}

			// --------------------------------------------------------------------------------------------
			// 월별 열과 부서 합계 열 설정
			// --------------------------------------------------------------------------------------------
			for (Map<String, Object> ym : ymList) {
				colMap.put((String)ym.get("yearNm"), (String)ym.get("yearMm"));
			}
			colMap.put("부서 합계", "연간 소계");

			// --------------------------------------------------------------------------------------------
			// 부서별 입·퇴사 현황 및 월 합계
			// --------------------------------------------------------------------------------------------
			for (int i = 0; i <= orgList.size(); i++) {
				boolean total = i == orgList.size();
				String orgNm = total ? "전체 합계" : (String)orgList.get(i).get("orgNm");
				//
				Map<String, Object> row = new LinkedHashMap<String, Object>();
				row.put("부서", total ? "월 합계" : orgNm);
				//
				for (Map.Entry<String, String> column : colMap.entrySet()) {
					String key = orgNm + "_" + column.getValue();
					Map<String, Object> stat = statList.get(key);
					Object hire = stat == null ? 0 : stat.get("hireTotal");
					Object leav = stat == null ? 0 : stat.get("leavTotal");
					//
					if (hireOnly) {
						row.put(column.getKey(), hire);
					} else if (leavOnly) {
						row.put(column.getKey(), leav);
					} else {
						row.put(column.getKey(), hire + " / " + leav);
					}
				}
				defaultList.add(row);
			}

			// --------------------------------------------------------------------------------------------
			// 엑셀 다운로드
			// --------------------------------------------------------------------------------------------
			excelMap.put("headTit", "입·퇴사 현황");
			excelMap.put("unit", unit + " (명)");
			excelMap.put("fileNm", "입·퇴사 현황");
			excelMap.put("statistics", true);
			//
			fileService.excelDown(defaultList, excelMap, request, response);

		} catch (Exception e) {
			throw e;
		}
	}

	// 프로젝트 공수 현황 조회
	public void statsInqyService2010(Model model, HashMap<String, Object> paramMap) throws Exception {
		List<HashMap<String, Object>> defaultList = null;
		List<HashMap<String, Object>> empList = new ArrayList<HashMap<String, Object>>();
		List<String> ymList = new ArrayList<String>();
		//
		HashMap<String, Object> statList = new HashMap<String, Object>();
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 프로젝트 목록 조회
			// --------------------------------------------------------------------------------------------
			defaultList = projDao.projInqyDao1010(new HashMap<String, Object>());
			model.addAttribute("projList", defaultList);
			
			// 프로젝트가 없는 경우
			if (defaultList.isEmpty()) {
				return;
			}
			
			// 첫 조회 시 첫번째 프로젝트 선택
			if (paramMap.get("srchProjId") == null || "".equals(paramMap.get("srchProjId"))) {
				paramMap.put("srchProjId", defaultList.get(0).get("projId"));
			}

			// --------------------------------------------------------------------------------------------
			// 프로젝트 연월 조회
			// --------------------------------------------------------------------------------------------
			for (HashMap<String, Object> row : defaultList) {
				if (row.get("projId").equals(paramMap.get("srchProjId"))) {
					// 선택한 프로젝트 저장
					model.addAttribute("defaultInfo", row);
					ymList = statsDao.statsInqyDao2020(row);
					break;
				}
			}
			//
			model.addAttribute("ymList", ymList);

			// --------------------------------------------------------------------------------------------
			// 프로젝트 공수 현황 목록 조회
			// --------------------------------------------------------------------------------------------
			defaultList = statsDao.statsInqyDao2010(paramMap);
			//
			for (HashMap<String, Object> row : defaultList) {
				// 합계 행 생성
				if ("합계".equals(row.get("yearMm")) && !"전체".equals(row.get("empIdx"))) {
					empList.add(row);
				}
				
				// 공수 데이터 생성
				statList.put(row.get("empIdx") + "_" + row.get("yearMm"), row.get("effort"));
			}
			//
			model.addAttribute("empList", empList);
			model.addAttribute("statList", statList);

		} catch (Exception e) {
			throw e;
		}
	}

	// 프로젝트 공수 현황 엑셀 다운로드
	@SuppressWarnings("unchecked")
	public void statsInqyService2020(Model model, HashMap<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response) throws Exception {
		List<Map<String, Object>> defaultList = new ArrayList<Map<String, Object>>();
		List<Map<String, Object>> empList = null;
		List<String> ymList = null;
		Map<String, Object> statList = null;
		Map<String, Object> defaultInfo = null;
		HashMap<String, Object> excelMap = new HashMap<String, Object>();
		//
		try {
			// --------------------------------------------------------------------------------------------
			// 프로젝트 공수 현황 조회
			// --------------------------------------------------------------------------------------------
			statsInqyService2010(model, paramMap);
			empList = (List<Map<String, Object>>)model.getAttribute("empList");
			ymList = (List<String>)model.getAttribute("ymList");
			statList = (Map<String, Object>)model.getAttribute("statList");
			defaultInfo = (Map<String, Object>)model.getAttribute("defaultInfo");

			// --------------------------------------------------------------------------------------------
			// 참여자별 공수 현황 및 월 합계
			// --------------------------------------------------------------------------------------------
			for (int i = 0; i <= empList.size(); i++) {
				boolean total = i == empList.size();
				String empIdx = "전체";
				String participant = "월 합계";
				//
				if (!total) {
					Map<String, Object> emp = empList.get(i);
					String orgNm = utilService.nvlProc((String)emp.get("orgNm"));
					String empNm = utilService.nvlProc((String)emp.get("empNm"));
					String rankNm = utilService.nvlProc((String)emp.get("rankNm"));
					//
					empIdx = String.valueOf(emp.get("empIdx"));
					participant = (orgNm + " " + empNm + " " + rankNm).trim();
				}
				//
				Map<String, Object> row = new LinkedHashMap<String, Object>();
				row.put("참여자", participant);
				//
				for (String ym : ymList) {
					Object effort = statList.get(empIdx + "_" + ym);
					row.put(ym, effort == null ? 0 : effort);
				}
				//
				row.put("합계", statList.get(empIdx + "_합계"));
				defaultList.add(row);
			}

			// --------------------------------------------------------------------------------------------
			// 엑셀 다운로드
			// --------------------------------------------------------------------------------------------
			excelMap.put("headTit", defaultInfo.get("projTitle"));
			excelMap.put("unit", "단위  M/M");
			excelMap.put("fileNm", "공수 현황");
			excelMap.put("effort", true);
			excelMap.put("statistics", true);
			//
			fileService.excelDown(defaultList, excelMap, request, response);

		} catch (Exception e) {
			throw e;
		}
	}
}
