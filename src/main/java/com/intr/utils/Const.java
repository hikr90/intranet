package com.intr.utils;

public class Const {
	//--------------------------------------------------------------------------------------------
	// 공통
	//--------------------------------------------------------------------------------------------
	public static final String USER 	= "사용자";										// 사용자
	public static final String ADMIN 	= "관리자";									// 관리자
	public static final String MENU_USER 	= "0"; 									// 사용자 코드
	public static final String MENU_ADMIN 	= "1"; 								// 관리자 코드

	public static final String HIRE_0010 			= "HIRE_0010"; 				// 재직
	public static final String HIRE_0020 		= "HIRE_0020"; 				// 퇴사
	
	public static final String STEP_0010 		= "STEP_0010";				// 결재진행중
	public static final String STEP_0020 		= "STEP_0020";				// 결재완료
	public static final String STEP_0030 		= "STEP_0030"; 				// 결재반송
	public static final String STEP_0040 		= "STEP_0040"; 				// 결재취소
	public static final String STEP_0050 		= "STEP_0050"; 				// 임시저장
	
	public static final String TYPE_0010 		= "TYPE_0010"; 				// 기안
	public static final String TYPE_0020 		= "TYPE_0020"; 				// 결재
	public static final String TYPE_0030 		= "TYPE_0030"; 				// 참조
	
	public static final String RSLT_0010 		= "RSLT_0010"; 				// 승인
	public static final String RSLT_0020 		= "RSLT_0020"; 				// 반송
	public static final String RSLT_0030 		= "RSLT_0030"; 				// 취소

	public static final String CAL_0010 			= "CAL_0010"; 				// 업무
	public static final String CAL_0020 			= "CAL_0020"; 				// 일정
	
	public static final String PROC_0010 		= "PROC_0010"; 				// 조회
	public static final String PROC_0020 		= "PROC_0020"; 			// 처리

	public static final String SCOP_0010 		= "SCOP_0010"; 				// 전체 공개
	public static final String SCOP_0020 		= "SCOP_0020"; 			// 부서 공개
	public static final String SCOP_0030 		= "SCOP_0030"; 			// 나만 조회
	
	public static final String SUCCESS 		= "Y"; 									// 성공
	public static final String FAIL 				= "N"; 									// 실패
	
	public static final String TEMP_LEAV 		= "Leav"; 						// 휴가 신청서
	public static final String TEMP_EXP 		= "Exp"; 							// 지출결의서
	public static final String TEMP_ITEM 		= "Item"; 							// 물품반입 신청서
	public static final String TEMP_CORP 		= "Corp"; 						// 법인카드 정산서
	
	//--------------------------------------------------------------------------------------------
	// 매뉴얼
	//--------------------------------------------------------------------------------------------
	public static final String INTR_WORD  = "intr_table.docx"; 		// WORD
	public static final String INTR_EXCEL  = "intr_data.xlsx"; 			// EXCEL
	public static final String INTR_PPT  = "intr_project.pptx"; 			// PPT
	
	//--------------------------------------------------------------------------------------------
	// 페이징
	//--------------------------------------------------------------------------------------------
	public final static int BLOCKLIST = 10; 			// 페이지 목록 수
	public final static int BLOCKPAGE = 5; 			// 페이지 페이지 수
	
