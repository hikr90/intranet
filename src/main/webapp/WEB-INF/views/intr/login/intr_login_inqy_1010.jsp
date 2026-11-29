<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
   	   			obj["width"] = "650"
   	   			obj["height"] = "365";
   	   			//		
   	   			ajaxPopup(obj);
   				
   			} catch (error) {
   		        console.error("[Error] 정보 찾기 팝업 : ", error.message);
   			}
   		}
   		
   		// 로그인
   		function loginProc(f){
   			try {
				var empId = $(f.elements.empId);
				var empPwd = $(f.elements.empPwd);
				
				// 아이디, 비밀번호 값 검증
				if ($.trim(empId.val()) == "") {
					alert("<spring:message code="LOGIN.ID.NONE" javaScriptEscape="true"/>");
					empId.focus();
					return;
				}
				if ($.trim(empPwd.val()) == "") {
					alert("<spring:message code="LOGIN.PWD.NONE" javaScriptEscape="true"/>");
					empPwd.focus();
					return;
				}

   	   			// 유효성 검증
   				if(!requiredProc()){return;};
   				//   			
   				var param = $("#form").serialize();
   				
   	   			$.ajax({
   	   				type:	"post" , 
   	   				url:	"intrMainProc1010.do",
   	   				data:	param,
   	   				dataType:	"text" ,
   	   				success : function(data){
   	   					//
   	   					var json = eval(data);
   	   					if(json[0].res=="NO_ID"){
   	   						alert("<spring:message code="LOGIN.ID.FAIL"/>");
   	   						
   	   					} else if(json[0].res=="NO_PWD") {
   	   						alert("<spring:message code="LOGIN.PWD.FAIL"/>");
   	   						
   	   					} else {
   	   						location.href = "intrMainInqy1020.do";
   	   					}
   	   				},
   	   				error : function(res, status, error){
   	   					alert("<spring:message code="PROC.ERROR"/>");
   	   				}
   	   			});
   	   			
   			} catch (error) {
   		        console.error("[Error] 로그인 : ", error.message);
   			}
   		}
   		
   		// 로그인 정보 입력
   		function setInfo(empId, empPwd){
   			try {
   				//
   	   			$("input[name=empId]").val(empId);
   	   			$("input[name=empPwd]").val(empPwd);
   				
   			} catch (error) {
   		        console.error("[Error] 로그인 정보 입력 : ", error.message);
   			}
   		}
	</script>
</head>
<body id="sub">
	<!-- 정보 찾기 -->
 	<div id="findArea" class="hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1020.jsp"></c:import>	
	</div>

	<!-- 로그인 화면 -->
	<form id="form" method="post" onsubmit="loginProc(this); return false;">
		<div class="body">
			<div class="login_wrap">
				<div class="login_area">
					<h3 class="login_heading">LOGIN</h3>
					<input class="login_input" type="text" placeholder="아이디" title="아이디" id="empId" name="empId" value="">
					<input class="login_input" type="password" id="empPwd" name="empPwd" placeholder="비밀번호" title="비밀번호" value="">
					<input type="submit" class="login_btn cursor" value="로그인">
                    <input type="button" class="btn_find" value="아이디/비밀번호 찾기" onclick="popCall();">
				</div>
					
				<div class="role_area">
					<section class="login_demo_accounts">
						<h3 class="role_list_heading">체험 계정</h3>
						<c:choose>
							<c:when test="${not empty defaultList}">
								<p class="login_demo_hint">계정을 선택한 뒤 로그인하세요.</p>
								<ul class="login_demo_roles scroll_wrap">
									<c:forEach var="role" items="${defaultList}" varStatus="status">
										<c:if test="${status.last or role.roleCd ne defaultList[status.index + 1].roleCd}">
											<li class="login_demo_role">
												<h4><spring:escapeBody htmlEscape="true">${role.roleNm}</spring:escapeBody></h4>
												<div class="login_demo_owners">
													<c:forEach var="owner" items="${defaultList}">
														<c:if test="${role.roleCd eq owner.roleCd}">
															<button type="button" class="login_demo_owner" data-emp-id="<spring:escapeBody htmlEscape="true">${owner.empId}</spring:escapeBody>" data-emp-pwd="<spring:escapeBody htmlEscape="true">${owner.decpwd}</spring:escapeBody>" onclick="setInfo($(this).attr('data-emp-id'), $(this).attr('data-emp-pwd'));"><spring:escapeBody htmlEscape="true">${owner.empNm}</spring:escapeBody></button>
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
