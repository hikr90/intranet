<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script src="https://t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script>
	$(document).ready(function(){
		$('.left_area').html('');
	});

	// 수정 처리
	function updProc(f){
		try {
			// 유효성 검증
			if($("#addr").val() == ''){
				alert("<spring:message code="MYPAGE.ADDR.NONE"/>");
				return;
			}
			if($("#addrInfo").val() == ''){
				alert("<spring:message code="MYPAGE.ADDR.INFO.NONE"/>");
				return;
			}
			if($("#email").val() == ''){
				alert("<spring:message code="MYPAGE.EMAIL.NONE"/>");
				return;
			}
			
			// 연락처
			var regex = /^010-\d{4}-\d{4}$/;
			
			if(!regex.test($("#mobNo").val())){
				alert("<spring:message code="EMP.MOB.FAIL"/>");
				return;
			}
			//
			if(confirm("수정하시겠습니까?")){
				var fileList = setFormData();
				//
	   			$.ajax({
					url:"intrEmpProc1020.do",
					processData : false,
					contentType : false,
					data: fileList,
					type : 'POST',
	   				success : function(data){
	   						var json = eval(data);
	   						
	   						if(json[0].res=='YES'){
	   							alert("<spring:message code="PROC.SUCCESS"/>");
		   						$("#cancel").trigger('click');
		   						
	   						}else{
	   							alert("<spring:message code="PROC.FAIL"/>");
								return;	   							
	   						}
	   				},
	   				error : function(res, status, error){
	   					//
	   					alert("<spring:message code="PROC.ERROR"/>");
	   				}
	   			});
			}
			
		} catch (error) {
	        console.error("[Error] 수정 처리 : ", error.message);
		}
	}
	
	// 비밀번호 변경 팝업
	function popCall(){
		try {
   			// 비밀번호 변경 팝업
   			var obj = new Object();
   			//
   			obj["menuUrl"] = "intrPopupInqy2011.do";
   			obj["areaType"] = "pwd";
   			obj["width"] = "650"
   			obj["height"] = "365";
   			//		
   			ajaxPopup(obj);
			
		} catch (error) {
	        console.error("[Error] 비밀번호 변경 팝업 : ", error.message);
		}
	}
	
	// 비밀번호 변경 검증
	function checkPwd(newPwdConfElement){
		try {
			//
			var newPwd = $("#newPwd").val();	// 변경 비밀번호
			var newPwdConf = newPwdConfElement.value;	// 변경 비밀번호 확인
			//
			if (newPwd == newPwdConf) {
		        $("#checkPwd").text("");
		    } else if(newPwd != newPwdConf) {
		        $("#checkPwd").text("비밀번호가 불일치합니다.");
		    }
			
		} catch (error) {
	        console.error("[Error] 비밀번호 변경 검증 : ", error.message);
		}
	}
</script>
<body id="main">
<!-- 비밀번호 변경 -->
<div id="pwdArea" class="hide">
	<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_2010.jsp"></c:import>	
</div>

<form id="form" name="form" method="POST">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>
		
	<div class="main_wrap mypage_layout">
		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">					
							<div class="form_area">
								<div class="post_wrap">
                                    <h2 class="content_heading">마이페이지
		                            	<span class="float_right">
                                            <input type="button" class="btn_blue_thin btn_action action_compact" value="비밀번호 변경" onclick="popCall();">
										</span>
		                            </h2>
		                            <input type="hidden" name="empIdx" value="<c:out value='${defaultInfo.empIdx}' />">
		                            <input type="hidden" name="empId" value="<c:out value='${defaultInfo.empId}' />">
		                            <input type="hidden" name="setOrgCd" value="<c:out value='${defaultInfo.orgCd}' />">
		                            <input type="hidden" name="setRankCd" value="<c:out value='${defaultInfo.rankCd}' />">
		                            <input type="hidden" name="isMale" value="<c:out value='${defaultInfo.isMale}' />">
		                            
                                    <div class="mypage_profile">
                                        <c:choose>
                                            <c:when test="${defaultInfo.profileYn eq 'Y'}">
                                                <img id="empImg" src="intrEmpInqy1099.do?fileId=<c:out value='${defaultInfo.fileId}' />" alt="프로필 사진">
                                            </c:when>
                                            <c:otherwise>
                                                <img id="empImg" src="resources/images/icon/icon_profile.png" alt="기본 프로필 사진">
                                            </c:otherwise>
                                        </c:choose>
                                        <div>
                                            <h3><c:out value="${defaultInfo.empNm}" /></h3>
                                            <p><c:out value="${defaultInfo.orgNm}" /> · <c:out value="${defaultInfo.rankNm}" /></p>
                                            <dl class="mypage_profile_meta">
                                                <div><dt>아이디</dt><dd><c:out value="${defaultInfo.empId}" /></dd></div>
                                                <div><dt>성별</dt><dd>${defaultInfo.isMale eq 'Y' ? '남자' : '여자'}</dd></div>
                                                <div><dt>권한</dt><dd>${empVO.roleYn eq 'Y' ? '관리자' : '사용자'}</dd></div>
                                            </dl>
                                        </div>
                                    </div>

                                    <section class="form_panel mypage_contact">
                                        <h3 class="role_list_heading">연락처 및 주소</h3>
                                        <div class="mypage_contact_fields">
                                            <label class="mypage_field" for="mobNo">
                                                <span>연락처</span>
                                                <input class="form_input" type="text" id="mobNo" name="mobNo" maxlength="13" value="<c:out value='${defaultInfo.mobNo}' />" onkeyup="mobProc(this);">
                                            </label>
                                            <label class="mypage_field" for="email">
                                                <span>메일 주소</span>
                                                <input class="form_input" type="text" id="email" name="email" value="<c:out value='${defaultInfo.email}' />">
                                            </label>
                                            <div class="mypage_field mypage_field_wide">
                                                <label for="addr">주소</label>
                                                <div class="mypage_address">
                                                    <input class="form_input" type="text" id="addr" name="addr" value="<c:out value='${defaultInfo.addr}' />" readonly>
                                                    <button type="button" class="btn_blue btn_action action_compact" onclick="addrProc();">주소 검색</button>
                                                </div>
                                            </div>
                                            <label class="mypage_field mypage_field_wide" for="addrInfo">
                                                <span>상세 주소</span>
                                                <input class="form_input" type="text" id="addrInfo" name="addrInfo" value="<c:out value='${defaultInfo.addrInfo}' />">
                                            </label>
                                        </div>
                                    </section>


                                    <div class="btn_right btn_wrap">
                                        <button type="button" class="btn_navy_thin btn_action action_compact" onclick="updProc(this.form);">수정완료</button>
                                        <button type="button" id="cancel" class="btn_outline btn_action action_compact" onclick="location.href='${Encode.forJavaScript(menuType eq '0' ? 'intrMainInqy1020.do' : 'intrMainInqy1030.do')}'">취소</button>
		                            </div>
		                    	</div><!-- End post_wrap -->
							</div><!-- End form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>
	
<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