	//--------------------------------------------------------------------------------------------
	// 폴더 경로
	//--------------------------------------------------------------------------------------------
	public static final String INTR_PATH        = "/WEB-INF/views/intr";       						// 프로젝트
	public static final String VIEW_PATH_APRV   = INTR_PATH + "/aprv/";        			// 결재
	public static final String VIEW_PATH_BANR   = INTR_PATH + "/banr/";        			// 배너
	public static final String VIEW_PATH_BOARD  = INTR_PATH + "/board/";  			    // 공지사항
	public static final String VIEW_PATH_DUTY   = INTR_PATH + "/duty/";    			    // 담당업무
	public static final String VIEW_PATH_EMP    = INTR_PATH + "/emp/";     				    // 사원
	public static final String VIEW_PATH_INSA   = INTR_PATH + "/insa/"; 				       	// 인사 (부서·직급)
	public static final String VIEW_PATH_LOG    = INTR_PATH + "/log/";      					// 로그
	public static final String VIEW_PATH_LOGIN  = INTR_PATH + "/login/";       			// 로그인
	public static final String VIEW_PATH_MAIN   = INTR_PATH + "/main/";        			// 메인
	public static final String VIEW_PATH_MTG    = INTR_PATH + "/meeting/";     			// 회의
	public static final String VIEW_PATH_MYPAGE = INTR_PATH + "/mypage/";      	// 내 정보
	public static final String VIEW_PATH_POPUP  = INTR_PATH + "/comm/popup/";  // 팝업
	public static final String VIEW_PATH_PROJ   = INTR_PATH + "/project/";     			// 프로젝트
	public static final String VIEW_PATH_QUERY  = INTR_PATH + "/query/";       			// 쿼리
	public static final String VIEW_PATH_ROLE   = INTR_PATH + "/role/";        				// 권한
	public static final String VIEW_PATH_CODE   = INTR_PATH + "/code/";        			// 코드
	public static final String VIEW_PATH_STATS  = INTR_PATH + "/stats/";       			// 통계
	public static final String VIEW_PATH_TASK   = INTR_PATH + "/task/";        				// 업무
	public static final String VIEW_PATH_TEMP   = INTR_PATH + "/temp/";        			// 기안문 양식
	public static final String VIEW_PATH_CAL   = INTR_PATH + "/cal/";		        			// 캘린더
	
	//--------------------------------------------------------------------------------------------
	// 파일 다운로드 경로
	//--------------------------------------------------------------------------------------------
	public static final String FILE_PATH = "INTR\\FILE"; 						// 파일
	public static final String TEMP_PATH = "INTR\\TEMP"; 				// 임시
	public static final String MANU_PATH  = "dev\\workspace\\intr-system\\intranet\\docs"; 			// 매뉴얼
	
	//--------------------------------------------------------------------------------------------
	// 로그인
	//--------------------------------------------------------------------------------------------
	public static final String INTR_LOGIN_INQY_1010 	= "intr_login_inqy_1010.jsp"; 			// 로그인
	public static final String INTR_LOGIN_INQY_1020 	= "intr_login_inqy_1020.jsp"; 			// 정보 찾기
	
	//--------------------------------------------------------------------------------------------
	// 메인
	//--------------------------------------------------------------------------------------------
	public static final String INTR_MAIN_INQY_1010 	= "intr_main_inqy_1010.jsp"; 				// 메인 (유저)
	public static final String INTR_MAIN_INQY_2010 	= "intr_main_inqy_2010.jsp"; 			// 메인 (관리자)
	
	//--------------------------------------------------------------------------------------------
	// 내정보
	//--------------------------------------------------------------------------------------------
	public static final String INTR_MYPAGE_INQY_1010 = "intr_mypage_detl_1010.jsp"; 	// 내 정보
	
	//--------------------------------------------------------------------------------------------
	// 팝업
	//--------------------------------------------------------------------------------------------
	public static final String INTR_POPUP_INQY_1010 = "intr_popup_inqy_1010.jsp";			// 담당자 팝업
	public static final String INTR_POPUP_INQY_1011 = "intr_popup_inqy_1011.jsp";			// 담당자 재조회
	
	public static final String INTR_POPUP_INQY_1020 = "intr_popup_inqy_1020.jsp";			// 회원정보 찾기 팝업
	public static final String INTR_POPUP_INQY_1021 = "intr_popup_inqy_1021.jsp";			// 팝업 (아이디 찾기)
	public static final String INTR_POPUP_INQY_1022 = "intr_popup_inqy_1022.jsp";			// 팝업 (비밀번호 찾기)

