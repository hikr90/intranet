<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.intr.utils.XssUtils" %>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
<script src="${pageContext.request.contextPath }/resources/js/editor_script.js"></script>
<script type="text/javascript">
	$(document).ready(function() {
		// 에디터
		editorCall();
	});

	// 목록으로
	function backCall() {
		try {
			//
			formSubmit('intrAprvInqy1010.do');
			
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
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>
		
		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">					
							<div class="form_area">
								<input type="hidden" id="aprvId" name="aprvId" value="${Encode.forHtmlAttribute(defaultInfo.aprvId)}">
								<input type="hidden" id="empIdx" name="empIdx" value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
								<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
								<input type="hidden" id="tempCd" name="tempCd" value="${Encode.forHtmlAttribute(empty defaultInfo.aprvId ? tempInfo.tempCd : defaultInfo.tempCd)}">
								<input type="hidden" id="temptypeCd" name="temptypeCd" value="${Encode.forHtmlAttribute(empty defaultInfo.aprvId ? tempInfo.temptypeCd : defaultInfo.temptypeCd)}">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
								<input type="hidden" id="filetypeCd" name="filetypeCd" value="APRV">
										
								<div class="post_wrap aprv">
                                    <h2 class="content_heading">휴가 신청서</h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row aprv_pair">
                                            <dt class="form_label">
												<label for="aprvTitle">기안명 <span class="required_mark">*</span></label>
											</dt>
                                            <dd class="form_value">
                                                <input class="form_input" type="text" id="aprvTitle" value="${Encode.forHtmlAttribute(defaultInfo.aprvTitle)}" title="기안명" name="aprvTitle" isRequired="Y">
											</dd>
                                            <dt class="form_label">
												<label for="projPnm">프로젝트명 <span class="required_mark">*</span></label>
											</dt>
                                            <dd class="form_value">
                                                <div class="aprv_picker">
                                                    <input type="text" id="projPnm" value="${Encode.forHtmlAttribute(defaultInfo.projTitle)}" class="form_input" title="프로젝트명" name="projPnm" readonly="readonly" isRequired="Y">
                                                    <input type="button" class="btn_blue vertical_top btn_action" value="선택" onclick="projCall();">
                                                </div>
												<input type="hidden" id="projPcd" name="projId" value="${Encode.forHtmlAttribute(defaultInfo.projId)}">
											</dd>
										</dl>
                                        <dl class="form_row aprv_pair">
                                            <dt class="form_label">휴가 유형 <span class="required_mark">*</span></dt>
                                            <dd class="form_value form_pair form_select">
									        	<div class="select_wrap">
													<div id="leavList" class="sList select_box choice_value">
														${Encode.forHtml(empty defaultInfo.aprvId ? leavList[1].codeNm : defaultInfo.leavtypeNm)}
													</div>
													<input type="hidden" id="leavtypeCd" name="leavtypeCd" value="${Encode.forHtmlAttribute(empty defaultInfo.aprvId ? leavList[1].codeCd : defaultInfo.leavtypeCd)}">
													<input type="hidden" id="leavtypeNm" name="leavtypeNm" value="${Encode.forHtmlAttribute(empty defaultInfo.aprvId ? leavList[1].codeNm : defaultInfo.leavtypeNm)}">
											
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${leavList}">
															<c:if test="${list.codeCd != null and list.codeCd != ''}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																	${Encode.forHtml(list.codeNm)}
																</li>
															</c:if>
														</c:forEach>
													</ul>
												</div>
									    	</dd>
                                            <dt class="form_label">대직자</dt>
                                            <dd class="form_value">
                                                <div class="aprv_picker">
                                                    <input type="text" id="empPnm" class="form_input" title="대직자" value="${Encode.forHtmlAttribute(defaultInfo.substNm)}" readonly="readonly">
                                                    <input type="button" class="btn_blue vertical_top btn_action" value="선택" onclick="empCall();">
                                                </div>
                                                <input type="hidden" id="empPcd" name="substIdx" value="${Encode.forHtmlAttribute(defaultInfo.substIdx)}">
											</dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">휴가 기간 <span class="required_mark">*</span></dt>
                                            <dd class="form_value">
                                                <fmt:parseDate value="${defaultInfo.leavSdt}" pattern="yyyyMMdd" var="leavSdtDate" />
                                                <fmt:formatDate value="${leavSdtDate}" pattern="yyyy-MM-dd" var="leavSdt" />
                                                <input type="text" class="srch_cdt_date srchDt form_input" id="leavSdt" name="leavSdt" title="휴가기간 (시작)" value="${Encode.forHtmlAttribute(leavSdt)}" readonly="readonly" isRequired="Y" />
													~
                                                <fmt:parseDate value="${defaultInfo.leavEdt}" pattern="yyyyMMdd" var="leavEdtDate" />
                                                <fmt:formatDate value="${leavEdtDate}" pattern="yyyy-MM-dd" var="leavEdt" />
                                                <input type="text" class="srch_cdt_date srchDt form_input" id="leavEdt" name="leavEdt" title="휴가기간 (종료)" value="${Encode.forHtmlAttribute(leavEdt)}" readonly="readonly" isRequired="Y" />
											</dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">사유 <span class="required_mark">*</span></dt>
                                            <dd class="form_value">
                                                <input class="form_input" type="text" id="leavRsn" value="${Encode.forHtmlAttribute(defaultInfo.leavRsn)}" title="사유" name="leavRsn" isRequired="Y">
											</dd>
								        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label for="editor">기안 내용 <span class="required_mark">*</span></label></dt>
                                            <dd class="post_text form_value form_content">
                                                <textarea class="form_textarea" id="editor" name="aprvCont" orgNm="${Encode.forHtmlAttribute(loginInfo.orgNm)}" empNm="${Encode.forHtmlAttribute(loginInfo.empNm)}" rankNm="${Encode.forHtmlAttribute(loginInfo.rankNm)}" title="기안내용" isRequired="Y">
                                                    ${Encode.forHtml(XssUtils.sanitize(empty defaultInfo.aprvId ? tempInfo.tempCont : defaultInfo.aprvCont))}
                                                </textarea>
                                            </dd>
                                        </dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">파일 첨부</dt>
                                            <dd class="form_value">
                                                <div class="file_box form_upload">
                                                    <label class="upload_label btn_action btn_outline" for="fileUpd">업로드</label>
													<h4 class="file_text">업로드할 파일을 선택해주세요.</h4>
                                                    <input type="file" id="fileUpd" name="fileUpd" class="btn_blue btn_action upload_input" multiple="multiple">
												</div>
											</dd>
										</dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label"></dt>
                                            <dd class="post_file form_value form_attachments">
												<div class="file_wrap">
													<!-- 파일 목록 -->
													<c:import url="/WEB-INF/views/intr/comm/include/intr_include_1040.jsp">
														<c:param name="attachmentEditable" value="true" />
													</c:import>
												</div>
											</dd>
										</dl>
									</div><!-- End post_write -->
									
                                    <div class="btn_right btn_wrap">
                                        <button type="button" class="btn_gray_thin btn_action action_compact float_left" onclick="tempProc();">임시저장</button>
                                        <c:if test="${defaultInfo.regIdx eq loginInfo.empIdx and defaultInfo.aprvstepCd eq Const.STEP_0050}">
                                            <button type="button" class="btn_gray_thin btn_action action_compact float_left ml5" onclick="aprvDelProc();">삭제</button>
                                        </c:if>
                                        <button type="button" class="btn_blue_thin btn_action action_compact" onclick="lineRegCall();">기안하기</button>
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">취소</button>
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
