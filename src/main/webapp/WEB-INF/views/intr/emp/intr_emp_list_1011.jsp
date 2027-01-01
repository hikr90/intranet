<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="empCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>사원 목록페이지 입니다.</caption>
	<colgroup>
		<col class="w5per">
		<col class="auto">
		<col class="w20per">
		<col class="w10per">
		<col class="w8per">
		<col class="w12per">
		<col class="w14per">
		<col class="w14per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">번호</th>
            <th class="table_header" scope="col">사원명</th>
            <th class="table_header" scope="col">부서</th>
            <th class="table_header" scope="col">직급</th>
            <th class="table_header" scope="col">재직여부</th>
            <th class="table_header" scope="col">입사일</th>
            <th class="table_header" scope="col">연락처</th>
            <th class="table_header" scope="col">이메일</th>
		</tr>
	</thead>
	<tbody>
	<c:forEach var="list" items="${defaultList}" varStatus="status">
			<tr>
                <td class="table_cell">
                    ${empCount - ((empty param.page or param.page lt 1 ? 1 : param.page) - 1) * Const.BLOCKLIST - status.index}
                </td>
                <td class="table_cell">
					<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.empIdx)}');">
						${Encode.forHtml(list.empNm)}
					</a>
				</td>
                <td class="table_cell">
                    ${Encode.forHtml(list.orgNm)}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.rankNm)}
                </td>
                <td class="table_cell">
                    ${list.leavYn eq 'Y' ? '재직' : (list.leavYn eq 'N' ? '퇴사' : '')}
                </td>
                <td class="table_cell">
					<span class="date">
						<fmt:parseDate value="${list.hireDt}" var="parseDt" pattern="yyyyMMdd"/>
						<fmt:formatDate value="${parseDt}" var="fomatDt" pattern="yyyy-MM-dd"/>
						${Encode.forHtml(fomatDt)}
					</span>
				</td>
                <td class="table_cell">
                    ${Encode.forHtml(list.mobNo)}
                </td>
                <td class="table_cell" style="overflow-wrap: anywhere;">
                    ${Encode.forHtml(list.email)}
                </td>
            </tr>
        </c:forEach>

        <!-- 글이 없는 경우 -->
        <c:if test="${empty defaultList}">
            <tr>
                <td class="table_cell" align="center" colspan="8">
              	      등록된 사원이 없습니다.
                </td>
            </tr>
        </c:if>
	</tbody>
</table>

<c:if test="${empCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