	public static final String INTR_POPUP_INQY_1030 = "intr_popup_inqy_1030.jsp";			// 프로젝트 팝업
	public static final String INTR_POPUP_INQY_1031 = "intr_popup_inqy_1031.jsp";			// 프로젝트 재조회
	
	public static final String INTR_POPUP_INQY_1040 = "intr_popup_inqy_1040.jsp";			// 결재선 팝업
	public static final String INTR_POPUP_INQY_1041 = "intr_popup_inqy_1041.jsp";			// 결재선 재조회
	public static final String INTR_POPUP_INQY_1042 = "intr_popup_inqy_1042.jsp";			// 결재선 목록
	public static final String INTR_POPUP_INQY_1043 = "intr_popup_inqy_1043.jsp";			// 결재선 상세

	public static final String INTR_POPUP_INQY_1050 = "intr_popup_inqy_1050.jsp";			// 결재의견 팝업
	public static final String INTR_POPUP_INQY_1051 = "intr_popup_inqy_1051.jsp";			// 결재의견 입력

	public static final String INTR_POPUP_INQY_1060 = "intr_popup_inqy_1060.jsp";			// 물품 팝업
	public static final String INTR_POPUP_INQY_1061 = "intr_popup_inqy_1061.jsp";			// 물품 등록
	public static final String INTR_POPUP_INQY_1062 = "intr_popup_inqy_1062.jsp";			// 물품 조회
	
	public static final String INTR_POPUP_INQY_1070 = "intr_popup_inqy_1070.jsp";			// 정산내역 팝업
	public static final String INTR_POPUP_INQY_1071 = "intr_popup_inqy_1071.jsp";			// 정산내역 등록
	public static final String INTR_POPUP_INQY_1072 = "intr_popup_inqy_1072.jsp";			// 정산내역 조회
	
	public static final String INTR_POPUP_INQY_1080 = "intr_popup_inqy_1080.jsp";			// 휴가 팝업
	public static final String INTR_POPUP_INQY_1081 = "intr_popup_inqy_1081.jsp";			// 휴가 조회

	public static final String INTR_POPUP_INQY_1090 = "intr_popup_inqy_1090.jsp";			// 회의 팝업
	public static final String INTR_POPUP_INQY_1091 = "intr_popup_inqy_1091.jsp";			// 회의 등록
	public static final String INTR_POPUP_INQY_1092 = "intr_popup_inqy_1092.jsp";			// 회의 상세
	public static final String INTR_POPUP_INQY_1093 = "intr_popup_inqy_1093.jsp";			// 회의 수정
	
	public static final String INTR_POPUP_INQY_2010 = "intr_popup_inqy_2010.jsp";			// 비밀번호 변경 팝업 (마이페이지)
	public static final String INTR_POPUP_INQY_2011 = "intr_popup_inqy_2011.jsp";			// 비밀번호 변경 (마이페이지)

	public static final String INTR_POPUP_INQY_2020 = "intr_popup_inqy_2020.jsp";		// 로그 메세지 팝업
	public static final String INTR_POPUP_INQY_2021 = "intr_popup_inqy_2021.jsp";			// 로그 메세지 상세
	
	public static final String INTR_POPUP_INQY_2030 = "intr_popup_inqy_2030.jsp";		// 개인 일정 팝업
	public static final String INTR_POPUP_INQY_2031 = "intr_popup_inqy_2031.jsp";			// 개인 일정 등록
	public static final String INTR_POPUP_INQY_2032 = "intr_popup_inqy_2032.jsp";		// 개인 일정 상세
	public static final String INTR_POPUP_INQY_2033 = "intr_popup_inqy_2033.jsp";		// 개인 일정 수정

	public static final String INTR_POPUP_INQY_2040 = "intr_popup_inqy_2040.jsp";		// 조직도 팝업
	public static final String INTR_POPUP_INQY_2041 = "intr_popup_inqy_2041.jsp";			// 조직도 재조회
	public static final String INTR_POPUP_INQY_2042 = "intr_popup_inqy_2042.jsp";		// 조직도 재조회 조회
	
