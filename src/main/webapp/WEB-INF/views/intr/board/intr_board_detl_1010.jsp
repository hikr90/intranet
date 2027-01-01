<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.intr.utils.XssUtils" %>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
	<script type="text/javascript">
		// 목록으로
		function listCall() {
			try {
				//
				formSubmit('intrBoardInqy1010.do');
				
			} catch (error) {
		        console.error("[Error] 목록으로 : ", error.message);
			}
		}
		
		// 수정 화면
		function modCall() {
			try {
				//
				formSubmit('intrBoardInqy1040.do');
				
			} catch (error) {
		        console.error("[Error] 수정 화면 : ", error.message);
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
								<input type="hidden" id="empIdx" name="empIdx"  value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
								<input type="hidden" id="brdId" name="brdId" value="${Encode.forHtmlAttribute(defaultInfo.brdId)}">
								<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
								<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
								<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
								<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
								<input type="hidden" id="useYn" name="useYn" value="${Encode.forHtmlAttribute(param.useYn)}">
								<input type="hidden" id="srchIdx" name="srchIdx" value="${Encode.forHtmlAttribute(param.srchIdx)}">
								
								<div class="post_wrap">
                                    <h2 class="content_heading document_heading">공지사항 상세
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="listCall();">목록으로</button>
                                    </h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row">
                                            <dt class="form_label">제목</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.brdTitle)}
                                            </dd>
                                            <dt class="form_label">작성일자</dt>
                                            <dd class="form_value">
												<span class="date">
													<fmt:parseDate value="${defaultInfo.regDt}" var="parseDt" pattern="yyyyMMdd"/>
													<fmt:formatDate value="${parseDt}" var="fomatDt" pattern="yyyy-MM-dd"/>
													${Encode.forHtml(fomatDt)}
												</span>
											</dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">상단 고정</dt>
                                            <dd class="form_value">
                                                ${defaultInfo.pinYn eq 'Y' ? '예' : '아니오'}
                                            </dd>
                                            <dt class="form_label">사용여부</dt>
                                            <dd class="form_value">
                                                ${defaultInfo.useYn eq 'Y' ? '사용' : (defaultInfo.useYn eq 'N' ? '미사용' : '')}
                                            </dd>
                                        </dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">부서</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.orgNm)}
                                            </dd>
                                            <dt class="form_label">작성자</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.empNm)}
                                            </dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">내용</dt>
                                            <dd class="post_text form_value form_content editor_content">
                                                <div class="editor_body scroll_wrap">
                                                    ${XssUtils.sanitize(defaultInfo.brdCont)}
                                                </div>
                                            </dd>
										</dl>
                                        <dl class="post_file form_row">
                                            <dt class="form_label">첨부파일</dt>
                                            <dd class="post_file form_value form_attachments">
												<div class="file_wrap">
													<input type="hidden" id="fileId" name="fileId" value="${Encode.forHtmlAttribute(defaultInfo.fileId)}">
													<c:import url="/WEB-INF/views/intr/comm/include/intr_include_1040.jsp">
														<c:param name="attachmentDownload" value="true" />
													</c:import>
													<c:if test="${empty fileList}">첨부파일이 없습니다.</c:if>
												</div>
											</dd>
										</dl>
									</div><!-- End post_view -->
		
                                    <div class="btn_right btn_wrap">
										<div class="float_right">
											<c:if test="${defaultInfo.empIdx eq loginInfo.empIdx}">
                                                <button type="button" class="btn_navy_thin btn_action action_compact" onclick="modCall();">수정</button>
											</c:if>
										</div>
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
