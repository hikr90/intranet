// AJAX 공통 처리
$.ajaxPrefilter(function(options, originalOptions, jqXHR) {
	// 변경 요청에 CSRF 토큰 전달
	var method = options.type.toUpperCase();
	if (!options.crossDomain && ["POST", "PUT", "PATCH", "DELETE"].includes(method)) {
		var token = $("meta[name='_csrf']").attr("content");
		var header = $("meta[name='_csrf_header']").attr("content");
		//
		jqXHR.setRequestHeader(header, token);
	}

	// 기존 오류 처리 저장
	var error = options.error;

	options.error = function(xhr, status, thrown) {
		// 세션 만료
		if (xhr.status == 401) {
			location.replace("intrMainInqy1010.do");
			return;
		}

		// 기존 오류 처리
		if (error) {
			error.apply(this, arguments);
		}
	};
});

// 일반 POST 폼 CSRF 토큰 설정
$(function(){
	var form = $("#form");
	var param = $("meta[name='_csrf_parameter']").attr("content");
	//
	if (form.prop("method") == "post" && !form.find("input[name='" + param + "']").length) {
		var input = $("<input>");
		input.attr("type", "hidden");
		input.attr("name", param);
		input.val($("meta[name='_csrf']").attr("content"));
		//
		form.append(input);
	}
});

// 셀렉트 박스
$(function(){
	// 전체 선택
	$("body").on("click", ".sList", function (e) {
		//
		var targetUl = $("#" + e.target.id).siblings('ul');
		//		
		if($(targetUl).css("display") === "none") {
			// 셀렉트박스 선택 값 표시
			if ($(this).is(".srch_wrap .select_box, .form_select .select_box")) {
				const selectedLabel = $(this).text().trim();
				targetUl.children(".choice_item").removeAttr("aria-current").filter(function () {
					return $(this).text().trim() === selectedLabel;
				}).first().attr("aria-current", "true");
			}
			$(targetUl).css('display','block');
		} else {
			$(targetUl).css('display','none');
		}
	});

	// 항목 선택
	$(".sUl li").on("click", function () {
	    var setNm = $(this).attr("setNm");
	    var setCd = $(this).attr("setCd");

		// 값 지정
		var sw = $(this).closest(".select_wrap");
		
		// 텍스트 박스에 표시
    	sw.find(".sList").text(setNm);           	// 표시용 div
    	sw.find('input').val(setCd); 				// 코드 값
    	sw.find('input').next().val(setNm); 	// 이름 값

		// 목록 닫기
		$(".sUl").css("display","none");
	});
	
	// 외부 선택
	$("body").on("click", function(e){
	    if($(".select_wrap").has(e.target).length == 0) $(".sUl").css('display','none');
	});
	
	// hover 이벤트
	$(".sUl li").hover(function(){
		$(this).addClass("hover").siblings().removeClass("hover");
	});
	
	// 전체 선택
	$("body").on("click", ".everyChk", function(e) {
		if ($(this).is(":checked")) {
			$("input[name=checkBox]").prop("checked", true);
			
		} else {
			$("input[name=checkBox]").prop("checked", false)
		}
	});
});


// 목록 페이지 이동 시 직전 조회 조건과 선택한 페이지를 사용
$(document).on("click", ".post_table_wrap .paging a[href]", function(event) {
	event.preventDefault();
	//
	var form = $(this).closest("form");
	form.data("pageQuery", $(this).prop("search").substring(1));
	//
	try {
		//
		listCall(form);
		
	} finally {
		form.removeData("pageQuery");
	}
});

// 검색 및 페이징 조회 조건 설정
function listParam(f) {
	var form = $(f);
	//
	if (form.data("pageQuery")) {
		return form.data("pageQuery");
	}
	//
	return form.find(":input").not("[name=page]").serialize();
}

// 메뉴 이동
function goMenu(element) {
    var menuUrl = $(element).attr("menuUrl");
    var menuCd = $(element).attr("menuCd");
    var leadMenuCd = $(element).attr("leadMenuCd");
    var menuPos = $(element).attr("menuPos");
    var empIdx = $(element).attr("empIdx");

    // 동적 폼 생성 및 전송
    var form = document.createElement("form");
    form.style.display = "none";
    form.setAttribute("method", "post");
    form.setAttribute("action", menuUrl);

    var params = {
        "menuCd": menuCd,
        "menuPos": menuPos,
        "leadMenuCd": leadMenuCd,
        "menuUrl": menuUrl,
        "empIdx": empIdx
    };

    // 메뉴 이동 시 CSRF 토큰 전달
    if (new URL(form.action).origin == window.location.origin) {
        var param = $("meta[name='_csrf_parameter']").attr("content");
        var token = $("meta[name='_csrf']").attr("content");
        params[param] = token;
    }
	//
    for (var key in params) {
        if (params.hasOwnProperty(key)) {
            var hideField = document.createElement("input");
            hideField.setAttribute("type", "hidden");
            hideField.setAttribute("name", key);
            hideField.setAttribute("value", params[key]);
            form.appendChild(hideField);
        }
    }
	//
    document.body.appendChild(form);
    form.submit();
}