	public static final String INTR_POPUP_INQY_2050 = "intr_popup_inqy_2050.jsp";		// API 팝업
	public static final String INTR_POPUP_INQY_2051 = "intr_popup_inqy_2051.jsp";			// API 조회
	
	public static final String INTR_POPUP_INQY_2060 = "intr_popup_inqy_2060.jsp";		// 그룹코드 선택 팝업
	public static final String INTR_POPUP_INQY_2061 = "intr_popup_inqy_2061.jsp";			// 그룹코드 목록 조회

	//--------------------------------------------------------------------------------------------
	// 공지사항
	//--------------------------------------------------------------------------------------------
	public static final String INTR_BOARD_LIST_1010 = "intr_board_list_1010.jsp";				// 공지사항 목록 (관리자)
	public static final String INTR_BOARD_LIST_1011 = "intr_board_list_1011.jsp";				// 공지사항 목록 재조회
	public static final String INTR_BOARD_DETL_1010 = "intr_board_detl_1010.jsp";			// 공지사항 상세 
	public static final String INTR_BOARD_DETL_1020 = "intr_board_detl_1020.jsp";			// 공지사항 등록
	public static final String INTR_BOARD_DETL_1030 = "intr_board_detl_1030.jsp";			// 공지사항 수정
	public static final String INTR_BOARD_LIST_2010 = "intr_board_list_2010.jsp";			// 공지사항 목록 (사용자)
	public static final String INTR_BOARD_LIST_2011 = "intr_board_list_2011.jsp";				// 공지사항 목록 재조회
	public static final String INTR_BOARD_DETL_2010 = "intr_board_detl_2010.jsp";			// 공지사항 상세
	
	//--------------------------------------------------------------------------------------------
	// 업무일지
	//--------------------------------------------------------------------------------------------
	public static final String INTR_TASK_LIST_1010 = "intr_task_list_1010.jsp";					// 업무 조회 (관리자)
	public static final String INTR_TASK_LIST_1011 = "intr_task_list_1011.jsp";						// 업무 조회 재조회
	public static final String INTR_TASK_DETL_1010 = "intr_task_detl_1010.jsp";					// 업무 상세

	public static final String INTR_TASK_LIST_2010 = "intr_task_list_2010.jsp";					// 업무 조회 (관리자)
	public static final String INTR_TASK_LIST_2011 = "intr_task_list_2011.jsp";					// 업무 조회 재조회
	public static final String INTR_TASK_DETL_2010 = "intr_task_detl_2010.jsp";				// 업무 상세

	public static final String INTR_TASK_LIST_3010 = "intr_task_list_3010.jsp";					// 업무 보고 (사용자)
	public static final String INTR_TASK_DETL_3010 = "intr_task_detl_3010.jsp";				// 업무 보고 상세
	public static final String INTR_TASK_DETL_3011 = "intr_task_detl_3011.jsp";					// 업무 보고 등록
	public static final String INTR_TASK_DETL_3012 = "intr_task_detl_3012.jsp";				// 업무 보고 수정
	
	public static final String INTR_TASK_LIST_4010 = "intr_task_list_4010.jsp";					// 주간 업무보고 (사용자)
	public static final String INTR_TASK_LIST_4011 = "intr_task_list_4011.jsp";					// 주간 업무보고 목록 재조회
	public static final String INTR_TASK_DETL_4010 = "intr_task_detl_4010.jsp";				// 주간 업무보고 상세
	public static final String INTR_TASK_DETL_4011 = "intr_task_detl_4011.jsp";					// 주간 업무보고 등록
	public static final String INTR_TASK_DETL_4012 = "intr_task_detl_4012.jsp";				// 주간 업무보고 수정
	
