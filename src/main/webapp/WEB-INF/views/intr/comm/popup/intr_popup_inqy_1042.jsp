<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 결재선 목록 -->
<script>
	// 결재자 클릭
	function viewNote(element){
		var note = $(element).siblings(".approval_note_text").text();
		//
		$(element).closest(".approval_history_list").find(".approval_history_entry").attr("aria-pressed", "false").removeClass("list_bg");
		$(element).attr("aria-pressed", "true").addClass("list_bg");
		$("#lineCon .approval_opinion_text").text(note || "등록된 의견이 없습니다.");
	}
</script>

<div class="post_wrap approval_review">
	<!-- 결재선 목록 -->
	<section class="approval_history">
		<h3 class="role_list_heading">결재선 목록</h3>
		<ol class="scroll_wrap approval_history_list">
			<c:forEach var="list" items="${lineList}">
				<li class="approval_history_item">
					<button type="button" class="approval_history_entry" aria-pressed="false" onclick="viewNote(this);">
						<span>
							${list.num}
						</span>
						<span>
							<span class="approval_history_name">
								${Encode.forHtml(list.empNm)} ${Encode.forHtml(list.rankNm)}
							</span>
							<span class="approval_history_meta">
								${Encode.forHtml(list.orgNm)} · ${Encode.forHtml(list.aprvtypeNm)}
							</span>
						</span>
						<span class="approval_history_result">
							${Encode.forHtml(list.rslttypeNm)}
							<span class="approval_history_meta">
								${Encode.forHtml(list.rsltDt)}
							</span>
						</span>
					</button>
					<span class="approval_note_text" hidden>${Encode.forHtml(list.rsltNote)}</span>
				</li>
			</c:forEach>
			<c:if test="${empty lineList}">
				<li class="approval_history_empty">결재내역이 없습니다.</li>
			</c:if>
		</ol>
	</section>
	<section class="approval_opinion">
		<h3 class="role_list_heading">결재 의견</h3>
		<div class="approval_opinion_text"><c:if test="${not empty lineList}">결재자를 선택해주세요.</c:if></div>
	</section>
</div>
