<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(document).ready(function(){
		// 페이지 로드 후 탭 오버플로우 체크
	    isTabOverlow();
		initDutyDetails();
	    
	    // 윈도우 크기가 변경될 때도 체크 (반응형 대응)
	    $(window).resize(function() {
	    	isTabOverlow();
	        initDutyDetails();
	    });
		if (document.fonts) {
			document.fonts.ready.then(initDutyDetails);
		}
	});
	
	// 접기·펼치기 표시
	function initDutyDetails(){
		$("#tabArea .duty_toggle").each(function(){
			let button = $(this);
			let detail = $("#" + button.attr("aria-controls"));
			detail.removeClass("duty_detail_collapsed");
			//
			let lineHeight = parseFloat(detail.css("line-height"));
			let expandable = detail.prop("scrollHeight") > Math.ceil(lineHeight);
			button.prop("hidden", !expandable);
			//
			detail.toggleClass("duty_detail_collapsed", expandable && button.attr("aria-expanded") !== "true");
		});
	}

	// 접기·펼치기 처리
	function toggleCall(element){
		let button = $(element);
		let detail = $("#" + button.attr("aria-controls"));
		let expanded = button.attr("aria-expanded") !== "true";
		//
		button.attr("aria-expanded", String(expanded));
		button.attr("aria-label", expanded ? "업무 상세 접기" : "업무 상세 펼치기");
		//
		detail.toggleClass("duty_detail_collapsed", !expanded);
	}


	// 담당업무 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrDutyInqy1011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#dutyList").html(data);
					initDutyDetails();
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 담당업무 목록 재조회 : ", error.message);
		}
	}
	
</script>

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
						<div class="sub_content">					
							<div class="form_area">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
    
								<div class="post_wrap">
	                                <h2 class="content_heading" id="title">담당업무 조회</h2>

									<!-- 탭 목록 -->
								    <div class="tab_container">
									    <div class="tab_wrapper">
										    <ul class="tab_list">
												<li class="tab_item active">
													<a class="tab_link" href="${pageContext.request.contextPath}/intrDutyInqy1010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}" aria-current="page">담당업무 조회</a>
												</li>
												<li class="tab_item">
													<a class="tab_link" href="${pageContext.request.contextPath}/intrDutyInqy1020.do?empIdx=${Encode.forHtmlAttribute(Encode.forUriComponent(loginInfo.empIdx))}&menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}">담당업무 등록</a>
												</li>
										    </ul>
									    </div>
								    </div>
									
									<div id="tabArea">
										<!-- 담당업무 조회 -->
										<div class="srch_wrap mt5">
											<div class="right_srch_area duty_search">
												<!-- 부서 -->
												<div class="srch_area">
													<label class="srch_label" for="orgNm">부서</label>
													<input type="text" id="orgNm" name="orgNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.orgNm)}" onkeydown="enterCall(this.form);">
												</div>
	
												<!-- 직급 -->
												<div class="srch_area">
													<label class="srch_label" for="rankNm">직급</label>
													<input type="text" id="rankNm" name="rankNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.rankNm)}" onkeydown="enterCall(this.form);">
												</div>
												
												<!-- 업무명 -->
												<div class="srch_area duty_search_name">
													<label class="srch_label" for="srchNm">업무명</label>
													<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
												</div>
												<div class="duty_search_actions">
													<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
													<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
												</div>
			                                </div>
										</div>
										
										<div id="dutyList" class="post_table_wrap">
											<jsp:include page="intr_duty_list_1011.jsp" />
										</div>
										<!-- 담당업무 조회 -->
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