// 검색 초기화
function initCall() {
    try {

        // 검색 조건 입력값 초기화
		const search = $(".srch_wrap");
        search.find("input[type='text']").val("");

        // 커스텀 셀렉트 초기화
        search.find(".select_wrap").each(function () {
            $(this).find(".select_box").text("전체");
            $(this).find("input[type='hidden']").val("");
            $(this).find(".select_ul li").removeClass("on");
        });

    } catch (error) {
        console.error("[Error] 검색 초기화 :", error.message);
    }
}

// 폼 태그 동작
function formSubmit(menuUrl){
	try {
		//
		var f = $('#form');
		f.attr("action", menuUrl);
		f.get(0).submit();
	
	} catch (error) {
        console.error("[Error] 폼 태그 동작 : ", error.message);
	}
}

// 엑셀 다운로드
function excelDownload(menuUrl){
	try {
		// 다운로드 쿠키 초기화
		document.cookie = "excelCookie=; max-age=0; path=/";

		// 로딩 표시 및 엑셀 다운로드 요청
		$("#loadingBar").show();
		formSubmit(menuUrl);

		// 다운로드 응답 쿠키 확인
		var downloadTimer = setInterval(function(){
			try {
				//
				if (document.cookie.split("; ").includes("excelCookie=true")) {
					$("#loadingBar").hide();
					document.cookie = "excelCookie=; max-age=0; path=/";
					clearInterval(downloadTimer);
				}
			} catch (error) {
				clearInterval(downloadTimer);
				$("#loadingBar").hide();
				console.error("[Error] 엑셀 다운로드 쿠키 확인 : ", error.message);
			}
		}, 500);

	} catch (error) {
		$("#loadingBar").hide();
		console.error("[Error] 엑셀 다운로드 : ", error.message);
	}
}

// 사용자
function userCall() {
	try {
		location.href = "intrMainInqy1020.do";
	
	} catch (error) {
        console.error("[Error] 사용자 : ", error.message);
	}
}

// 관리자
function adminCall() {
	try {
		location.href = "intrMainInqy1030.do";
	
	} catch (error) {
        console.error("[Error] 관리자 : ", error.message);
	}
}

// 로그아웃
function logoutProc() {
	try {
		alert("로그아웃 되었습니다.");
		$("#logoutForm").trigger("submit");
	
	} catch (error) {
        console.error("[Error] 로그아웃 : ", error.message);
	}
}

// 목록 조회 (엔터)
function enterCall(f) {
	try {
		//
		if (event.keyCode == 13) {
			listCall(f);
		}
	} catch (error) {
        console.error("[Error] 목록 조회 (엔터) : ", error.message);
	}
}

// 로그인 (엔터)
function enterLoginCall(f) {
	try {
		if(event.keyCode==13){
			loginCall(f);
		}
	} catch (error) {
        console.error("[Error] 로그인 (엔터) : ", error.message);
	}
}

// 영역 제거
function delArea(area) {
	try {
		$("#"+area).html("");
	} catch (error) {
        console.error("[Error] 영역 제거 : ", error.message);
	}
}

// 연락처 자동 입력
function mobProc(num) {
    try {
        // 숫자가 아닌 문자 제거 + 최대 11자리
        var input = $(num).val().replace(/[^0-9]/g, '').substr(0, 11);
        var output = "";

        if (input.length <= 3) {
            output = input;

        } else if (input.length <= 7) {
            // 010-1234
            output = input.substr(0, 3)
                   + "-"
                   + input.substr(3);

        } else {
            // 010-1234-5678
            output = input.substr(0, 3)
                   + "-"
                   + input.substr(3, 4)
                   + "-"
                   + input.substr(7);
        }

        $(num).val(output);

    } catch (error) {
        console.error("[Error] 연락처 자동 입력 : ", error.message);
    }
}

