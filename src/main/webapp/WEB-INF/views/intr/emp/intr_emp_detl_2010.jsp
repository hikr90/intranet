<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 목록으로
	function listCall() {
		try {
			//
			formSubmit('intrEmpInqy2010.do');
			
		} catch (error) {
	        console.error("[Error] 목록으로 : ", error.message);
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
		
                                    <h2 class="content_heading document_heading">사원 상세
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="listCall();">목록으로</button>
                                    </h2>
                                    <div class="form_panel">
                                        <dl class="form_row">
                                            <dt class="form_label">프로필 사진</dt>
                                            <dd class="form_value">
                                                <div class="employee_photo employee_photo_detail">
                                                    <c:choose>
                                                        <c:when test="${defaultInfo.profileYn eq 'Y'}">
                                                            <img id="empImg" class="emp_img" width="180" height="200" src="intrEmpInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(defaultInfo.fileId))}" alt="프로필 사진">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img id="empImg" class="emp_img" width="180" height="200" src="resources/images/icon/icon_profile.png" alt="">
                                                            <span>등록된 사진이 없습니다.</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>사원명</label></dt>
                                            <dd class="form_value form_pair">
	                                            ${Encode.forHtml(defaultInfo.empNm)}
	                                        </dd>
	                                        
                                            <dt class="form_label"><label>성별</label></dt>
                                            <dd class="form_value form_pair">
	                                        	<c:choose>
	                                        		<c:when test="${defaultInfo.isMale eq 'Y'}">남자</c:when>
	                                        		<c:otherwise>여자</c:otherwise>
	                                        	</c:choose>
	                                        </dd>
	                                    </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>부서</label></dt>
                                            <dd class="form_value form_pair">
												${Encode.forHtml(defaultInfo.orgNm)}
	                                        </dd>
	                                        
                                            <dt class="form_label"><label>직급</label></dt>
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
                                            <dt class="form_label"><label>주소</label></dt>
                                            <dd class="form_value form_pair">
	                                            ${Encode.forHtml(defaultInfo.addr)}
	                                        </dd>
	                                    </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>아이디</label></dt>
                                            <dd class="form_value form_pair">
	                                            ${Encode.forHtml(defaultInfo.empId)}
	                                        </dd>
                                        </dl>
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