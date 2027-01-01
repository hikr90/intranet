<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<script>
	$(document).ready(function() {
		// 버튼 제어
		$("#mtgArea .popup_heading").text("회의 등록");
		$("#mtgArea .closeBtn").text("취소");
		$("#mtgArea .detBtn, #mtgArea .modBtn").addClass("hide");
		$("#mtgArea .regBtn").removeClass("hide");

		// 달력 및 회의시간 초기화
		initDatepicker("#mtgCon .form_panel");
		$("#mtgDt").on("apply.daterangepicker", function() {
			resetTime();
			timeCall();
		});
		//
		$("#mtgCon .choice_item").first().trigger("click");
	});
</script>

<!-- 회의 등록 -->
<input type="hidden" name="mtgId" id="mtgId" value="">
<div class="post_view mg0 form_panel">
	<dl class="form_row">
		<dt class="form_label"><label for="mtgTitle">회의명 <span class="required_mark">*</span></label></dt>
		<dd class="form_value">
			<input type="text" class="form_input" name="mtgTitle" id="mtgTitle" title="회의명" isRequired="Y" value="">
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label"><label for="mtgDt">회의일자 <span class="required_mark">*</span></label></dt>
		<dd class="form_value">
			<input type="text" class="srch_cdt_date form_input" name="mtgDt" id="mtgDt" title="회의일자" readonly="readonly" isRequired="Y" value="${Encode.forHtmlAttribute(param.mtgDt)}">
		</dd>
		<dt class="form_label"><label for="locList">회의장소 <span class="required_mark">*</span></label></dt>
		<dd class="form_value form_select">
			<div class="select_wrap">
				<div id="locList" class="sList select_box choice_value"></div>
				<input type="hidden" id="mtgLoc" name="mtgLoc" value="">
				<ul class="sUl select_ul scroll_wrap choice_options">
					<c:forEach var="list" items="${locList}">
						<c:if test="${not empty list.codeCd}">
							<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
								${Encode.forHtml(list.codeNm)}
							</li>
						</c:if>
					</c:forEach>
				</ul>
			</div>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">회의시간 <span class="required_mark">*</span></dt>
		<dd class="form_value">
			<input type="hidden" name="mtgStm" id="mtgStm" value="">
			<input type="hidden" name="mtgEtm" id="mtgEtm" value="">
			<div class="meeting_times">
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>09:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>09:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>10:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>10:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>11:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>11:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>12:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>12:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>13:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>13:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>14:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>14:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>15:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>15:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>16:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>16:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>17:00</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>17:30</button>
				<button type="button" class="mtg_btn" aria-pressed="false" disabled>18:00</button>
			</div>
			<span id="mtgWarning" role="alert" hidden>예약 가능한 연속 시간만 선택하세요.</span>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label"><label for="mtgCont">회의 개요 <span class="required_mark">*</span></label></dt>
		<dd class="form_value form_content">
			<textarea class="form_textarea" name="mtgCont" id="mtgCont" title="회의 개요" isRequired="Y"></textarea>
		</dd>
	</dl>
</div>
