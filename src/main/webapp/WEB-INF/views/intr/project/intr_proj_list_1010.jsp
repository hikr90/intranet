<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 검색 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrProjInqy1011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#projList").html(data);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 프로젝트 목록 재조회 : ", error.message);
		}
	}

	// 등록 화면 조회
	function regCall(){
		try {
			//
			formSubmit("intrProjInqy1020.do");
			
		} catch (error) {
	        console.error("[Error] 등록 화면 조회 : ", error.message);
		}
	}
	
	// 상세 화면 조회
	function detCall(projId) {
		try {
			//
			$("#projId").val(projId);
			formSubmit("intrProjInqy1030.do");
			
		} catch (error) {
	        console.error("[Error] 상세 화면 조회 : ", error.message);
		}
	}
	
	// 공지사항 삭제
	function delProc(f){
		try {
			// 삭제 배열 저장
			var deleteList = [];
			$(".deleteIdx").each(function(idx, tag){
				if($("#deleteIdx"+idx).is(':checked')){
					//				
					deleteList.push($("#deleteIdx"+idx).val());
				}
			});
			// 유효성 체크
			if(deleteList.length==0){
				alert("<spring:message code="CHECK.NONE"/>");
				return;
			}	
			//				
			if(confirm('삭제하시겠습니까?')){
				//
	   			$.ajax({
	   				type:	"post" , 
	   				traditional: true,
	   				url:	"intrProjProc1020.do",
	   				data:	{
	   					"deleteList":deleteList
	   				},
	   				success : function(data){
	   					var json = eval(data);
	   					
	   					if(json[0].res=="YES"){
	   						alert("<spring:message code="PROC.SUCCESS"/>");
							location.href="intrProjInqy1010.do?menuUrl=intrProjInqy1010.do";
	   	   					
	   					} else {
	   						alert("<spring:message code="PROC.ERROR"/>");
	   						return;
	   					}
	   				},
	   				error : function(res, status, error){
	   					alert("<spring:message code="PROC.ERROR"/>");
	   				}
	   			});
			}
			
		} catch (error) {
	        console.error("[Error] 공지사항 삭제 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" name="form" method="POST">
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
									<input type="hidden" id="projId" name="projId" value="">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									
                                    <h2 class="content_heading">프로젝트 관리
										<span class="float_right">
                                            <input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
                                            <input type="button" class="btn_gray_thin btn_action action_compact" value="삭제" onclick="delProc(this.form);">
										</span>
									</h2>
									
									<div class="srch_wrap">
											<div class="right_srch_area">
												<!-- 진행상태 -->
												<div class="srch_area">
													<label class="srch_label">프로젝트 유형</label>
													<div class="select_wrap">
														<div id="prjtList" class="sList select_box choice_value">
															${Encode.forHtml(empty param.srchPrjtNm ? '전체' : param.srchPrjtNm)}
														</div>
														<input type="hidden" name="srchPrjtCd" value="${Encode.forHtmlAttribute(param.srchPrjtCd)}">
														<input type="hidden" name="srchPrjtNm" value="${Encode.forHtmlAttribute(param.srchPrjtNm)}">
														<ul class="sUl select_ul scroll_wrap choice_options">
															<c:forEach var="type" items="${prjtList}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(type.codeNm)}" setCd="${Encode.forHtmlAttribute(type.codeCd)}">
																	${Encode.forHtml(type.codeNm)}
																</li>
															</c:forEach>
														</ul>
													</div>
												</div>
												<div class="srch_area">
													<label class="srch_label">진행상태</label>
													<div class="select_wrap">
														<div id="statList" class="sList select_box choice_value">
															${Encode.forHtml(empty param.srchStatNm ? '전체' : param.srchStatNm)}
														</div>
														<input type="hidden" name="srchStatCd" value="${Encode.forHtmlAttribute(param.srchStatCd)}">
														<input type="hidden" name="srchStatNm" value="${Encode.forHtmlAttribute(param.srchStatNm)}">
													
														<ul class="sUl select_ul scroll_wrap choice_options">
															<c:forEach var="list" items="${statList}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																	${Encode.forHtml(list.codeNm)}
																</li>
															</c:forEach>
														</ul>
													</div>
												</div>
												
												<!-- 수행일자 -->
												<div class="srch_area">
													<label class="srch_label">수행일자</label>
													<input type="text" class="srch_cdt_date srchDt" id="srchSdt" name="srchDt" value="${Encode.forHtmlAttribute(param.srchDt)}" placeholder="연도-월-일" readonly="readonly" />
												</div>
												
												<!-- 프로젝트명 -->
												<div class="float_right">
													<div class="srch_area">
														<label class="srch_label">프로젝트명</label>
														<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
													
                                                        <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                        <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
													</div>
			                                	</div>
											</div>
										</div>
									
									<div id="projList" class="post_table_wrap">
										<jsp:include page="intr_proj_list_1011.jsp" />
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
