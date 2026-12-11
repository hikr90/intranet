// FullCalendar 한국어 문구 커스텀
FullCalendar.globalLocales.forEach(function(locale) {
	if (locale.code === 'ko') {
		//
		locale.buttonText.month = '월간';
		locale.buttonText.list = '목록';
		locale.timeHint = '시간';
		locale.eventHint = '일정';
		locale.closeHint = '닫기';
		locale.moreLinkText = function(count) {
			return '+' + count + '건';
		};
	}
});

// 달력 초기화
function initCalendar(calendar, events, options) {
	var calendarOptions = Object.assign({
		locale: 'ko',
		dayMaxEvents: 3,
		moreLinkClick: 'listDay',
		displayEventTime: false,
		navLinks: false,
		selectable: false,
		height: 'auto',
		views: {
			dayGridMonth: {
				eventDisplay: 'block'
			},
			listDay: {
				listDayFormat: { year: 'numeric', month: 'long', day: 'numeric' }
			}
		},
		headerToolbar: {
			start: 'prev,next today',
			center: 'title',
			end: 'dayGridMonth,listMonth'
		},
		events: events,
		eventColor: '#214b97'
	}, options);
	//
	var calendarView = new FullCalendar.Calendar(calendar, calendarOptions);
	calendarView.render();
	//
	return calendarView;
}