	//--------------------------------------------------------------------------------------------
	// 사원
	//--------------------------------------------------------------------------------------------
	public static final String INTR_EMP_LIST_1010 = "intr_emp_list_1010.jsp";						// 사원 목록 (사용자)
	public static final String INTR_EMP_LIST_1011 = "intr_emp_list_1011.jsp";						// 사원 목록 재조회
	public static final String INTR_EMP_LIST_2010 = "intr_emp_list_2010.jsp";						// 사원 목록 (관리자)
	public static final String INTR_EMP_LIST_2011 = "intr_emp_list_2011.jsp";						// 사원 목록 재조회
	public static final String INTR_EMP_DETL_1010 = "intr_emp_detl_1010.jsp";					// 사원 등록
	public static final String INTR_EMP_DETL_1020 = "intr_emp_detl_1020.jsp";					// 사원 수정
	public static final String INTR_EMP_DETL_1030 = "intr_emp_detl_1030.jsp";					// 사원 상세
	public static final String INTR_EMP_DETL_2010 = "intr_emp_detl_2010.jsp";					// 사원 조회

	//--------------------------------------------------------------------------------------------
	// 인사 (부서·직급) 
	//--------------------------------------------------------------------------------------------
	public static final String INTR_INSA_LIST_1010 = "intr_insa_list_1010.jsp";						// 부서 목록
	public static final String INTR_INSA_LIST_1011 = "intr_insa_list_1011.jsp";						// 부서 목록 재조회
	public static final String INTR_INSA_DETL_1010 = "intr_insa_detl_1010.jsp";					// 부서 상세
	public static final String INTR_INSA_LIST_2010 = "intr_insa_list_2010.jsp";					// 직급 목록
	public static final String INTR_INSA_LIST_2011 = "intr_insa_list_2011.jsp";						// 직급 목록 재조회
	public static final String INTR_INSA_DETL_2010 = "intr_insa_detl_2010.jsp";				// 직급 상세
	
	//--------------------------------------------------------------------------------------------
	// 담당업무
	//--------------------------------------------------------------------------------------------
	public static final String INTR_DUTY_LIST_1010 = "intr_duty_list_1010.jsp";					// 담당업무 조회
	public static final String INTR_DUTY_LIST_1011 = "intr_duty_list_1011.jsp";						// 담당업무 목록 재조회
	public static final String INTR_DUTY_DETL_1010 = "intr_duty_detl_1010.jsp";				// 담당업무 등록

	//--------------------------------------------------------------------------------------------
	// 기안문 양식
	//--------------------------------------------------------------------------------------------
	public static final String INTR_TEMP_LIST_1010 = "intr_temp_list_1010.jsp"; 					// 기안문 양식 목록
	public static final String INTR_TEMP_LIST_1011 = "intr_temp_list_1011.jsp"; 					// 기안문 양식 목록 재조회
	public static final String INTR_TEMP_DETL_1010 = "intr_temp_detl_1010.jsp";				// 기안문 양식 상세

	//--------------------------------------------------------------------------------------------
	// 코드
	//--------------------------------------------------------------------------------------------
	public static final String INTR_CODE_LIST_1010 = "intr_code_list_1010.jsp"; 					// 그룹코드 목록
	public static final String INTR_CODE_LIST_1011 = "intr_code_list_1011.jsp"; 					// 그룹코드 목록 재조회

	public static final String INTR_CODE_DETL_1010 = "intr_code_detl_1010.jsp";				// 그룹코드 상세
	public static final String INTR_CODE_DETL_1020 = "intr_code_detl_1020.jsp";				// 그룹코드 등록
	public static final String INTR_CODE_DETL_1030 = "intr_code_detl_1030.jsp";				// 그룹코드 수정

	public static final String INTR_CODE_LIST_2010 = "intr_code_list_2010.jsp"; 				// 코드 목록
	public static final String INTR_CODE_LIST_2011 = "intr_code_list_2011.jsp"; 					// 코드 목록 재조회

