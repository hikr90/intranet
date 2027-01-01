<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<!DOCTYPE html>
<html>
<head>
	<script type="text/javascript">
   		// 정보 찾기 팝업
   		function popCall(){
   			try {
   	   			// 정보 찾기 팝업
   	   			var obj = new Object();
   	   			//
   	   			obj["menuUrl"] = "intrPopupInqy1021.do";
   	   			obj["areaType"] = "find";
				obj["width"] = "650";
				obj["height"] = "365";
   	   			//		
   	   			ajaxPopup(obj);
   				
   			} catch (error) {
   		        console.error("[Error] 정보 찾기 팝업 : ", error.message);
   			}
   		}
   		
		// 로그인
		function loginProc(button) {
			if ($(button).attr("name") == "selectedEmpId") {
				return setInfo();
			}

			if ($("#empId").val().trim() == "") {
				alert("<spring:message code="LOGIN.ID.NONE" javaScriptEscape="true"/>");
				return false;
			}
			if ($("#empPwd").val().trim() == "") {
				alert("<spring:message code="LOGIN.PWD.NONE" javaScriptEscape="true"/>");
				return false;
			}
			return requiredProc();
		}

		// 직원 선택 시 직접 입력한 로그인 정보는 전송하지 않음
		function setInfo() {
			$("#form").one("formdata", function(event){
				var data = event.originalEvent.formData;
				data.delete("username");
				data.delete("password");
			});
			return true;
		}
	</script>
</head>
<body id="sub">
	<!-- 정보 찾기 -->
 	<div id="findArea" class="hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1020.jsp"></c:import>	
	</div>

	<!-- 로그인 화면 -->
	<form id="form" method="post" action="${pageContext.request.contextPath}/intrMainProc1010.do" onsubmit="return loginProc(event.submitter);">
		<input type="hidden" name="${Encode.forHtmlAttribute(_csrf.parameterName)}" value="${Encode.forHtmlAttribute(_csrf.token)}">
		<div class="body">
			<div class="login_wrap">
				<div class="login_area">
					<h3 class="login_heading">LOGIN</h3>
					<input class="login_input" type="text" placeholder="아이디" title="아이디" id="empId" name="username" value="">
					<input class="login_input" type="password" id="empPwd" name="password" placeholder="비밀번호" title="비밀번호" value="">
					<input type="submit" class="login_btn cursor" value="로그인">
                    <input type="button" class="btn_find" value="아이디/비밀번호 찾기" onclick="popCall();">
				</div>
					
				<div class="role_area">
					<section class="login_demo_accounts">
						<h3 class="role_list_heading">체험 계정</h3>
						<c:choose>
							<c:when test="${not empty defaultList}">
								<p class="login_demo_hint">계정을 선택하면 로그인됩니다.</p>
								<ul class="login_demo_roles scroll_wrap">
									<c:forEach var="role" items="${defaultList}" varStatus="status">
										<c:if test="${status.last or role.roleCd ne defaultList[status.index + 1].roleCd}">
											<li class="login_demo_role">
												<h4>
													${Encode.forHtml(role.roleNm)}
												</h4>
												<div class="login_demo_owners">
													<c:forEach var="owner" items="${defaultList}">
														<c:if test="${role.roleCd eq owner.roleCd}">
															<button type="submit" class="login_demo_owner" name="selectedEmpId" value="${Encode.forHtmlAttribute(owner.empId)}">
																${Encode.forHtml(owner.empNm)}
															</button>
														</c:if>
													</c:forEach>
												</div>
											</li>
										</c:if>
									</c:forEach>
								</ul>
							</c:when>
							<c:otherwise>
								<p class="login_demo_hint">등록된 체험 계정이 없습니다.</p>
							</c:otherwise>
						</c:choose>
					</section>
				</div>
			</div>
		</div>
	</form>
	
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>

</body>
</html>
