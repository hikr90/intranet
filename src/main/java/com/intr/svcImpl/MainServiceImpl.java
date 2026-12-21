package com.intr.svcImpl;

import java.util.HashMap;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.RoleDao;
import com.intr.svc.MainService;
import com.intr.svc.UtilService;

@Service
@Transactional(rollbackFor = Exception.class)
public class MainServiceImpl implements MainService{
	//
	@Autowired
	RoleDao roleDao;
	
	@Autowired
	UtilService utilService;
	
	// 로그인 권한 사용자 조회
	public void mainInqyService1010(Model model) throws Exception {
		//
		List<HashMap<String, Object>> defaultList = null;
		//
		try {
			//--------------------------------------------------------------------------------------------
			// 로그인 권한 사용자 조회
			//--------------------------------------------------------------------------------------------
			defaultList = roleDao.roleInqyDao5010(model);
			//
			if(defaultList != null) {
				for(int i=0;i<defaultList.size();i++) {
					String decPwd = utilService.decryptProc((String)defaultList.get(i).get("empPwd"));
					defaultList.get(i).put("decpwd", decPwd);
				}
			}
			//
			model.addAttribute("defaultList", defaultList);
			
		} catch (Exception e) {
			//
			throw e;
		}
	}
}
