package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class CalendarFormatter extends AbstractCalendarFormatter {
    private static final CalendarFormatter theInstance = new CalendarFormatter();

    private CalendarFormatter() {
    }

    public static String format(String str, Calendar calendar) {
        return theInstance.doFormat(str, calendar);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public /* bridge */ /* synthetic */ String doFormat(String str, Object obj) throws IllegalArgumentException {
        return super.doFormat(str, obj);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatDays(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((Calendar) obj).get(5), stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatHours(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((Calendar) obj).get(11), stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatMinutes(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((Calendar) obj).get(12), stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatMonth(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((Calendar) obj).get(2) + 1, stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatSeconds(Object obj, StringBuffer stringBuffer) {
        int i10;
        Calendar calendar = (Calendar) obj;
        formatTwoDigits(calendar.get(13), stringBuffer);
        if (!calendar.isSet(14) || (i10 = calendar.get(14)) == 0) {
            return;
        }
        String string = Integer.toString(i10);
        while (string.length() < 3) {
            string = "0".concat(string);
        }
        stringBuffer.append('.');
        stringBuffer.append(string);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatYear(Object obj, StringBuffer stringBuffer) {
        int i10 = ((Calendar) obj).get(1);
        String string = i10 <= 0 ? Integer.toString(1 - i10) : Integer.toString(i10);
        while (string.length() < 4) {
            string = "0".concat(string);
        }
        if (i10 <= 0) {
            string = aw.ky.concat(string);
        }
        stringBuffer.append(string);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public Calendar toCalendar(Object obj) {
        return (Calendar) obj;
    }
}