	public static final String INTR_CODE_DETL_2010 = "intr_code_detl_2010.jsp";				// 코드 상세
	public static final String INTR_CODE_DETL_2020 = "intr_code_detl_2020.jsp";			// 코드 등록
	public static final String INTR_CODE_DETL_2030 = "intr_code_detl_2030.jsp";			// 코드 수정

	//--------------------------------------------------------------------------------------------
	// 권한
	//--------------------------------------------------------------------------------------------
	public static final String INTR_ROLE_LIST_1010 = "intr_role_list_1010.jsp"; 					// 권한 목록
	public static final String INTR_ROLE_LIST_1011 = "intr_role_list_1011.jsp"; 						// 권한 목록 재조회

	public static final String INTR_ROLE_DETL_1010 = "intr_role_detl_1010.jsp";					// 권한 상세
	public static final String INTR_ROLE_DETL_1020 = "intr_role_detl_1020.jsp";				// 권한 등록
	public static final String INTR_ROLE_DETL_1030 = "intr_role_detl_1030.jsp";				// 권한 수정

	public static final String INTR_ROLE_LIST_2010 = "intr_role_list_2010.jsp"; 					// 권한 목록 (메뉴 권한)
	public static final String INTR_ROLE_LIST_2011 = "intr_role_list_2011.jsp"; 					// 권한 목록
	
	public static final String INTR_ROLE_LIST_3010 = "intr_role_list_3010.jsp"; 					// 권한 목록 (사용자 권한)
	public static final String INTR_ROLE_LIST_3011 = "intr_role_list_3011.jsp"; 					// 권한 목록

	//--------------------------------------------------------------------------------------------
	// 결재
	//--------------------------------------------------------------------------------------------
	public static final String INTR_APRV_LIST_1010 = "intr_aprv_list_1010.jsp"; 					// 기안 작성 목록
	public static final String INTR_APRV_LIST_1011 = "intr_aprv_list_1011.jsp"; 					// 기안 양식 목록 재조회
	public static final String INTR_APRV_DETL_1010 = "intr_aprv_detl_1010.jsp"	;				// 기안 작성 상세 (휴가 신청서)
	public static final String INTR_APRV_DETL_1011 = "intr_aprv_detl_1011.jsp"	;				// 기안 작성 상세 (지출결의서)
	public static final String INTR_APRV_DETL_1012 = "intr_aprv_detl_1012.jsp"	;				// 기안 작성 상세 (물품반입 신청서)
	public static final String INTR_APRV_DETL_1013 = "intr_aprv_detl_1013.jsp"	;				// 기안 작성 상세 (법인카드 정산서)
	
	public static final String INTR_APRV_LIST_2010 = "intr_aprv_list_2010.jsp"; 					// 결재 조회
	public static final String INTR_APRV_LIST_2011 = "intr_aprv_list_2011.jsp"; 					// 결재 목록 재조회
	public static final String INTR_APRV_DETL_2010 = "intr_aprv_detl_2010.jsp"	;			// 결재 상세 (휴가 신청서)
	public static final String INTR_APRV_DETL_2011 = "intr_aprv_detl_2011.jsp"	;				// 결재 상세 (지출결의서)
	public static final String INTR_APRV_DETL_2012 = "intr_aprv_detl_2012.jsp"	;			// 결재 상세 (물품반입 신청서)
	public static final String INTR_APRV_DETL_2013 = "intr_aprv_detl_2013.jsp"	;			// 결재 상세 (법인카드 정산서)

	public static final String INTR_APRV_LIST_3010 = "intr_aprv_list_3010.jsp";					// 결재선 관리
	public static final String INTR_APRV_LIST_3011 = "intr_aprv_list_3011.jsp";					// 결재선 관리 재조회
	public static final String INTR_APRV_LIST_3012 = "intr_aprv_list_3012.jsp";					// 결재선 등록
	public static final String INTR_APRV_LIST_3013 = "intr_aprv_list_3013.jsp";					// 결재선 상세

