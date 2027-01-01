<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 목록으로
	function backCall() {
		try {
			//
			formSubmit('intrEmpInqy1010.do');
			
		} catch (error) {
	        console.error("[Error] 목록으로 : ", error.message);
		}
	}
	
	// 수정 화면
	function modCall() {
		try {
			//
			formSubmit('intrEmpInqy1040.do');
			
		} catch (error) {
	        console.error("[Error] 수정 화면 : ", error.message);
		}
	}
	
	// 복직, 퇴사 처리
	function resiProc(f){
		try {
			//
			if(confirm("작업 처리하시겠습니까?")){
				var param = $("#form").serialize();
				//
				$.ajax({
		    		type : 'post',
		        	url : 'intrEmpProc1030.do',
		            data : param,
		            dataType : 'html',
		            success : function(data){
		     				//
		     				var json = eval(data);
		   					if(json[0].res=="YES"){
		   						//
		   						alert("<spring:message code="PROC.SUCCESS"/>");
		   						formSubmit('intrEmpInqy1030.do');
		   					} else {
								//
								alert("<spring:message code="PROC.FAIL"/>");
		   					}
		            },
		            error : function(data){
		            	//
						alert("<spring:message code="PROC.ERROR"/>");
		            }
		      	});
			}
			
		} catch (error) {
	        console.error("[Error] 복직, 퇴사 처리 : ", error.message);
		}
	}
	
	// 사원 삭제 처리
	function delProc(f){
		try {
			//
			if(confirm("삭제하시겠습니까?")){
				var param = $("#form").serialize();
				
				$.ajax({
					url:"intrEmpProc1040.do",
					data: param,
					type : 'post',
		            success : function(data){
		     				var json = eval(data);
		     				
		     				if(json[0].res=='YES'){
	   							alert("<spring:message code="PROC.SUCCESS"/>");
								location.href = "intrEmpInqy1010.do?menuUrl=intrEmpInqy1010.do";
		   						
		     				} else {
		     					//
		     					alert("<spring:message code="PROC.FAIL"/>");
								return;	
		     				}
		            },
		            error : function(data){
		            	//
						alert("<spring:message code="PROC.ERROR"/>");
		            }
		      	});
			}
			
		} catch (error) {
	        console.error("[Error] 사원 삭제 처리 : ", error.message);
		}
	}
</script>
</head>
<body id="main">
<form id="form" method="POST">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">					
							<div class="form_area">
								<div class="post_wrap">
									<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
									<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
									<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
									<input type="hidden" id="empIdx" name="empIdx" value="${Encode.forHtmlAttribute(param.empIdx)}">
									<input type="hidden" id="srchHireCd" name="srchHireCd" value="${Encode.forHtmlAttribute(param.srchHireCd)}">
									<input type="hidden" id="srchHireNm" name="srchHireNm" value="${Encode.forHtmlAttribute(param.srchHireNm)}">
		
                                    <h2 class="content_heading document_heading">사원 상세
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">목록으로</button>
                                    </h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row">
                                            <dt class="form_label">사원명</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.empNm)}
                                            </dd>
                                            <dt class="form_label">성별</dt>
                                            <dd class="form_value form_pair">
                                                <c:choose>
                                                    <c:when test="${defaultInfo.isMale eq 'Y'}">남자</c:when>
                                                    <c:otherwise>여자</c:otherwise>
                                                </c:choose>
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">부서</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.orgNm)}
                                            </dd>
                                            <dt class="form_label">직급</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.rankNm)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">연락처</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.mobNo)}
                                            </dd>
                                            <dt class="form_label">이메일</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.email)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">주소</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.addr)}
                                            </dd>
                                            <dt class="form_label">상세 주소</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.addrInfo)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">아이디</dt>
                                            <dd class="form_value form_pair">
                                                ${Encode.forHtml(defaultInfo.empId)}
                                            </dd>
                                            <dt class="form_label">재직 여부</dt>
                                            <dd class="form_value form_pair">
                                                ${defaultInfo.leavYn eq 'Y' ? '재직' : (defaultInfo.leavYn eq 'N' ? '퇴사' : '')}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">프로필 사진</dt>
                                            <dd class="form_value">
                                                <div class="employee_photo">
                                                    <c:choose>
                                                        <c:when test="${defaultInfo.profileYn eq 'Y'}">
                                                            <img id="empImg" class="emp_img" width="56" height="56" src="intrEmpInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(defaultInfo.fileId))}" alt="프로필 사진">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img id="empImg" class="emp_img" width="56" height="56" src="resources/images/icon/icon_profile.png" alt="">
                                                            <span>등록된 사진이 없습니다.</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </dd>
                                        </dl>
                                    </div>

                                    <div class="btn_right btn_wrap">
										<div class="float_right">
											<c:choose>
												<c:when test="${defaultInfo.leavYn eq 'N'}">
                                                    <button type="button" class="btn_gray_thin btn_action action_compact" onclick="delProc(this.form);">삭제</button>
                                                    <button type="button" class="btn_navy_thin btn_action action_compact" onclick="resiProc(this.form);">복직 처리</button>
												</c:when>
												<c:otherwise>
                                                    <button type="button" class="btn_blue_thin btn_action action_compact" onclick="modCall('${Encode.forJavaScript(defaultInfo.empIdx)}')">수정</button>
                                                    <button type="button" class="btn_outline btn_action action_compact" onclick="resiProc(this.form);">퇴사 처리</button>
												</c:otherwise>
											</c:choose>
										</div>
									</div>
		                        </div><!-- End post_wrap -->
							</div><!-- End content_area form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>
	
<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>