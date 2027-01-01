<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 회의 관리 초기화
	$(document).ready(function() {
		// 오늘 일자 조회
		if (!$("#srchDt").val()) {
			$("#srchDt").val(getDateStamp(new Date()));
		}

		// 조회 일자 표시
		var srchDt = $("#srchDt").val();
		var date = new Date(srchDt + "T00:00");
		var picker = $("#mtgDate").data("daterangepicker");
		//
		picker.setStartDate(srchDt);
		picker.setEndDate(srchDt);
		$("#mtgDate").text(date.getFullYear() + "년 " + (date.getMonth() + 1) + "월 " + date.getDate() + "일 (" + "일월화수목금토"[date.getDay()] + ")");

		// 회의일자 선택
		$("#mtgDate").on("apply.daterangepicker", function() {
			$("#srchDt").val($(this).val());
			listCall();
		});

		// 회의장소 변경
		$("#mtgCon").on("click", ".choice_item", function() {
			$("#locList").text($(this).attr("setNm"));
			$("#mtgLoc").val($(this).attr("setCd"));
			$("#mtgCon .select_ul").hide();
			//
			resetTime();
			timeCall();
		});

		// 회의시간 선택
		$("#mtgCon").on("click", ".mtg_btn", function() {
			selectTime(this);
		});
	});

	// 검색 조회
	function listCall() {
		try {
			//
			formSubmit("intrMtgInqy1010.do");

		} catch (error) {
			console.error("[Error] 검색 조회 : ", error.message);
		}
	}

	// 회의 등록 팝업 조회
	function regCall() {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrPopupInqy1091.do";
		obj["areaType"] = "mtg";
		obj["mtgDt"] = $("#srchDt").val();
		obj["width"] = "680";
		obj["height"] = "540";
		//
		ajaxPopup(obj);
	}

	// 회의 상세 팝업 조회
	function detCall(mtgId) {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrMtgInqy1020.do";
		obj["areaType"] = "mtg";
		obj["mtgId"] = mtgId;
		obj["width"] = "680";
		obj["height"] = "410";
		//
		ajaxPopup(obj);
	}

	// 회의 수정 팝업 조회
	function modCall() {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrPopupInqy1093.do";
		obj["areaType"] = "mtg";
		obj["mtgId"] = $("#mtgId").val();
		obj["width"] = "680";
		obj["height"] = "540";
		//
		ajaxPopup(obj);
	}

	// 회의일자 이동
	function moveDate(step) {
		//
		try {
			//
			var date = new Date();
			if (step) {
				date = new Date($("#srchDt").val() + "T00:00");
				date.setDate(date.getDate() + step);
			}
			//
			$("#srchDt").val(getDateStamp(date));

			// 회의 목록 조회
			listCall();

		} catch (error) {
			console.error("[Error] 회의일자 이동 : ", error.message);
		}
	}

	// 회의일자 또는 회의실 변경 시 예약 시간 조회
	function timeCall() {
		try {
			//
			var param = {
				mtgDt: $("#mtgDt").val(),
				mtgLoc: $("#mtgLoc").val(),
				mtgId: $("#mtgId").val()
			};

			// 이전 예약 시간으로 선택할 수 없도록 버튼 비활성화
			$("#mtgCon .mtg_btn").prop("disabled", true).addClass("booked");
			$("#mtgDt").data("timeParam", param);

			$.ajax({
				url: "intrMtgInqy1030.do",
				type: "POST",
				dataType: "json",
				data: param,
				success: function(defaultList) {
					// 날짜나 회의실을 연속으로 변경하면 마지막 조회 결과만 표시
					if ($("#mtgDt").data("timeParam") === param) {
						$("#mtgDt").data("booked", defaultList);
						loadTimes();
					}
				},
				error: function() {
					if ($("#mtgDt").data("timeParam") === param) {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				}
			});
		} catch (error) {
			console.error("[Error] 회의실 예약 시간 조회 : ", error.message);
		}
	}

	// 회의시간 버튼 표시
	function loadTimes() {
		try {
			//
			var mtgDt = $("#mtgDt").val();										// 선택한 회의 시간
			var mtgStm = $("#mtgStm").val();								// 선택한 시작 시간
			var mtgEtm = $("#mtgEtm").val();								// 선택한 종료 시간
			var buttons = $("#mtgCon .mtg_btn");						// 전체 시간 버튼
			var now = new Date();												// 현재 일시
			var canSelect = true;													// 선택한 전체 시간의 예약 가능 여부
			var booked = $("#mtgDt").data("booked");				// 기존 예약 목록

			// 전체 시간 버튼 비활성화
			buttons.prop("disabled", true).addClass("booked");

			// 예약 가능 여부 확인
			for (var i = 0; i < buttons.length - 1; i++) {
				var start = buttons.eq(i).text();
				var end = buttons.eq(i + 1).text();
				var available = new Date(mtgDt + "T" + start) >= now;

				// 기존 예약과 겹치는지 확인
				for (var j = 0; j < booked.length; j++) {
					if (start < booked[j].mtgEtm && end > booked[j].mtgStm) {
						available = false;
						break;
					}
				}

				// 예약 여부 처리
				if (available) {
					// 예약 가능 활성화 처리
					buttons.slice(i, i + 2).prop("disabled", false).removeClass("booked");
				} else if (mtgStm && start >= mtgStm && start < mtgEtm) {
					// 선택한 예약의 기존 예약 시간에 포함되는 경우 플래그 처리
					canSelect = false;
				}
			}

			// 시작, 종료시간 선택 여부 확인
			if (!mtgStm || !mtgEtm) {
				return;
			}

			// 예약 불가 시간 확인
			if (!canSelect || mtgEtm > buttons.last().text()) {
				// 선택한 구간에 지난 시간이나 기존 예약이 포함된 경우
				resetTime();
				$("#mtgWarning").prop("hidden", false);
				return;
			}
			
			// 선택한 시간 색상 변경
			buttons.each(function() {
				var time = $(this).text();
				if (mtgStm <= time && time <= mtgEtm) {
					$(this).addClass("active").attr("aria-pressed", "true");
				}
			});
			
		} catch (error) {
			console.error("[Error] 회의시간 버튼 표시 : ", error.message);
		}
	}

	// 회의시간 선택
	function selectTime(btn) {
		try {
			//
			var time = $(btn).text();						// 방금 선택한 시간
			var mtgStm = $("#mtgStm").val();		// 기존에 선택한 시간

			// 처음 클릭하거나 선택을 마친 뒤 다시 선택 시 시작시간부터 지정
			if (!mtgStm || $("#mtgEtm").val()) {
				resetTime();
				$("#mtgStm").val(time);
				$(btn).addClass("active").attr("aria-pressed", "true");
				return;
			}

			// 같은 시간 선택 시 선택 취소
			if (mtgStm === time) {
				resetTime();
				return;
			}

			// 시간 순서에따라서 시작, 종료시간 설정
			if (time < mtgStm) {
				$("#mtgStm").val(time);
				$("#mtgEtm").val(mtgStm);
			} else {
				$("#mtgEtm").val(time);
			}
			
			// 회의시간 버튼 표시
			loadTimes();
			
		} catch (error) {
			console.error("[Error] 회의시간 선택 : ", error.message);
		}
	}

	// 선택한 회의시간, 안내 문구 초기화
	function resetTime() {
		try {
			//
			$("#mtgStm, #mtgEtm").val("");
			$("#mtgCon .mtg_btn").removeClass("active").attr("aria-pressed", "false");
			$("#mtgWarning").prop("hidden", true);
			
		} catch (error) {
			console.error("[Error] 회의시간 초기화 : ", error.message);
		}
	}

	// 회의 등록 처리
	function regProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			if (!$("#mtgStm").val() || !$("#mtgEtm").val()) {
				alert("<spring:message code='MTG.TM.NONE'/>");
				return;
			}
			//
			if (!confirm("등록하시겠습니까?")) {
				return;
			}
			if (new Date($("#mtgDt").val() + "T" + $("#mtgStm").val()) < new Date()) {
				resetTime();
				loadTimes();
				$("#mtgWarning").prop("hidden", false);
				return;
			}
			//
			$.ajax({
				url: "intrMtgProc1010.do",
				type: "POST",
				dataType: "text",
				data: $("#mtgCon :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("mtg");
						$("#srchNm").val($("#srchNm").prop("defaultValue"));
						listCall();
					} else if (json[0].res === "EXISTS") {
						resetTime();
						timeCall();
						$("#mtgWarning").prop("hidden", false);
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 회의 등록 처리 : ", error.message);
		}
	}

	// 회의 수정 처리
	function modProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			if (!$("#mtgStm").val() || !$("#mtgEtm").val()) {
				alert("<spring:message code='MTG.TM.NONE'/>");
				return;
			}
			//
			if (!confirm("수정하시겠습니까?")) {
				return;
			}
			if (new Date($("#mtgDt").val() + "T" + $("#mtgStm").val()) < new Date()) {
				resetTime();
				loadTimes();
				$("#mtgWarning").prop("hidden", false);
				return;
			}
			//
			$.ajax({
				url: "intrMtgProc1030.do",
				type: "POST",
				dataType: "text",
				data: $("#mtgCon :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("mtg");
						$("#srchNm").val($("#srchNm").prop("defaultValue"));
						listCall();
					} else if (json[0].res === "EXISTS") {
						resetTime();
						timeCall();
						$("#mtgWarning").prop("hidden", false);
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 회의 수정 처리 : ", error.message);
		}
	}

	// 회의 삭제 처리
	function delProc() {
		try {
			//
			if (!confirm("삭제하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrMtgProc1020.do",
				type: "POST",
				dataType: "text",
				data: {mtgId: $("#mtgId").val()},
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						popClose("mtg");
						$("#srchNm").val($("#srchNm").prop("defaultValue"));
						listCall();
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 회의 삭제 처리 : ", error.message);
		}
	}

</script>
<body id="main">
<form id="form" name="form" method="POST" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<!-- 회의 관리 팝업 -->
	<div id="mtgArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1090.jsp"></c:import>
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
								<div class="post_wrap">
									<input type="hidden" id="menuUrl" name="menuUrl" value="intrMtgInqy1010.do">
									<input type="hidden" id="srchDt" name="srchDt" value="${empty param.srchDt ? '' : Encode.forHtmlAttribute(param.srchDt)}">
									<h2 class="content_heading">회의 관리
										<span class="float_right">
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</span>
									</h2>

									<div class="srch_wrap">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label" for="srchNm">사용자</label>
												<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${empty param.srchNm ? '' : Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall();">
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall();">
												<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall(); listCall();">
											</div>
										</div>
									</div>

									<div class="mtg_wrap">
										<div class="mtg_toolbar">
											<div>
												<button type="button" onclick="moveDate(-1);" aria-label="이전">〈</button>
												<button type="button" onclick="moveDate(1);" aria-label="다음">〉</button>
												<button type="button" onclick="moveDate(0);">오늘</button>
											</div>
											<h3><button type="button" id="mtgDate" class="srch_cdt_date" aria-label="회의일자 선택"></button></h3>
										</div>
										<div id="mtgDay">
											<div class="mtg_grid">
												<div class="mtg_row mtg_head">
													<strong>회의실</strong>
													<div class="mtg_track">
														<span>09:00</span>
														<span>10:00</span>
														<span>11:00</span>
														<span>12:00</span>
														<span>13:00</span>
														<span>14:00</span>
														<span>15:00</span>
														<span>16:00</span>
														<span>17:00</span>
														<span>18:00</span>
													</div>
												</div>
												<c:forEach var="room" items="${locList}">
													<c:if test="${not empty room.codeCd}">
														<div class="mtg_row">
															<strong>
																${Encode.forHtml(room.codeNm)}
															</strong>
															<div class="mtg_track">
																<c:forEach begin="1" end="18">
																	<span class="mtg_slot"></span>
																</c:forEach>

																<!-- 회의실별 예약 현황 -->
																<c:forEach var="list" items="${defaultList}">
																	<c:if test="${room.codeCd eq list.mtgLoc}">
																		<c:set var="slotCnt" value="${list.mtgEpos - list.mtgSpos}"/>
																		<c:set var="regNm" value="${list.empNm}"/>
																		<c:if test="${not empty list.orgNm}">
																			<c:set var="regNm" value="${list.empNm}${empty list.empNm ? '' : ' · '}${list.orgNm}"/>
																		</c:if>
																		<button type="button" class="mtg_booking"
																				style="left: calc(100% * ${list.mtgSpos} / 18); width: calc(100% * ${slotCnt} / 18);"
																				title="${Encode.forHtmlAttribute(list.mtgTitle)}&#10;${Encode.forHtmlAttribute(regNm)}&#10;${Encode.forHtmlAttribute(list.mtgStm)} ~ ${Encode.forHtmlAttribute(list.mtgEtm)}"
																				onclick="detCall('${Encode.forJavaScript(list.mtgId)}');">
																			<b>
																				${Encode.forHtml(slotCnt ge 3 ? regNm : list.empNm)}
																			</b>
																			<c:if test="${slotCnt gt 1}">
																				<small>
																					${Encode.forHtml(list.mtgStm)} ~ ${Encode.forHtml(list.mtgEtm)}
																				</small>
																			</c:if>
																		</button>
																	</c:if>
																</c:forEach>
															</div>
														</div>
													</c:if>
												</c:forEach>
											</div>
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
