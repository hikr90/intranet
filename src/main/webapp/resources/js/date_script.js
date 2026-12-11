$(function() {
	// 달력 초기화
	initDatepicker();
});

// 달력 초기화
function initDatepicker(parentEl) {
    var dateFields = parentEl ? $(parentEl).find('.srch_cdt_date') : $('.srch_cdt_date');
    dateFields.daterangepicker({
        locale: {
            "separator": " ~ ",
            "format": 'YYYY-MM-DD',
            "daysOfWeek": ["일", "월", "화", "수", "목", "금", "토"],
            "monthNames": ["1월", "2월", "3월", "4월", "5월", "6월", "7월", "8월", "9월", "10월", "11월", "12월"]
        },
        autoUpdateInput: false,
        singleDatePicker: true,
        showDropdowns: true,
        autoApply: true,
        parentEl: parentEl || '.post_view'
    });

    // 날짜 선택 시 input에 값 삽입
    dateFields.on('apply.daterangepicker', function(ev, picker) {
        $(this).val(picker.startDate.format('YYYY-MM-DD'));
    });

	// 달력 커스텀 처리
    dateFields.each(function () {
        styleCalendar($(this).data('daterangepicker'));
    });

    // flatpickr (시간) 초기화
    flatpickr(parentEl ? parentEl + " .time_picker" : ".time_picker", { // id보다는 class 권장 (중복 방지)
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true
    });
}

// 달력 커스텀 처리
function styleCalendar(picker) {
    picker.element.attr('placeholder', '연도-월-일');
	//
    const container = picker.container.addClass('search_calendar');
    const renderCalendar = picker.renderCalendar;
    let showMonthControls = false;
	//
    container.on('click', '.search_calendar_month', function () {
        showMonthControls = !showMonthControls;
        $(this).attr('aria-expanded', String(showMonthControls)).siblings('.search_calendar_month_controls').prop('hidden', !showMonthControls);            
    });
	//
    picker.element.on('hide.daterangepicker', function () {
        showMonthControls = false;
    });
	//
    picker.renderCalendar = function (side) {
        const focusedField = $(document.activeElement).closest(container).length  ? $(document.activeElement).attr('aria-label') : null;
        renderCalendar.call(this, side);
        if (side !== 'left') return;
		//
        const header = container.find('.drp-calendar.left th.month');
        const monthSelect = header.children('.monthselect').attr('aria-label', '월');
        const yearSelect = header.children('.yearselect').attr('aria-label', '연도');
        const month = this.leftCalendar.month;
        const heading = $('<button type="button" class="search_calendar_month"></button>').text(month.year() + '년 ' + (month.month() + 1) + '월').attr('aria-expanded', String(showMonthControls));
        const controls = $('<div class="search_calendar_month_controls"></div>').prop('hidden', !showMonthControls).append(yearSelect, monthSelect);
		//            
        header.prepend(heading, controls);
        if (showMonthControls && focusedField === '연도') yearSelect.trigger('focus');
        if (showMonthControls && focusedField === '월') monthSelect.trigger('focus');
    };
}

// 월 (0 포함) 표현
function leadingZeros(n, digits) {
	try {
		// N (날짜 단위 값의 길이) 숫자가 DIGITS (연<4>,월<2>,일<2>의 길이) 보다 작은 경우 0 포함 두자리로 변경
	    var zero = '';
	    n = n.toString();
	    //
	    if (n.length < digits) {
	        for (var i = 0; i < digits - n.length; i++)
	            zero += '0';
	    }
	
	} catch (error) {
        console.error("[Error] 월 (0 포함) 표현 : ", error.message);
	}
    //
    return zero + n;
}

// 현재 시간 표현
function getTimeStamp(d) {
	try {
		// getMinutes + 1 : Minutes의 경우 0 ~ 9로 표현
		var now = d.getHours() + ":" + leadingZeros(d.getMinutes(), 2) + ":" + leadingZeros(d.getSeconds(), 2);
	
	} catch (error) {
        console.error("[Error] 현재 시간 표현 : ", error.message);
	}
	//	
    return now;
}

// 현재 일자 표현
function getDateStamp(d) {
	try {
		// getMonth + 1 : Month의 경우 0 ~ 11로 표현
		var now =  leadingZeros(d.getFullYear(), 4) + '-' + leadingZeros(d.getMonth() + 1, 2) + '-' + leadingZeros(d.getDate(), 2);
	
	} catch (error) {
        console.error("[Error] 현재 일자 표현 : ", error.message);
	}
	//	
    return now;
}
