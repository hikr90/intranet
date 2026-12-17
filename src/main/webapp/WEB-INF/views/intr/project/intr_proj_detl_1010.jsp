<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
				formSubmit('intrProjInqy1010.do');
				
			} catch (error) {
		        console.error("[Error] 목록으로 : ", error.message);
			}
		}
		
		// 수정 화면
		function modCall() {
			try {
				//
				formSubmit('intrProjInqy1040.do');
				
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
								<input type="hidden" id="projId" name="projId" value="<c:out value='${defaultInfo.projId}' />">
								<input type="hidden" id="page" name="page" value="<c:out value='${param.page}' />">
								<input type="hidden" id="menuUrl" name="menuUrl" value="<c:out value='${param.menuUrl}' />">
								<input type="hidden" id="srchNm" name="srchNm" value="<c:out value='${param.srchNm}' />">
								<input type="hidden" id="srchSdt" name="srchSdt" value="<c:out value='${param.srchSdt}' />">
								<input type="hidden" id="srchEdt" name="srchEdt" value="<c:out value='${param.srchEdt}' />">
								<input type="hidden" id="srchStatNm" name="srchStatNm" value="<c:out value='${param.srchStatNm}' />">
								<input type="hidden" id="srchStatCd" name="srchStatCd" value="<c:out value='${param.srchStatCd}' />">
								<input type="hidden" name="srchPrjtCd" value="<c:out value='${param.srchPrjtCd}' />">
								<input type="hidden" name="srchPrjtNm" value="<c:out value='${param.srchPrjtNm}' />">
								<input type="hidden" id="srchIdx" name="srchIdx" value="<c:out value='${param.srchIdx}' />">
								
								<div class="post_wrap">
                                    <h2 class="content_heading document_heading">프로젝트 상세
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="listCall();">목록으로</button>
                                    </h2>
                                    <div class="post_view form_panel form_document">
                                        <dl class="form_row">
                                            <dt class="form_label">제목</dt>
                                            <dd class="form_value"><c:out value="${defaultInfo.projTitle}" /></dd>
                                            <dt class="form_label">담당자</dt>
                                            <dd class="form_value"><c:out value="${defaultInfo.orgNm}" /> <c:out value="${defaultInfo.ownerNm}" /> <c:out value="${defaultInfo.rankNm}" /></dd>
										</dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">프로젝트 유형</dt>
                                            <dd class="form_value form_pair">
                                                <c:out value="${defaultInfo.projtypeNm}" />
                                            </dd>
											<dt class="form_label">계약기간</dt>
												<dd class="form_value">
													<span class="date">
														<c:out value="${defaultInfo.projSdt}" /> ~ <c:out value="${defaultInfo.projEdt}" />
													</span>
											</dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">진행상태</dt>
                                            <dd class="form_value"><c:out value="${defaultInfo.statusNm}" /></dd>
                                            <dt class="form_label">발주처</dt>
                                            <dd class="form_value form_pair">
                                                <c:out value="${defaultInfo.clientNm}" />
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">설명/개요</dt>
                                            <dd class="post_text form_value form_content editor_content">
                                                <div class="editor_body">
                                                    <c:out value="${defaultInfo.projCont}" />
                                                </div>
                                            </dd>
										</dl>
									</div><!-- End post_view -->
		
                                    <div class="btn_right btn_wrap">
										<div class="float_right">
                                            <button type="button" class="btn_navy_thin btn_action action_compact" onclick="modCall();">수정</button>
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
