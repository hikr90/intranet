<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.intr.utils.XssUtils" %>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
<script type="text/javascript">
	$(document).ready(function() {
		// 추가, 저장 감춤
		$(".procBtn").addClass('hide');
		$(".viewBtn").removeClass('hide');
	});

	// 목록으로
	function backCall() {
		try {
			//
			formSubmit('intrAprvInqy2010.do');
			
		} catch (error) {
	        console.error("[Error] 목록으로 : ", error.message);
		}
	}
</script>
</head>
<body id="main">
<form id="form" method="POST" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<!-- 담당자 팝업 -->
 	<div id="empArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1010.jsp"></c:import>	
	</div>

	<!-- 프로젝트 팝업 -->
 	<div id="projArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1030.jsp"></c:import>	
	</div>
	
	<!-- 결재선 팝업 -->
 	<div id="lineArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1040.jsp"></c:import>	
	</div>
	
	<!-- 결재의견 팝업 -->
	<div id="opinArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1050.jsp"></c:import>	
	</div>
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>
		
		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">					
							<div class="form_area">
								<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
								<input type="hidden" id="aprvId" name="aprvId" value="${Encode.forHtmlAttribute(defaultInfo.aprvId)}">
								<input type="hidden" id="fileId" name="fileId" value="${Encode.forHtmlAttribute(defaultInfo.fileId)}">
								<input type="hidden" name="zipTitle" value="${Encode.forHtmlAttribute(defaultInfo.aprvTitle)}">
								<input type="hidden" id="currAprvSno" name="currAprvSno" value="${Encode.forHtmlAttribute(defaultInfo.currAprvSno)}">
								<input type="hidden" id="empIdx" name="empIdx" value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
								<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
								<input type="hidden" id="tempCd" name="tempCd" value="${Encode.forHtmlAttribute(defaultInfo.tempCd)}">
								<input type="hidden" id="temptypeCd" name="temptypeCd" value="${Encode.forHtmlAttribute(defaultInfo.temptypeCd)}">
								<input type="hidden" id="returnUrl" name="returnUrl" value="${Encode.forHtmlAttribute(param.returnUrl)}">
								<input type="hidden" id="filetypeCd" name="filetypeCd" value="APRV">
								<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
								<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
								<input type="hidden" id="srchStepCd" name="srchStepCd" value="${Encode.forHtmlAttribute(param.srchStepCd)}">
										
                                <div class="post_wrap aprv aprv_detail">
                                    <h2 class="content_heading document_heading">휴가 신청서
                                        <span class="aprv_step ${Encode.forHtmlAttribute(defaultInfo.aprvstepCd)}">
                                            ${Encode.forHtml(defaultInfo.aprvstepNm)}
                                        </span>
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">목록으로</button>
                                        <button type="button" class="btn_outline btn_action action_compact mr5" onclick="lineCall('${Encode.forJavaScript(defaultInfo.aprvId)}');">결재선 조회</button>
                                    </h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row aprv_pair">
                                            <dt class="form_label">기안명</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.aprvTitle)}
                                            </dd>
                                            <dt class="form_label">프로젝트명</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.projTitle)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row aprv_pair">
                                            <dt class="form_label">기안자</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.orgNm)} ${Encode.forHtml(defaultInfo.empNm)} ${Encode.forHtml(defaultInfo.rankNm)}
                                            </dd>
                                            <dt class="form_label">기안일자</dt>
                                            <dd class="form_value">
                                                <span class="date">
                                                    <fmt:parseDate value="${defaultInfo.regDt}" var="parseDt" pattern="yyyyMMdd"/>
                                                    <fmt:formatDate value="${parseDt}" pattern="yyyy-MM-dd"/>
                                                </span>
                                            </dd>
                                        </dl>
                                        <dl class="form_row aprv_pair">
                                            <dt class="form_label">휴가 유형</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.leavtypeNm)}
                                            </dd>
                                            <dt class="form_label">대직자</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.substNm)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">휴가 기간</dt>
                                            <dd class="form_value">
                                                <span class="date">
                                                    <fmt:parseDate value="${defaultInfo.leavSdt}" var="parseDt" pattern="yyyyMMdd"/>
                                                    <fmt:formatDate value="${parseDt}" pattern="yyyy-MM-dd"/>
                                                		</span> ~ <span class="date">
                                                    <fmt:parseDate value="${defaultInfo.leavEdt}" var="parseDt" pattern="yyyyMMdd"/>
                                                    <fmt:formatDate value="${parseDt}" pattern="yyyy-MM-dd"/>
                                                </span>
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">사유</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.leavRsn)}
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">기안 내용</dt>
                                            <dd class="post_text form_value form_content editor_content">
                                                <div class="editor_body scroll_wrap">
                                                    ${XssUtils.sanitize(defaultInfo.aprvCont)}
                                                </div>
                                            </dd>
                                        </dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">첨부파일</dt>
                                            <dd class="post_file form_value form_attachments">
												<div class="file_wrap">
													<!-- 파일 목록 -->
													<c:import url="/WEB-INF/views/intr/comm/include/intr_include_1040.jsp">
														<c:param name="fileNm"></c:param>
													</c:import>
												</div>
											</dd>
										</dl>
									</div><!-- End post_write -->
									
                                    <div class="btn_right btn_wrap">
										<div class="float_left">
											<c:if test="${not empty fileList and fileList ne '' and fileList.size() > 1}">
                                                <button type="button" class="btn_navy_thin btn_action action_compact mr5" onclick="zipProc();">전체 다운로드</button>
											</c:if>
										</div>
										
										 <!-- 결재 단계 -->
										<c:import url="/WEB-INF/views/intr/comm/btn/intr_btn_inqy_1010.jsp"></c:import>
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
