package com.intr.security;

import java.util.ArrayList;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.User;

public class CustomUserDetails extends User {
	private static final long serialVersionUID = 1L;

	//--------------------------------------------------------------------------------------------
	// 로그인 직원 정보
	//--------------------------------------------------------------------------------------------
	private final String empIdx, empNm, orgNm, rankNm, roleYn;

	public CustomUserDetails(String empId, String empPwd, String empIdx, String empNm, String orgNm, String rankNm, String roleYn) {
		super(empId, empPwd, new ArrayList<GrantedAuthority>());
		this.empIdx = empIdx;
		this.empNm = empNm;
		this.orgNm = orgNm;
		this.rankNm = rankNm;
		this.roleYn = roleYn;
	}

	public String getEmpId() {
		return getUsername();
	}

	public String getEmpIdx() {
		return empIdx;
	}

	public String getEmpNm() {
		return empNm;
	}

	public String getOrgNm() {
		return orgNm;
	}

	public String getRankNm() {
		return rankNm;
	}

	public String getRoleYn() {
		return roleYn;
	}
}
