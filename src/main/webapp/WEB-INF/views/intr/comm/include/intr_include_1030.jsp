<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<header class="site_header">
	<div class="header_canvas">
		<!-- 로고 및 메인 화면 이동 -->
		<a class="header_brand" href="${sessionScope.menuType eq Const.MENU_ADMIN ? 'intrMainInqy1030.do' : 'intrMainInqy1020.do'}">
			<img src="resources/images/icon/icon_logo.png" width="24" height="24" alt="">
			INTR SYSTEM
		</a>
		
		<!-- 마이페이지, 조직도, 로그아웃 -->
		<div class="header_wrap">
			<div class="header_state">
				<a class="header_account" href="intrMainInqy1040.do?menuType=${Encode.forHtmlAttribute(Encode.forUriComponent(menuType))}&empIdx=${Encode.forHtmlAttribute(Encode.forUriComponent(loginInfo.empIdx))}">My Page</a>
				<button type="button" class="header_action" onclick="orgCall();">조직도</button>
				<button type="button" class="header_action" onclick="logoutProc();">로그아웃</button>
			</div>
		</div>
		
		<!-- 상단 메뉴 -->
		<div class="menu_wrap">
			<nav class="nav">
				<ul class="ul_1">
					<c:forEach var="list" items="${menuList}" varStatus="status">
						<c:if test="${list.lv eq 1}">
                            <li class="nav_item li_1">
                                <a class="nav_link a_1" onclick="goMenu(this);"
								   menuUrl="${Encode.forHtmlAttribute(list.menuUrl)}"
								   menuPos="top"
								   menuCd="${Encode.forHtmlAttribute(list.menuCd)}"
								   leadMenuCd="${Encode.forHtmlAttribute(list.leadMenuCd)}"
								   empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(list.menuNm)}
								</a>
							</li>
						</c:if>
					</c:forEach>
				</ul>
			</nav>
			
			<!-- 관리자 권한이 있는 경우 사용자·관리자 화면 전환 -->
			<c:if test="${loginInfo.roleYn eq 'Y'}">
				<div class="header_modes">
					<button type="button" class="${sessionScope.menuType eq Const.MENU_USER ? 'header_mode_active' : ''}" aria-pressed="${sessionScope.menuType eq Const.MENU_USER}" onclick="userCall();">
						${Const.USER}
					</button>
					<button type="button" class="${sessionScope.menuType eq Const.MENU_ADMIN ? 'header_mode_active' : ''}" aria-pressed="${sessionScope.menuType eq Const.MENU_ADMIN}" onclick="adminCall();">
						${Const.ADMIN}
					</button>
				</div>
			</c:if>
		</div>
	</div>
</header>

<script>
	// 조직도 조회 팝업
	function orgCall(){
		try {
			//
			var obj = new Object();
			
			obj["menuUrl"] = "intrPopupInqy2041.do";
			obj["areaType"] = "org";
			obj["width"] = "700";
			obj["height"] = "550";
			//		
			ajaxPopup(obj);
			
		} catch (error) {
	        console.error("[Error] 조직도 조회 팝업 : ", error.message);
		}
	}
</script>

<!-- 조직도 팝업 -->
<div id="orgArea" class="popupArea hide">
	<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_2040.jsp"></c:import>	
</div>
