<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.intr.utils.XssUtils" %>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(function() {
		CKEDITOR.replace("projCont", { height: 320 });
	});

	// 담당자 선택
	function popCall(){
		try {
			//
			var obj = new Object();
			
			obj["menuUrl"] = "intrPopupInqy1011.do";
   			obj["areaType"] = "emp";
   			obj["width"] = "550"
   			obj["height"] = "420";
   			//		
   			ajaxPopup(obj);
   			
		} catch (error) {
	        console.error("[Error] 담당자 선택 : ", error.message);
		}
	}
	
	// 취소
	function detCall() {
		try {
			//
			formSubmit('intrProjInqy1030.do');
			
		} catch (error) {
	        console.error("[Error] 취소 : ", error.message);
		}
	}
	
	// 수정 처리
	function modProc(f){
		try {
			if (CKEDITOR.instances.projCont) CKEDITOR.instances.projCont.updateElement();
			// 유효성 검증
			if(!requiredProc()){return;};
			//
			var projSdt = $("input[name=projSdt]").val().replaceAll("-","")
			var projEdt = $("input[name=projEdt]").val().replaceAll("-","");
			var status = $("#statList").text();
			var prjtList = $("#prjtList").text();
			
			// 계약기간 검증
			if(projSdt == ''){
				alert("<spring:message code="PROJ.SDT.NONE"/>");
				return;
			}
			if(projEdt == ''){
				alert("<spring:message code="PROJ.EDT.NONE"/>");
				return;
			}
			if(projSdt > projEdt){
				alert("<spring:message code="PROJ.DT.PAST"/>");
				return;
			}
			// 유형, 진행상태 검증
			if (prjtList == "") {
				alert("<spring:message code="PROJ.TYPE.NONE"/>");
				return;
			}
			if(status == ''){
				alert("<spring:message code="PROJ.STAT.NONE"/>");
				return;
			}
			//
			if(confirm("수정하시겠습니까?")){
				var param = $("#form").serialize();
				$.ajax({
					type: 'post',
					url: 'intrProjProc1030.do',
					data: param,
					dataType: 'html',
					success: function(data){
						var json = eval(data);
						if(json[0].res == 'YES'){
							alert("<spring:message code="PROC.SUCCESS"/>");
							location.href = "intrProjInqy1010.do?menuUrl=intrProjInqy1010.do";
						}else if(json[0].res == 'NO'){
							alert("<spring:message code="PROC.FAIL"/>");
							return;
						}else{
							alert("<spring:message code="PROC.EXISTS"/>");
							return;
						}
					},
					error: function(res, status, error){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
			
		} catch (error) {
	        console.error("[Error] 수정 처리 : ", error.message);
		}
	}	
</script>

<body id="main">
<form id="form" method="POST">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>
	
	<!-- 담당자 팝업 -->
 	<div id="empArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1010.jsp"></c:import>	
	</div>
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
			<article class="sub_article">
				<div class="content">
					<div class="sub_content">					
                        <div class="form_area">
							<input type="hidden" id="projId" name="projId" value="${Encode.forHtmlAttribute(defaultInfo.projId)}">
							<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
							<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
							<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
							<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
							<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
							<input type="hidden" id="srchStatNm" name="srchStatNm" value="${Encode.forHtmlAttribute(param.srchStatNm)}">
							<input type="hidden" id="srchStatCd" name="srchStatCd" value="${Encode.forHtmlAttribute(param.srchStatCd)}">
							<input type="hidden" name="srchPrjtCd" value="${Encode.forHtmlAttribute(param.srchPrjtCd)}">
							<input type="hidden" name="srchPrjtNm" value="${Encode.forHtmlAttribute(param.srchPrjtNm)}">
							<input type="hidden" id="srchIdx" name="srchIdx" value="${Encode.forHtmlAttribute(param.srchIdx)}">
							<input type="hidden" id="empPcd" name="ownerIdx" value="${Encode.forHtmlAttribute(defaultInfo.ownerIdx)}">
								
							<div class="post_wrap">
                                <h2 class="content_heading">프로젝트 수정</h2>
                                <div class="post_view form_panel form_document">
                                    <dl class="form_row">
                                        <dt class="form_label">
											<label for="post-title">프로젝트명 <span class="required_mark">*</span></label>
										</dt>
                                        <dd class="form_value">
                                            <input class="form_input" type="text" id="projTitle" title="프로젝트명" name="projTitle" value="${Encode.forHtmlAttribute(defaultInfo.projTitle)}" isRequired="Y">
										</dd>
                                        <dt class="form_label">담당자 <span class="required_mark">*</span></dt>
                                        <dd class="form_value form_picker">
                                            <input type="button" class="btn_blue vertical_top btn_action" value="선택" onclick="popCall();">
                                            <input type="text" id="empPnm" class="form_input field_input" title="담당자" value="${Encode.forHtmlAttribute(defaultInfo.ownerNm)}" disabled="disabled" isRequired="Y">
										</dd>
									</dl>
                                    <dl class="form_row">
                                        <dt class="form_label">프로젝트 유형 <span class="required_mark">*</span></dt>
                                        <dd class="form_value form_pair form_select">
                                            <div class="select_wrap">
                                                <div id="prjtList" class="sList select_box choice_value">
                                                    ${Encode.forHtml(empty defaultInfo.projtypeNm ? '' : defaultInfo.projtypeNm)}
                                                </div>
                                                <input type="hidden" name="projtypeCd" value="${Encode.forHtmlAttribute(defaultInfo.projtypeCd)}">
                                                <input type="hidden" name="projtypeNm" value="${Encode.forHtmlAttribute(defaultInfo.projtypeNm)}">
                                                <ul class="sUl select_ul scroll_wrap choice_options">
                                                    <c:forEach var="type" items="${prjtList}">
                                                        <c:if test="${not empty type.codeCd}">
                                                            <li class="choice_item" setNm="${Encode.forHtmlAttribute(type.codeNm)}" setCd="${Encode.forHtmlAttribute(type.codeCd)}">
                                                                ${Encode.forHtml(type.codeNm)}
                                                            </li>
                                                        </c:if>
                                                    </c:forEach>
                                                </ul>
                                            </div>
                                        </dd>
                                        <dt class="form_label">계약기간 <span class="required_mark">*</span></dt>
                                        <dd class="form_value">
                                            <input type="text" class="srch_cdt_date srchSdt form_input" id="projSdt" name="projSdt" title="계약기간 (시작)" value="${Encode.forHtmlAttribute(defaultInfo.projSdt)}" readonly="readonly" isRequired="Y" />
												~
                                            <input type="text" class="srch_cdt_date srchEdt form_input" id="projEdt" name="projEdt" title="계약기간 (종료)" value="${Encode.forHtmlAttribute(defaultInfo.projEdt)}" readonly="readonly" isRequired="Y" />
										</dd>
									</dl>
                                    <dl class="form_row">
                                        <dt class="form_label">진행상태 <span class="required_mark">*</span></dt>
                                        <dd class="form_value form_pair form_select">
                                        	<div class="select_wrap">
												<div id="statList" class="sList select_box choice_value">
													${Encode.forHtml(empty defaultInfo.statusNm ? '' : defaultInfo.statusNm)}
												</div>
												<input type="hidden" id="statusCd" name="statusCd" value="${Encode.forHtmlAttribute(defaultInfo.statusCd)}">
												<input type="hidden" id="statusNm" name="statusNm" value="${Encode.forHtmlAttribute(defaultInfo.statusNm)}">
											
												<ul class="sUl select_ul scroll_wrap choice_options">
													<c:forEach var="list" items="${statList}">
														<c:if test="${list.codeCd != null and list.codeCd != ''}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																${Encode.forHtml(list.codeNm)}
															</li>
														</c:if>
													</c:forEach>
												</ul>
											</div>
                                        </dd>
                                        <dt class="form_label">발주처</dt>
                                        <dd class="form_value form_pair">
                                            <input type="text" class="form_input" id="clientNm" name="clientNm" title="발주처" maxlength="100" value="${Encode.forHtmlAttribute(defaultInfo.clientNm)}">
                                        </dd>
                                    </dl>
                                    <dl class="form_row">
                                        <dt class="form_label"><label for="post_text">개요/설명 <span class="required_mark">*</span></label></dt>
                                        <dd class="post_text form_value form_content">
                                            <textarea class="form_textarea" id="projCont" title="개요/설명" name="projCont" isRequired="Y">${Encode.forHtml(XssUtils.sanitize(defaultInfo.projCont))}</textarea>
										</dd>
									</dl>
								</div><!-- End post_write -->
                                <div class="btn_right btn_wrap">
                                    <button type="button" class="btn_navy_thin btn_action action_compact" onclick="modProc(this.form);">수정완료</button>
                                    <button type="button" class="btn_outline btn_action action_compact" onclick="detCall();">취소</button>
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
