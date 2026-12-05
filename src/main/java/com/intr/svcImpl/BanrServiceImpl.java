package com.intr.svcImpl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.intr.dao.BanrDao;
import com.intr.dao.FileDao;
import com.intr.svc.BanrService;
import com.intr.svc.FileService;
import com.intr.svc.UtilService;

@Service
@Transactional(rollbackFor = Exception.class)
public class BanrServiceImpl implements BanrService {
	@Autowired
	UtilService utilService;

	@Autowired
	FileService fileService;

	@Autowired
	FileDao fileDao;

	@Autowired
	BanrDao banrDao;

	// 배너 목록 조회
	public void banrInqyService1010(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 페이징 처리
			//--------------------------------------------------------------------------------------------
			utilService.setPaging(model, paramMap);

			//--------------------------------------------------------------------------------------------
			// 배너 목록 조회
			//--------------------------------------------------------------------------------------------
			defaultList = banrDao.banrInqyDao1010(paramMap);
			model.addAttribute("defaultList", defaultList);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 배너 상세 조회
	public void banrInqyService1020(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 배너 상세 정보
			//--------------------------------------------------------------------------------------------
			defaultInfo = banrDao.banrInqyDao1020(paramMap);
			model.addAttribute("defaultInfo", defaultInfo);

		} catch (Exception e) {
			//
			throw e;
		}
	}

	// 배너 등록
	public String banrProcService1010(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		String defaultStr = "";
		String resStr = "NO";
		String fileId = "";
		int resInt = 0;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 파일 등록
			//--------------------------------------------------------------------------------------------
			fileId = fileService.fileUpload(model, paramMap, request);
			paramMap.put("fileId", fileId);

			//--------------------------------------------------------------------------------------------
			// 배너 등록
			//--------------------------------------------------------------------------------------------
			resInt = banrDao.banrProcDao1010(paramMap);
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

	// 배너 삭제
	public String banrProcService1020(Model model, String [] deleteList) throws Exception {
		//
	    String defaultStr = "";
	    String resStr = "NO";
	    int resInt = 0;
	    //
	    try {
	        // 값 세팅
	        HashMap<String, Object> paramMap = new HashMap<String, Object>();
	        paramMap.put("deleteList", deleteList);

	        // 배너 삭제 전 파일 ID 조회
	        List<String> fileIds = new ArrayList<String>();

	        for (String banrId : deleteList) {
	            HashMap<String, Object> tempMap = new HashMap<String, Object>();
	            tempMap.put("banrId", banrId);
	            //
	            HashMap<String, Object> banrInfo = banrDao.banrInqyDao1020(tempMap);
	            String fileId = (String) banrInfo.get("fileId");

	            if (fileId != null && !fileId.isEmpty() && !fileIds.contains(fileId)) {
	                fileIds.add(fileId);
	            }
	        }

	        // 배너 사용 중지
	        resInt = banrDao.banrProcDao1030(paramMap);

	        // 첨부파일 사용 중지
	        for (String fileId : fileIds) {
	            HashMap<String, Object> fileMap = new HashMap<String, Object>();
	            fileMap.put("fileId", fileId);
	            fileDao.fileProcDao1020(fileMap);
	        }

	        // 결과 반환
	        if (resInt > 0) {
	            resStr = "YES";
	        }
	        defaultStr = String.format("[{'res':'%s'}]", resStr);

	    } catch (Exception e) {
	        throw e;
	    }
	    //
	    return defaultStr;
	}

	// 배너 수정
	public String banrProcService1030(Model model, HashMap<String, Object> paramMap, MultipartHttpServletRequest request) throws Exception {
		//
		HashMap<String, Object> defaultInfo = null;
		String defaultStr = "";
		String resStr = "NO";
		String fileId = "";
		int resInt = 0;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 배너 상세 정보
			//--------------------------------------------------------------------------------------------
			defaultInfo = banrDao.banrInqyDao1020(paramMap);
			paramMap.put("fileId", defaultInfo.get("fileId"));

			//--------------------------------------------------------------------------------------------
			// 파일 수정
			//--------------------------------------------------------------------------------------------
			fileId = fileService.fileUpload(model, paramMap, request);
			paramMap.put("fileId", fileId);

			//--------------------------------------------------------------------------------------------
			// 배너 수정
			//--------------------------------------------------------------------------------------------
			resInt = banrDao.banrProcDao1020(paramMap);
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
}