	//--------------------------------------------------------------------------------------------
	// 캘린더
	//--------------------------------------------------------------------------------------------
	public static final String INTR_CAL_LIST_1010 = "intr_cal_list_1010.jsp";							// 일정 관리
	
	//--------------------------------------------------------------------------------------------
	// 쿼리
	//--------------------------------------------------------------------------------------------
	public static final String INTR_QUERY_DETL_1010 = "intr_query_detl_1010.jsp";			// 쿼리 입력
	public static final String INTR_QUERY_DETL_1011 = "intr_query_detl_1011.jsp";			// 쿼리 결과
	
	//--------------------------------------------------------------------------------------------
	// 프로젝트
	//--------------------------------------------------------------------------------------------
	public static final String INTR_PROJ_LIST_1010 = "intr_proj_list_1010.jsp"; 					// 프로젝트 목록
	public static final String INTR_PROJ_LIST_1011 = "intr_proj_list_1011.jsp"; 						// 프로젝트 목록 재조회
	public static final String INTR_PROJ_DETL_1010 = "intr_proj_detl_1010.jsp"	;				// 프로젝트 상세
	public static final String INTR_PROJ_DETL_1020 = "intr_proj_detl_1020.jsp"	;				// 프로젝트 등록
	public static final String INTR_PROJ_DETL_1030 = "intr_proj_detl_1030.jsp";				// 프로젝트 수정

	public static final String INTR_PROJ_LIST_2010 = "intr_proj_list_2010.jsp"; 					// 프로젝트 목록
	public static final String INTR_PROJ_LIST_2011 = "intr_proj_list_2011.jsp"; 					// 프로젝트 목록 재조회
	public static final String INTR_PROJ_DETL_2010 = "intr_proj_detl_2010.jsp";				// 프로젝트 상세
	
	//--------------------------------------------------------------------------------------------
	// 회의
	//--------------------------------------------------------------------------------------------
	public static final String INTR_MTG_LIST_1010 = "intr_mtg_list_1010.jsp"; 						// 회의 목록
	public static final String INTR_MTG_LIST_1011 = "intr_mtg_list_1011.jsp"; 						// 회의 목록 재조회
	
	//--------------------------------------------------------------------------------------------
	// 배너
	//--------------------------------------------------------------------------------------------
	public static final String INTR_BANR_LIST_1010 = "intr_banr_list_1010.jsp";					// 배너 목록
	public static final String INTR_BANR_LIST_1011 = "intr_banr_list_1011.jsp";					// 배너 목록 재조회
	public static final String INTR_BANR_DETL_1010 = "intr_banr_detl_1010.jsp";				// 배너 상세
	public static final String INTR_BANR_DETL_1020 = "intr_banr_detl_1020.jsp";				// 배너 등록
	public static final String INTR_BANR_DETL_1030 = "intr_banr_detl_1030.jsp";				// 배너 수정

	//--------------------------------------------------------------------------------------------
	// 로그
	//--------------------------------------------------------------------------------------------
	public static final String INTR_LOG_LIST_1010 = "intr_log_list_1010.jsp"; 						// 로그 목록 조회
	public static final String INTR_LOG_LIST_1011 = "intr_log_list_1011.jsp"; 							// 로그 목록 재조회
	
	//--------------------------------------------------------------------------------------------
	// 통계
	//--------------------------------------------------------------------------------------------
	public static final String INTR_STATS_LIST_1010 = "intr_stats_list_1010.jsp"; 				// 입·퇴사 현황
	public static final String INTR_STATS_LIST_1011 = "intr_stats_list_1011.jsp"; 					// 입·퇴사 현황 목록 재조회
	public static final String INTR_STATS_LIST_2010 = "intr_stats_list_2010.jsp"; 				// 프로젝트 공수 현황
	public static final String INTR_STATS_LIST_2011 = "intr_stats_list_2011.jsp"; 				// 프로젝트 공수 현황 목록 재조회
}
