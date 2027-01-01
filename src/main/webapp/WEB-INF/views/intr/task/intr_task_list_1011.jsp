<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="com.intr.utils.Const" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
<c:set var="taskCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>일일 업무보고 목록</caption>
	<colgroup>
		<col class="w5per">
		<col class="w12per">
		<col class="w15per">
		<col class="w10per">
		<col class="w10per">
		<col class="auto">
		<col class="w15per">
	</colgroup>
	<thead>
		<tr>
			<th class="table_header" scope="col">번호</th>
			<th class="table_header" scope="col">업무일자</th>
			<th class="table_header" scope="col">부서</th>
			<th class="table_header" scope="col">직급</th>
			<th class="table_header" scope="col">작성자</th>
			<th class="table_header" scope="col">프로젝트명</th>
			<th class="table_header" scope="col">총 업무시간</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="list" items="${defaultList}">
			<tr>
				<td class="table_cell">
					${list.listCnt - list.num + 1}
				</td>
				<td class="table_cell">
					<a class="show_view a_title c_214b97" href="javascript:void(0);" onclick="detCall('${Encode.forJavaScript(list.tdyId)}');">
						${Encode.forHtml(list.tdyDt)}
					</a>
				</td>
				<td class="table_cell">
					${Encode.forHtml(list.orgNm)}
				</td>
				<td class="table_cell">
					${Encode.forHtml(list.rankNm)}
				</td>
				<td class="table_cell">
					${Encode.forHtml(list.empNm)}
				</td>
				<td class="table_cell _title">
					${Encode.forHtml(list.projTitle)}<c:if test="${list.projCnt gt 1}"> 외 ${list.projCnt - 1}건</c:if>
				</td>
				<td class="table_cell">
					<fmt:formatNumber value="${(list.totalMm - list.totalMm mod 60) div 60}" pattern="0"/>시간 <fmt:formatNumber value="${list.totalMm mod 60}" pattern="00"/>분
				</td>
			</tr>
		</c:forEach>
		<c:if test="${empty defaultList}">
			<tr>
				<td class="table_cell" colspan="7">등록된 일일 업무보고가 없습니다.</td>
			</tr>
		</c:if>
	</tbody>
</table>

<c:if test="${taskCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li>
				${pageMenu}
			</li>
		</ul>
	</div>
</c:if>
