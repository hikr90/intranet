<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="application/json" id="calendarData">
	${defaultList}
</script>

<script>
	var calendarView;

	var defaultList = JSON.parse($("#calendarData").text());
	document.addEventListener('DOMContentLoaded', function() {
		//
		var calendar = $("#calendar").get(0);
		calendarView = initCalendar(calendar, defaultList, {
			// 날짜 선택 시
			dateClick: function(info) {
				regCall(info.dateStr);
			},
			// 일정 선택 시
			eventClick: function(info) {
				if (info.event.extendedProps.calType === "CAL_0020") {
					detCall(info.event.id);
					return;
				}
				//
				var obj = new Object();
				obj["menuUrl"] = "intrPopupInqy1081.do";
				obj["areaType"] = "leav";
				obj["aprvId"] = info.event.id;
				obj["width"] = "700";
				obj["height"] = "460";
				//
				ajaxPopup(obj);
			}
		});
	});

	// 개인 일정 등록 팝업 조회
	function regCall(date) {
		var obj = new Object();
		//		
		obj["menuUrl"] = "intrPopupInqy2031.do";
		obj["areaType"] = "tcal";
		obj["calDate"] = date || "";
		obj["width"] = "700";
		obj["height"] = "480";
		//
		ajaxPopup(obj);
	}

	// 개인 일정 상세 팝업 조회
	function detCall(tcalId) {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrPopupInqy2032.do";
		obj["areaType"] = "tcal";
		obj["tcalId"] = tcalId;
		obj["width"] = "700";
		obj["height"] = "480";
		//
		ajaxPopup(obj);
	}

	// 개인 일정 수정 팝업 조회
	function modCall() {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrPopupInqy2033.do";
		obj["areaType"] = "tcal";
		obj["tcalId"] = $("#tcalId").val();
		obj["width"] = "700";
		obj["height"] = "480";
		//
		ajaxPopup(obj);
	}

	// 개인 일정 등록 처리
	function regProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			//
			$.ajax({
				url: "intrCalProc1010.do",
				type: "POST",
				dataType: "text",
				data: {
					tcalTitle: $("#tcalTitle").val(),
					tcalSdt: $("#tcalSdt").val(),
					tcalEdt: $("#tcalEdt").val(),
					tcalCont: $("#tcalCont").val(),
					scopeCd: $("#tcalCon input[name='scopeCd']:checked").val()
				},
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("tcal");
						listCall($("#form"));
						
					} else {
						alert("<spring:message code='PROC.FAIL'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 개인 일정 등록 처리 : ", error.message);
		}
	}


	// 개인 일정 수정 처리
	function modProc() {
		try {
			// 
			if (!confirm("<spring:message code='CAL.UPDATE.CONFIRM'/>")) {
				return;
			}
			
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			//
			$.ajax({
				url: "intrCalProc1020.do",
				type: "POST",
				dataType: "text",
				data: {
					tcalId: $("#tcalId").val(),
					tcalTitle: $("#tcalTitle").val(),
					tcalSdt: $("#tcalSdt").val(),
					tcalEdt: $("#tcalEdt").val(),
					tcalCont: $("#tcalCont").val(),
					scopeCd: $("#tcalCon input[name='scopeCd']:checked").val()
				},
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("tcal");
						listCall($("#form"));
						
					} else {
						alert("<spring:message code='PROC.FAIL'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 개인 일정 수정 처리 : ", error.message);
		}
	}

	// 개인 일정 삭제 처리
	function delProc() {
		try {
			//
			if (!confirm("<spring:message code='CAL.DELETE.CONFIRM'/>")) {
				return;
			}
			//
			$.ajax({
				url: "intrCalProc1030.do",
				type: "POST",
				dataType: "text",
				data: {
					tcalId: $("#tcalId").val()
				},
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("tcal");
						listCall($("#form"));
						
					} else {
						alert("<spring:message code='PROC.FAIL'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 개인 일정 삭제 처리 : ", error.message);
		}
	}


	// 검색 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCalInqy1011.do',
				data : $(f).find(".srch_wrap :input").serialize(),
				dataType : 'json',
				success : function(data) {
					calendarView.batchRendering(function() {
						calendarView.getEventSources().forEach(function(source) {
							source.remove();
						});
						calendarView.addEventSource(data);
					});
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
			
		} catch (error) {
	        console.error("[Error] 검색 조회 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" name="form" method="POST">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<!-- 일정 팝업 -->
 	<div id="leavArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1080.jsp"></c:import>	
	</div>

	<!-- 개인 일정 팝업 -->
	<div id="tcalArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_2030.jsp"></c:import>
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
								<div class="post_wrap">
                                    <h2 class="content_heading">일정 관리
										<span class="float_right">
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</span>
									</h2>
									
									<div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 일정 구분 -->
											<div class="srch_area">
												<label class="srch_label">일정 구분</label>
												<div class="select_wrap">
													<div id="calList" class="sList select_box choice_value">
														${Encode.forHtml(empty param.srchCalNm ? '전체' : param.srchCalNm)}
													</div>
													<input type="hidden" name="srchCalCd" value="${Encode.forHtmlAttribute(param.srchCalCd)}">
													<input type="hidden" name="srchCalNm" value="${Encode.forHtmlAttribute(param.srchCalNm)}">
												
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${calList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																${Encode.forHtml(list.codeNm)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											
											<!-- 공개 범위 -->
											<div class="srch_area">
												<label class="srch_label">공개 범위</label>
												<div class="select_wrap">
													<div id="scopList" class="sList select_box choice_value">
														${Encode.forHtml(empty param.srchScopNm ? '전체' : param.srchScopNm)}
													</div>
													<input type="hidden" name="srchScopCd" value="${Encode.forHtmlAttribute(param.srchScopCd)}">
													<input type="hidden" name="srchScopNm" value="${Encode.forHtmlAttribute(param.srchScopNm)}">
												
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${scopList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																${Encode.forHtml(list.codeNm)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											
											<!-- 사원명 -->
											<div class="float_right">
												<div class="srch_area">
													<label class="srch_label">사원명</label>
													<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
													
                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
												</div>											
		                                	</div>
		                                </div>
									</div>
								
									<div class="leav_wrap">
										<div class="leav_area">
											<div id="calendar">
												
											</div>
										</div><!-- End post_write -->
									</div><!-- End leav_wrap -->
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
