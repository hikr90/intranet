<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 조직도 트리 -->
<div class="post_view organization_panel">
	<h4 class="role_list_heading">사용자 목록</h4>
	<div id="empTree" class="tree_area tree_navigation ml20 scroll_wrap">
		<ul class="role_employee_tree popup_employee_tree">
			<c:forEach var="list" items="${empList}" varStatus="status">
				<li class="role_employee_item" level="<c:out value='${list.lv}' />" style="--employee-level: <c:out value='${list.lv}' />">
					<c:choose>
						<c:when test="${list.isleaf eq 'Y'}">
							<a href="javascript:void(0);" class="pop_a_btn role_employee_row" empIdx="<c:out value='${list.empIdx}' />">
								<img src="resources/images/icon/icon_file.png" width="16" height="16" alt="">
								<c:out value="${list.empNm}" />
							</a>
						</c:when>
						<c:when test="${empList[status.index + 1].lv gt list.lv}">
							<button type="button" class="role_employee_department" aria-expanded="true">
								<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
								<c:out value="${list.orgNm}" />
							</button>
						</c:when>
						<c:otherwise>
							<span class="role_employee_department">
								<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
								<c:out value="${list.orgNm}" />
							</span>
						</c:otherwise>
					</c:choose>
				</li>
			</c:forEach>
		</ul>
	</div>
</div><!-- End post_view -->

<!-- 조직도 상세 -->
<div class="form_panel organization_details">
    <h4 class="role_list_heading">사용자 상세</h4>
    <div class="organization_fields">
    <dl class="form_row">
        <dt class="form_label"><label for="post-title">부서</label></dt>
        <dd class="form_value"><span id="orgNm"></span></dd>
	</dl>
	
    <dl class="form_row">
        <dt class="form_label"><label for="post-title">직급</label></dt>
        <dd class="form_value"><span id="rankNm"></span></dd>
	</dl>
	
        <dl class="form_row">
        <dt class="form_label"><label for="post-title">사원명</label></dt>
        <dd class="form_value"><span id="empNm"></span></dd>
	</dl>
	
    <dl class="form_row">
        <dt class="form_label"><label for="post-title">연락처</label></dt>
        <dd class="form_value"><span id="mobNo"></span></dd>
	</dl>
	
    <dl class="form_row">
        <dt class="form_label"><label for="post-title">메일 주소</label></dt>
        <dd class="form_value"><span id="email"></span></dd>
	</dl>
    </div>
</div><!-- End post_view -->
