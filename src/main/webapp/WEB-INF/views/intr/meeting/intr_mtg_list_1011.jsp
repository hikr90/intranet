<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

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
