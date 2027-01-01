<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="banrCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>배너 목록 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="w5per">
		<col class="auto">
		<col class="w15per">
		<col class="w15per">
		<col class="w10per">
		<col class="w15per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">
				<span class="check_box">
                    <input type="checkbox" id="banrSelectAll" class="checkbox_input check_box everyChk" aria-label="전체 선택">
                    <label class="checkbox_label" for="banrSelectAll"><span class="checkbox_mark"></span></label>
				</span>
			</th>
            <th class="table_header" scope="col">번호</th>
            <th class="table_header" scope="col">배너명</th>
            <th class="table_header" scope="col">게시 시작일</th>
            <th class="table_header" scope="col">게시 종료일</th>
            <th class="table_header" scope="col">사용여부</th>
            <th class="table_header" scope="col">등록자</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="list" items="${defaultList}" varStatus="status">
			<tr>
                <td class="table_cell">
					<span class="check_box">
                        <input type="checkbox" name="checkBox" class="checkbox_input check_box deleteIdx" id="deleteIdx${status.index}" value="${Encode.forHtmlAttribute(list.banrId)}" aria-label="${Encode.forHtmlAttribute(list.banrNm)} 선택">
                        <label class="checkbox_label" for="deleteIdx${status.index}"><span class="checkbox_mark"></span></label>
					</span>
				</td>
                <td class="table_cell">
                    ${list.listCnt - list.num + 1}
                </td>
                <td class="_title table_cell">
					<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.banrId)}');">
						${Encode.forHtml(list.banrNm)}
					</a>
				</td>
                <td class="table_cell"><span class="date">${Encode.forHtml(list.banrSdt)}</span></td>
                <td class="table_cell"><span class="date">${Encode.forHtml(list.banrEdt)}</span></td>
                <td class="table_cell">
                    ${list.useYn eq 'Y' ? '사용' : (list.useYn eq 'N' ? '미사용' : '')}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.empNm)}
                </td>
			</tr>
		</c:forEach>

		<!-- 배너가 없는 경우 -->
		<c:if test="${empty defaultList}">
			<tr>
                <td class="table_cell" align="center" colspan="7">조회된 배너가 없습니다.</td>
			</tr>
		</c:if>
	</tbody>
</table>

<c:if test="${banrCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