// 필수 입력값 유효성 검증
function requiredProc(){
    // 유효성 검사 플래그
    var chkYn = true;
    //
    try {
        // 필수 입력값 대상
        var requiredFields = $("#form input[isRequired='Y'], #form textarea[isRequired='Y']");

        requiredFields.each(function(){
            // 현재 요소를 jQuery 객체로 변환
            var tag = $(this);
            var title = tag.attr("title") || "필수 항목";
            var value = tag.val().trim();

            // 값 유효성 검증
            if (value === ""){
                alert(title + "(을)를 입력해주세요.");
                tag.focus();
                chkYn = false;
                return false;
            }
        });

    } catch(error) {
        console.error("[Error] 필수 입력값 유효성 검증 : ", error.message);
    }

    return chkYn;
}

// 주소 조회
function addrProc() {
	try {
			new kakao.Postcode({
		        oncomplete: function(data) {
        	    // 주소 선택 후 동작
            	var data = data.address;
            	$("#addr").val(data); 
        	}
    	}).open();

	} catch (error) {
		console.error("[Error] 주소 조회 : ", error.message);	
	} 
}

// 금액 입력 처리
function amtProc(amt) {
    try {
        // 숫자만 남기고, 값 포맷팅을 위한 변수 선언
        var value = $(amt).val().replace(/[^0-9]/g, ""); 				// 숫자만 남김
        var numValue = Number(value);
        var format = numValue.toLocaleString("ko-KR"); 	// 쉼표 추가
        
        // 입력 필드에 통화 형식 지정 (빈 값이면 빈 문자열)
        $(amt).val(value ? "₩" + format : "");
        
        // 한글 처리
        var amtNm = "";
        
        if (numValue >= 100000000) {
            // 억 단위
            // toFixed(1)로 소수점 한 자리까지 고정 후, .0은 제거
            amtNm = (numValue / 100000000).toFixed(1).replace(/\.0$/, '') + "억원";
        } else if (numValue >= 10000000) {
            // 천만 단위
            amtNm = (numValue / 10000000).toFixed(1).replace(/\.0$/, '') + "천만원";
        } else if (numValue >= 10000) {
            // 만 단위
            amtNm = (numValue / 10000).toFixed(1).replace(/\.0$/, '') + "만원";
        } else if (numValue > 0) {
            // 원 단위
            amtNm = numValue.toLocaleString("ko-KR") + "원";
        } else {
            // 0이거나 빈 값
            amtNm = "0원";
        }

        // 한글 금액 표시
        $("#amtNm").text(amtNm);
        
    } catch(error) {
        console.error("[Error] 금액 처리 : ", error.message);
    }
}

// 카드 번호 입력 (마스킹)
function cardProc(tag){
	try {
        // 숫자와 '*' 외의 모든 문자를 제거하고 최대 16자리까지만 사용
        var raw = $(tag).val().replace(/[^0-9*]/g, '');
        var limitedRaw = raw.substr(0, 16);
        
        // 마스킹 처리 (두 번째 그룹 4자리, 세 번째 그룹 4자리를 '*'로 대체)
        var masked = limitedRaw.replace(
            /^([0-9*]{4})([0-9*]{8})?([0-9*]{4})?$/, 
            function(match, p1, p2, p3) {
                var output = p1 || "";
                // 두 번째/세 번째 8자리가 있을 경우, 마스킹 처리 (총 8자리)
                if (p2) {
                    output += p2.replace(/[0-9]/g, '*'); // 숫자를 '*'로 변환
                }
                
                // 마지막 4자리가 있을 경우, 복원
                if (p3)  output = output.substr(0, 12) + p3;
                return output;
            }
        );
        
        // 하이픈 추가 (4자리마다 '-' 추가)
        // 입력된 문자열을 4자리씩 그룹화하고 '-'로 연결
        var formatted = masked.replace(/([0-9*]{4})(?=[0-9*])/g, '$1-');

        // 입력 필드에 최종 값 지정
        $(tag).val(formatted);
        
    } catch(error) {
        console.error("[Error] 카드 번호 입력 : ", error.message);
    }
}

// 숫자 입력
function numProc(num){
	try {
		$(num).val($(num).val().replace(/[^0-9]/g, ''));
	} catch (error) {
        console.error("[Error] 숫자 입력 : ", error.message);
	}
}

// 탭 show/hide 체크
function isTabOverlow() {
    let tabList = $(".tab_list"); 						// 탭 목록 전체 (실제 콘텐츠 너비)
    let wrapper = $(".tab_wrapper");  			// 탭 목록을 감싸는 뷰포트 (보이는 영역 너비)
    let controls = $(".tab_scroll_controls"); 	// 좌우 화살표 버튼 컨테이너
    
    // 탭 목록의 실제 스크롤 너비와 wrapper의 보이는 너비를 비교
    if (tabList[0].scrollWidth > wrapper.width()) {
        // 탭이 넘칠 경우, show
        controls.show(); 
    } else {
        // 탭이 넘치지 않을 경우, hide
        controls.hide();
    }
}
