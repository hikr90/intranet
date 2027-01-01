<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 	uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(document).ready(function() {
		$("#insaTree .a_btn").first().trigger("click");
	});

	// 목록 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrInsaInqy2011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#insaTree").html(data);
					$("#rankCd").val("");
					$("#tree_info").html("");
					$("#insaTree .a_btn").first().trigger("click");
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 직급 목록 조회 : ", error.message);
		}
	}

	// 상세 조회
	function detCall(rankCd) {
		try {
			//
			$("#rankCd").val(rankCd);
			$("#insaTree .a_btn").removeClass("list_bg");
			$("#" + rankCd).addClass("list_bg");
			$("#tree_info").html("");
			//
			$.ajax({
				type : 'post',
				url : 'intrInsaInqy2020.do',
				data : $("#form").serialize(),
				dataType : 'html',
				success : function(data) {
					if ($("#rankCd").val() == rankCd) {
						$("#tree_info").html(data);
					}
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 직급 상세 조회 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" name="form" onsubmit="return false;">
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
								<div class="post_wrap role_workspace">
									<input type="hidden" id="rankCd" name="rankCd">
									<h2 class="content_heading">
										부서·직급 조회
									</h2>
									<div class="tab_container">
										<div class="tab_wrapper">
											<ul class="tab_list">
												<li class="tab_item">
													<a class="tab_link" href="${pageContext.request.contextPath}/intrInsaInqy1010.do">부서</a>
												</li>
												<li class="tab_item active">
													<a class="tab_link" href="${pageContext.request.contextPath}/intrInsaInqy2010.do" aria-current="page">직급</a>
												</li>
											</ul>
										</div>
									</div>

									<div class="srch_wrap mt5">
										<div class="srch_area">
											<label class="srch_label" for="srchNm">
												직급명
											</label>
											<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
											<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
											<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall(); listCall(this.form);">
										</div>
									</div>

									<div class="tree_wrap tree_workspace permission_workspace">
										<div id="tree_area" class="scroll_wrap tree_area tree_navigation role_list_panel">
											<h3 class="role_list_heading">
												직급 목록
											</h3>
											<div id="insaTree" class="tree">
												<jsp:include page="intr_insa_list_2011.jsp"/>
											</div>
										</div>
										<div id="tree_info" class="tree_info tree_detail pl20"></div>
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
