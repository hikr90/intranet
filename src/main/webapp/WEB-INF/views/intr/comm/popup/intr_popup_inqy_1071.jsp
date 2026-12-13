<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 정산내역 등록 -->
<script>
	$(document).ready(function() {
		// 정산 내역 초기화
		setCorp();
		
		$("#corpCon .corpTbl tbody").on("click", ".entry_remove", function() {
			$(this).closest("tr").remove();
		});
	});
	
	// 목록 추가
	function setCorp(flag) {
		try {
			// 목록 추가
			if(flag == "add" || corplineList.length === 0){
				//
				var obj = new Object();
				obj["useDt"] = "";
				obj["useLoc"] = "";
			    obj["useAmt"] = "";
			    obj["useRsn"] = "";
				//
				addCorp(obj);
				
			} else {
				// 정산 내역 조회
				corplineList.forEach(function(item){
					//
					var obj = new Object();
					obj["useDt"] = item.useDt;
					obj["useLoc"] = item.useLoc;
				    obj["useAmt"] = item.useAmt;
				    obj["useRsn"] = item.useRsn;
					//
					addCorp(obj);
				});
			}
			
		} catch (error) {
	        console.error("[Error] 목록 추가 : ", error.message);
		}
	}
	
	// 목록 추가
	function addCorp(obj) {
		try {
			// 변수 지정
			var str = "";
			
			str += "<tr class='setCorpTr'>";
            str += 		"<td class='table_cell'>";
			str += 		"	<input type='text' class='srch_cdt_date srchSdt table_input' name='useDt' readonly='readonly' />";
			str += 		"</td>";
            str += 		"<td class='table_cell'>";
			str += 			"<input type='text' class='table_input' name='useLoc'>"
			str += 		"</td>";
            str += 		"<td class='table_cell'>";
			str += 			"<input type='text' class='table_input entry_number' name='useAmt' oninput='amtProc(this);'>";
			str += 		"</td>";
            str += 		"<td class='table_cell'>";
			str += 			"<input type='text' class='table_input' name='useRsn'>";
			str += 		"</td>";
            str += 		"<td class='table_cell'>";
			str += 			"<button type='button' class='btn_gray entry_remove'>삭제</button>";
			str += 		"</td>";
			str += "</tr>";
			//
			var row = $(str);
			var dateInput = row.find("[name='useDt']").val(obj.useDt);
			row.find("[name='useLoc']").val(obj.useLoc);
			row.find("[name='useAmt']").val(obj.useAmt);
			row.find("[name='useRsn']").val(obj.useRsn);
			//
			$("#corpCon .corpTbl tbody").append(row);
			
			// 달력 생성
			dateInput.daterangepicker(
					{
						//
						locale:{
							"separator": " ~ ", 										// 구분자
							"format": 'YYYY-MM-DD',						// 포맷
						    "daysOfWeek": ["일", "월", "화", "수", "목", "금", "토"],
						    "monthNames": ["1월", "2월", "3월", "4월", "5월", "6월", "7월", "8월", "9월", "10월", "11월", "12월"]
						},
						autoUpdateInput: false,										// 값 자동 표시 여부
						timePicker: false,                        							// 시간 표시 여부
					    showDropdowns: true,                     						// 년월 수동 여부
					    autoApply: true,                         							// 확인, 취소 자동 여부
					    timePicker24Hour: false,                  					// 24시 표시 여부
					    timePickerSeconds: false,                 					// 초 표시 여부
					    singleDatePicker: true	                 						// 캘린더 한가지만 사용 여부
			});
			// 달력 커스텀 처리
			styleCalendar(dateInput.data('daterangepicker'));

			// 입력 포맷
			dateInput.on('apply.daterangepicker', function(ev, picker) {
				$(this).val(picker.startDate.format('YYYY-MM-DD'));
				$(this).val(picker.endDate.format('YYYY-MM-DD'));
			});
			
			// 달력 출력
			setTimeout(function() {
			    $('.daterangepicker').css('z-index', '9999'); // 모달보다 높게
			}, 0);
			
		} catch (error) {
	        console.error("[Error] 목록 생성 : ", error.message);
		}
	}
	
	// 목록 초기화
	function initCorp(f){
			// 유효성 검증
		try {
			if($(".setCorpTr").length==0 && corplineList.length === 0){
				setCorp();
				return;
			}
			//			
			if(confirm("초기화하시겠습니까?")){
				// 정산 내역 조회
				$(".setCorpTr").remove();
				setCorp();
			}
			
		} catch (error) {
	        console.error("[Error] 목록 초기화 : ", error.message);
		}
	}
	
	// 목록 저장
	function corpProc(type){
		try {
			//
			var corpLine = [];			// 목록 항목
			var corpYn = true; 		// 유효성 플래그
			var reqCnt = 0;				// 등록 건수
			//	
			$(".setCorpTr").each(function(idx){
				// 유효성 검증
				var useLoc = $(this).find("input[name='useLoc']").val();
				var useAmt = $(this).find("input[name='useAmt']").val();
				var useRsn = $(this).find("input[name='useRsn']").val();
				var useDt = $(this).find("input[name='useDt']").val();

				//	유효성 검증
				if(useDt == '' || useDt == null || useDt == 'undefined'){
					alert((idx + 1) + "번째 항목의 사용 일자를 입력해주세요.");
					corpYn = false;
					return false;
				}
				if(useLoc == '' || useLoc == null || useLoc == 'undefined'){
					alert((idx + 1) + "번째 항목의 사용처를 입력해주세요.");
					corpYn = false;
					return false;
				}
				if(useAmt == '' || useAmt == null || useAmt == "₩0" || useAmt == 'undefined'){
					alert((idx + 1) + "번째 항목의 사용 금액을 입력해주세요.");
					corpYn = false;
					return false;
				}
				if(useRsn == '' || useRsn == null || useRsn == 'undefined'){
					alert((idx + 1) + "번째 항목의 용도를 입력해주세요.");
					corpYn = false;
					return false;
				}
				// 등록 건수
				reqCnt++;
			});
			
			// 특정 항목이 입력되지 않은 경우
			if(!corpYn) return false;
			
			// 한 건도 등록되지 않은 경우
			if(reqCnt == 0){
				alert("<spring:message code="APRV.CORP.NONE"/>");
				return;
			}
			
			// 등록		
			if(confirm("<spring:message code="APRV.CORP.CONFIRM"/>")){
				var total = 0;					// 총 금액
				var amt = 0;					// 계산 금액
				//	
				$(".setCorpTr").each(function(idx){
					// 추가
					corpLine.push({
						'useLoc' : $(this).find("input[name='useLoc']").val(), 
						'useAmt' : $(this).find("input[name='useAmt']").val(),
						'useRsn' : $(this).find("input[name='useRsn']").val(),
						'useDt' : $(this).find("input[name='useDt']").val()
					});
					
		    		// 합계 계산
		    		amt = parseInt($(this).find("input[name='useAmt']").val().replace(/[₩,\s]/g, ""), 10);
		    		total += amt;
				});				
				//	
	    		$("#total").val("₩" + total.toLocaleString());
				corplineList = corpLine;
				$("#corpArea").trigger("linesChanged", [corplineList]);
				alert("<spring:message code="APRV.CORP.SUCCESS"/>");
				popClose(type);
			}
			
		} catch (error) {
	        console.error("[Error] 목록 저장 : ", error.message);
		}
	}
</script>

<section class="entry_editor">
	<h3 class="role_list_heading">정산내역 목록</h3>
	<div class="post_table_wrap scroll_wrap">
		<table class="post_table data_table entry_table corpTbl">
			<caption>정산내역 등록 목록</caption>
			<colgroup>
				<col class="entry_date_col">
				<col class="w25per">
				<col class="w20per">
				<col>
				<col class="entry_remove_col">
			</colgroup>
			<thead>
				<tr>
	                <th class="table_header" scope="col">사용 일자</th>
	                <th class="table_header" scope="col">사용처</th>
	                <th class="table_header" scope="col">사용 금액</th>
	                <th class="table_header" scope="col">용도</th>
	                <th class="table_header" scope="col">삭제</th>
				</tr>
			</thead>
			<tbody></tbody>
		</table>
	</div>
</section>
