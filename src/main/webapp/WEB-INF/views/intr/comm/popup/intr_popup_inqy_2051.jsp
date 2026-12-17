<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- API 조회 -->
<script>
	$(document).ready(function(){
		let jStr = '${Encode.forJavaScript(jObj)}';
 		let jParse = JSON.parse(jStr);
		let jPretty = JSON.stringify(jParse, null, 2);
		
		$("#jObj").text(jPretty);
	});
</script>

<section class="popup_response">
	<div class="popup_response_header">
		<h4><label for="jObj">JSON 응답</label></h4>
		<input type="button" class="btn_blue_thin btn_action action_compact" value="복사" onclick="copyUrl('#jObj');">
	</div>
	<textarea id="jObj" class="popup_json" readonly="readonly"></textarea>
</section>
