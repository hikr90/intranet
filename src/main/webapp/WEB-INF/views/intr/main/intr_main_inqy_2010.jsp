<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<!DOCTYPE html>
<html>
<head></head>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<body id="main">
<form id="form" name="form" method="POST" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<div class="admin_dashboard">
		<div class="top_wrap">
			<div class="top_area">
				<article class="main_article">
					<div class="content">
						<div class="top_box">
							<div class="wrap dashboard_canvas">
	                            <div class="top_wrap dashboard_row department_dashboard">
									<!-- 부서 현황 -->	
	                                <div class="top_area dashboard_card dashboard_primary dashboard_featured">
										<div class="area_title">
	                                        <h3 class="dashboard_heading">
												<img src='resources/images/icon/icon_people.png' width="20" height="20"/>
												부서 현황
											</h3>
										</div>
										
										<div class="area_content admin_chart_content">
											<canvas id="myChart" width="900" height="300"></canvas>
											<script>
											var json = JSON.parse('${Encode.forJavaScript(orgList)}');
											var labels = json.map(d => d.orgNm);
											var values = json.map(d => d.orgCnt);
											//
											var ctx = $("#myChart").get(0);
												new Chart(ctx, {
												  type: 'line',
												  data: {
												  		labels: labels,
												        datasets: [{
												        	label: '사원 수',
												            data: values,
												            borderColor: '#214b97', 
												            backgroundColor: '#f3f6f8',
												            fill: true,
												        	tension: 0.3
												  		}]
												  },
												  options: {
													    maintainAspectRatio: false,
													    plugins: {
													      legend: { display: true },   // 범례
													      tooltip: { enabled: true }   // 툴팁
													    },
													    scales: {
													        y: {
													          ticks: {
													            maxTicksLimit: 5,		// 눈금 수
													            stepSize: 10   			// 눈금 간격
													          }
													        }
													      }
												  }
												});
											</script>
										</div>
									</div>
									<!-- 부서 현황 -->	
									
									<!-- 권한 부여 현황 -->	
	                                <div class="top_area dashboard_card dashboard_primary">
										<div class="area_title">
	                                        <h3 class="dashboard_heading">
								    			<img src='resources/images/icon/icon_warn.png' width="20" height="20"/>
								    			권한 부여 현황
	                                        </h3><a href="intrRoleInqy3010.do" class="dashboard_heading_action">전체보기</a>
										</div>
	
										<div class="area_content admin_role_content scroll_wrap">
											<c:if test="${empty roleList}">
												<p class="user_dashboard_empty">권한 소유자가 없습니다.</p>
											</c:if>
											<ul class="admin_role_list">
												<c:set var="roleStart" value="0"/>
												<c:forEach var="role" items="${roleList}" varStatus="status">
													<c:if test="${status.last or role.roleCd ne roleList[status.index + 1].roleCd}">
														<c:set var="roleEnd" value="${status.index}"/>
														<c:set var="ownerCount" value="${roleEnd - roleStart + 1}"/>
														<li class="admin_role_group">
															<div class="admin_role_heading">
																<strong>
																	${Encode.forHtml(role.roleNm)}
																</strong>
																<span>총 ${Encode.forHtml(ownerCount)}명</span>
															</div>
															<div class="admin_role_owners">
																<c:forEach var="owner" items="${roleList}" begin="${roleStart}" end="${ownerCount gt 3 ? roleStart + 2 : roleEnd}" varStatus="status">
																	<c:if test="${not status.first}"> · </c:if>${Encode.forHtml(owner.empNm)}
																</c:forEach>
															</div>
															<c:if test="${ownerCount gt 3}">
																<details class="admin_role_more">
																	<summary>외 ${Encode.forHtml(ownerCount - 3)}명</summary>
																	<div class="admin_role_owners">
																		<c:forEach var="owner" items="${roleList}" begin="${roleStart + 3}" end="${roleEnd}" varStatus="status">
																			<c:if test="${not status.first}"> · </c:if>${Encode.forHtml(owner.empNm)}
																		</c:forEach>
																	</div>
																</details>
															</c:if>
														</li>
														<c:set var="roleStart" value="${roleEnd + 1}"/>
													</c:if>
												</c:forEach>
											</ul>
										</div>
									</div>
									<!-- 권한 부여 현황 -->	
								</div>
							</div><!-- End wrap -->
						</div><!-- End widget_box -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	
		<div class="bottom_wrap">
			<div class="bottom_area">
				<article class="main_article">
					<div class="content">
						<div class="bottom_box">
							<div class="wrap dashboard_canvas">
	                            <div class="bottom_wrap dashboard_row">
									<!-- 입·퇴사 현황 -->
	                                <div class="bottom_area dashboard_card dashboard_secondary">
								    	<div class="area_title">
	                                        <h3 class="dashboard_heading">
												<img src='resources/images/icon/icon_temp.png' width="20" height="20"/>
												입·퇴사 현황
	                                        </h3><a href="intrStatsInqy1010.do" class="dashboard_heading_action">전체보기</a>
										</div>
										
										<div class="area_content">
											<dl class="admin_staff_metrics">
												<div><dt>신규</dt><dd><strong>${Encode.forHtml(fn:substringBefore(empList[0].newCnt, '명'))}</strong><small>명</small></dd></div>
												<div><dt>퇴사</dt><dd><strong>${Encode.forHtml(fn:substringBefore(empList[0].leavCnt, '명'))}</strong><small>명</small></dd></div>
												<div><dt>재직</dt><dd><strong>${Encode.forHtml(fn:substringBefore(empList[0].empCnt, '명'))}</strong><small>명</small></dd></div>
											</dl>
										</div>
									</div>
									<!-- 입·퇴사 현황 -->
									
									<!-- 프로젝트 관리 -->
	                                <div class="bottom_area dashboard_card dashboard_secondary">
							    		<div class="area_title">
	                                        <h3 class="dashboard_heading">
												<img src='resources/images/icon/icon_question.png' width="20" height="20"/>
												프로젝트 관리
	                                        </h3><a href="intrProjInqy1010.do?menuUrl=intrProjInqy1010.do" class="dashboard_heading_action">전체보기</a>
										</div>
										
										<div class="area_content">
	                                        <ul class="dashboard_feed">
												<c:forEach var="list" items="${projList}" begin="0" end="2">
	                                                <li class="pl20 dashboard_item">
	                                                    <a class="dashboard_link" href="intrProjInqy1030.do?projId=${Encode.forHtmlAttribute(Encode.forUriComponent(list.projId))}&menuUrl=intrProjInqy1010.do">
	                                                        ${Encode.forHtml(list.projTitle)}
	                                                    </a>
														<span class="dashboard_date">
															${Encode.forHtml(list.orgNm)} ${Encode.forHtml(list.ownerNm)}
														</span>
													</li>
												</c:forEach>
												
												<c:if test="${empty projList}">
	                                                <li class="pl20 dashboard_item">
														등록된 프로젝트가 없습니다.
													</li>												
												</c:if>
											</ul>
										</div>
									</div>
									<!-- 프로젝트 관리 -->
									
									<!-- 참고 문서 -->
	                                <div class="bottom_area dashboard_card dashboard_secondary">
							    		<div class="area_title">
	                                        <h3 class="dashboard_heading">
								    			<img src='resources/images/icon/icon_set.png' width="20" height="20"/>
								    			참고 문서
								    		</h3>
										</div>
	
										<div class="area_content">
	                                        <ul class="reference_list">
	                                            <li class="reference_item">
	                                                <a class="dashboard_link reference_download" href="javascript:void(0);" onclick="docDown('excel')">
														<img src='resources/images/manual/manual_excel.png' width="100" height="100"/>
														<span class="reference_label">기초 데이터</span>
													</a>
												</li>
	                                            <li class="reference_item">
	                                                <a class="dashboard_link reference_download" href="javascript:void(0);" onclick="docDown('word')">
														<img src='resources/images/manual/manual_word.png' width="100" height="100"/>
														<span class="reference_label">테이블 설계서</span>
													</a>
												</li>
	                                            <li class="reference_item">
	                                                <a class="dashboard_link reference_download" href="javascript:void(0);" onclick="docDown('ppt')">
														<img src='resources/images/manual/manual_ppt.png' width="100" height="100"/>
														<span class="reference_label">포트폴리오</span>
													</a>
												</li>
											</ul>
										</div>
									</div>
									<!-- 참고 문서 -->
								</div>
							</div>
						</div>
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
</body>
</html>
    