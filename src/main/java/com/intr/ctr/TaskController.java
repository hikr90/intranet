package com.intr.ctr;

import java.util.HashMap;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.intr.dao.InsaDao;
import com.intr.dao.ProjDao;
import com.intr.svc.CoreService;
import com.intr.svc.TaskService;
import com.intr.utils.Const;

@Controller
public class TaskController {
	//
	@Autowired
	CoreService coreService;

	@Autowired
	TaskService taskService;

	@Autowired
	ProjDao projDao;

	@Autowired
	InsaDao insaDao;
	//
	private final Logger logger = LoggerFactory.getLogger(getClass());

	// 일일 업무보고 목록 조회
	@RequestMapping("/intrTaskInqy1010.do")
	public String intrTaskInqy1010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> orgList = null;
		List<HashMap<String, Object>> projList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 검색 조건 조회
			//--------------------------------------------------------------------------------------------
			orgList = insaDao.insaInqyDao3010(new HashMap<String, Object>());
			model.addAttribute("orgList", orgList);
			//
			projList = projDao.projInqyDao1010(new HashMap<String, Object>());
			model.addAttribute("projList", projList);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_1010;
	}

	// 일일 업무보고 목록 재조회
	@RequestMapping("/intrTaskInqy1011.do")
	public String intrTaskInqy1011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService1010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_1011;
	}

	// 일일 업무보고 상세 조회
	@RequestMapping("/intrTaskInqy1020.do")
	public String intrTaskInqy1020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService1020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 업무 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_1010;
	}

	// 주간 업무보고 목록 조회
	@RequestMapping("/intrTaskInqy2010.do")
	public String intrTaskInqy2010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> orgList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 검색 조건 조회
			//--------------------------------------------------------------------------------------------
			orgList = insaDao.insaInqyDao3010(new HashMap<String, Object>());
			model.addAttribute("orgList", orgList);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 목록 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_2010;
	}

	// 주간 업무보고 목록 재조회
	@RequestMapping("/intrTaskInqy2011.do")
	public String intrTaskInqy2011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService2010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_2011;
	}

	// 주간 업무보고 상세 조회
	@RequestMapping("/intrTaskInqy2020.do")
	public String intrTaskInqy2020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 상세 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService2020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 업무 상세 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_2010;
	}

	// 일일 업무보고 조회
	@RequestMapping("/intrTaskInqy3010.do")
	public String intrTaskInqy3010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 프로젝트 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = projDao.projInqyDao1010(new HashMap<String, Object>());
			model.addAttribute("projList", defaultList);

			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 달력 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService3010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_3010;
	}

	// 일일 업무보고 달력 재조회
	@RequestMapping("/intrTaskInqy3011.do")
	@ResponseBody
	public String intrTaskInqy3011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 달력 재조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService3010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 달력 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		return (String) model.asMap().get("defaultList");
	}

	// 일일 업무보고 상세 화면 조회
	@RequestMapping("/intrTaskInqy3020.do")
	public String intrTaskInqy3020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 상세 화면 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService3020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_3010;
	}

	// 일일 업무보고 등록 화면 조회
	@RequestMapping("/intrTaskInqy3030.do")
	public String intrTaskInqy3030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 등록 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_3011;
	}

	// 일일 업무보고 수정 화면 조회
	@RequestMapping("/intrTaskInqy3040.do")
	public String intrTaskInqy3040(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 수정 화면 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService3030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 수정 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_3012;
	}

	// 일일 업무보고 등록 처리
	@RequestMapping("/intrTaskProc3010.do")
	@ResponseBody
	public String intrTaskProc3010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 등록 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = taskService.taskProcService3010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 등록 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 일일 업무보고 수정 처리
	@RequestMapping("/intrTaskProc3020.do")
	@ResponseBody
	public String intrTaskProc3020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 수정 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = taskService.taskProcService3020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 수정 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 일일 업무보고 삭제 처리
	@RequestMapping("/intrTaskProc3030.do")
	@ResponseBody
	public String intrTaskProc3030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 삭제 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = taskService.taskProcService3030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 일일 업무보고 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 주간 업무보고 조회
	@RequestMapping("/intrTaskInqy4010.do")
	public String intrTaskInqy4010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService4010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_4010;
	}

	// 주간 업무보고 목록 재조회
	@RequestMapping("/intrTaskInqy4011.do")
	public String intrTaskInqy4011(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 메뉴 조회
			//--------------------------------------------------------------------------------------------
			coreService.coreInqyService1010(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 목록 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService4010(model, paramMap);
			
		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 목록 재조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_LIST_4011;
	}

	// 주간 업무보고 상세 화면 조회
	@RequestMapping("/intrTaskInqy4020.do")
	public String intrTaskInqy4020(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 상세 화면 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService4020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 상세 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_4010;
	}

	// 주간 업무보고 등록 화면 조회
	@RequestMapping("/intrTaskInqy4030.do")
	public String intrTaskInqy4030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 일일 업무보고 취합 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService4030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 등록 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_4011;
	}

	// 주간 업무보고 수정 화면 조회
	@RequestMapping("/intrTaskInqy4040.do")
	public String intrTaskInqy4040(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 수정 화면 조회
			//--------------------------------------------------------------------------------------------
			taskService.taskInqyService4020(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 수정 화면 조회 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return Const.VIEW_PATH_TASK + Const.INTR_TASK_DETL_4012;
	}

	// 주간 업무보고 저장 처리
	@RequestMapping("/intrTaskProc4010.do")
	@ResponseBody
	public String intrTaskProc4010(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 저장 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = taskService.taskProcService4010(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 저장 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}

	// 주간 업무보고 삭제 처리
	@RequestMapping("/intrTaskProc4030.do")
	@ResponseBody
	public String intrTaskProc4030(Model model, @RequestParam HashMap<String, Object> paramMap) throws Exception {
		//
		String defaultStr = "";
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 주간 업무보고 삭제 처리
			//--------------------------------------------------------------------------------------------
			defaultStr = taskService.taskProcService4030(model, paramMap);

		} catch (Exception e) {
			//
			logger.debug("Exception : 주간 업무보고 삭제 처리 중 에러가 발생했습니다. (" + e.getMessage() + ")");
			throw e;
		}
		//
		return defaultStr;
	}
}
