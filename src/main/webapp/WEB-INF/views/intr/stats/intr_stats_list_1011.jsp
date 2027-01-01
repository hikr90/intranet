<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<div class="statistics_list_meta">
<span id="statisticsUnit" class="statistics_unit">
	<c:choose>
		<c:when test="${param.srchHireNm eq 'Y'}">(입사 · 명)</c:when>
		<c:when test="${param.srchHireNm eq 'N'}">(퇴사 · 명)</c:when>
		<c:otherwise>(입사 / 퇴사 · 명)</c:otherwise>
	</c:choose>
</span>
</div>
<div class="post_table_wrap scroll_wrap employee_statistics">
<table class="post_table data_table" aria-describedby="statisticsUnit">
    <caption>입·퇴사 현황 목록</caption>
    <colgroup>
        <col class="statistics_department">
        <c:forEach var="ym" items="${ymList}">
            <col>
        </c:forEach>
        <col class="statistics_total">
    </colgroup>
    <thead>
        <!-- 연도 + 합계 (부서) -->
        <tr>
            <th class="table_header" scope="col">부서</th>
            <c:forEach var="ym" items="${ymList}">
                <th class="table_header" scope="col">
                    ${Encode.forHtml(ym.yearNm)}
                </th>
            </c:forEach>
            <th class="table_header" scope="col">부서 합계</th>
        </tr>
    </thead>
    <tbody>
        <c:if test="${empty orgList}">
            <tr><td class="table_cell" colspan="${fn:length(ymList) + 2}">검색 결과가 없습니다.</td></tr>
        </c:if>
        <c:forEach var="org" items="${orgList}">
            <tr>
                <td class="table_cell">
                    ${Encode.forHtml(org.orgNm)}
                </td>

                <c:forEach var="ym" items="${ymList}">
                    <%-- 통계(01 ~ 12) --%>
                    <c:set var="key" value="${org.orgNm}_${ym.yearMm}" />
                    <c:set var="data" value="${statList[key]}" />

                    <td class="table_cell">
                    	<c:choose>
                            <c:when test="${param.srchHireNm eq 'Y'}">${not empty data ? data.hireTotal : 0}</c:when>
                            <c:when test="${param.srchHireNm eq 'N'}">${not empty data ? data.leavTotal : 0}</c:when>
                            <c:otherwise>${not empty data ? data.hireTotal : 0} / ${not empty data ? data.leavTotal : 0}</c:otherwise>
                    	</c:choose>
                    </td>
                </c:forEach>

                <%-- 합계(부서) --%>
                <c:set var="rowKey" value="${org.orgNm}_연간 소계" />
                <c:set var="rowData" value="${statList[rowKey]}" />

                <td class="bold table_cell">
              		<c:choose>
                        <c:when test="${param.srchHireNm eq 'Y'}">${not empty rowData ? rowData.hireTotal : 0}</c:when>
                        <c:when test="${param.srchHireNm eq 'N'}">${not empty rowData ? rowData.leavTotal : 0}</c:when>
                        <c:otherwise>${not empty rowData ? rowData.hireTotal : 0} / ${not empty rowData ? rowData.leavTotal : 0}</c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </tbody>

    <tfoot>
        <tr>
            <th class="table_total_label table_cell" scope="row">월 합계</th>
            <c:forEach var="ym" items="${ymList}">
                <%-- 합계(월) --%>
                <c:set var="colKey" value="전체 합계_${ym.yearMm}" />
                <c:set var="colData" value="${statList[colKey]}" />

                <td class="bold table_cell">
                	<c:choose>
                        <c:when test="${param.srchHireNm eq 'Y'}">${not empty colData ? colData.hireTotal : 0}</c:when>
                        <c:when test="${param.srchHireNm eq 'N'}">${not empty colData ? colData.leavTotal : 0}</c:when>
                        <c:otherwise>${not empty colData ? colData.hireTotal : 0} / ${not empty colData ? colData.leavTotal : 0}</c:otherwise>
                    </c:choose>
                </td>
            </c:forEach>

            <%-- 전체 총합 : 합계(월) + 합계(부서) --%>
            <c:set var="grandKey" value="전체 합계_연간 소계" />
            <c:set var="grandData" value="${statList[grandKey]}" />

            <td class="bold table_cell">
            	<c:choose>
                    <c:when test="${param.srchHireNm eq 'Y'}">${not empty grandData ? grandData.hireTotal : 0}</c:when>
                    <c:when test="${param.srchHireNm eq 'N'}">${not empty grandData ? grandData.leavTotal : 0}</c:when>
                    <c:otherwise>${not empty grandData ? grandData.hireTotal : 0} / ${not empty grandData ? grandData.leavTotal : 0}</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </tfoot>
</table>
</div>
