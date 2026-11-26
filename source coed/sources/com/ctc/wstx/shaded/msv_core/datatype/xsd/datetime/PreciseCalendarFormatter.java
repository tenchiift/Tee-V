package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import androidx.appcompat.widget.y;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public class PreciseCalendarFormatter extends AbstractCalendarFormatter {
    private static final PreciseCalendarFormatter theInstance = new PreciseCalendarFormatter();

    private PreciseCalendarFormatter() {
    }

    public static String format(String str, IDateTimeValueType iDateTimeValueType) {
        return theInstance.doFormat(str, iDateTimeValueType.getBigValue());
    }

    private void formatTwoDigits(Integer num, int i10, StringBuffer stringBuffer) {
        if (num == null) {
            stringBuffer.append("00");
        } else {
            formatTwoDigits(num.intValue() + i10, stringBuffer);
        }
    }

    private void formatTwoDigits(Integer num, StringBuffer stringBuffer) {
        formatTwoDigits(num, 0, stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public /* bridge */ /* synthetic */ String doFormat(String str, Object obj) throws IllegalArgumentException {
        return super.doFormat(str, obj);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatDays(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((IDateTimeValueType) obj).getBigValue().getDay(), 1, stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatHours(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((IDateTimeValueType) obj).getBigValue().getHour(), stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatMinutes(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((IDateTimeValueType) obj).getBigValue().getMinute(), stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatMonth(Object obj, StringBuffer stringBuffer) {
        formatTwoDigits(((IDateTimeValueType) obj).getBigValue().getMonth(), 1, stringBuffer);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatSeconds(Object obj, StringBuffer stringBuffer) {
        BigDecimal second = ((IDateTimeValueType) obj).getBigValue().getSecond();
        if (second == null) {
            stringBuffer.append("00");
            return;
        }
        while (second.scale() > 0 && second.toString().endsWith("0")) {
            second = second.movePointLeft(1);
        }
        String string = second.toString();
        if (second.compareTo(new BigDecimal("10")) < 0) {
            string = y.e("0", string);
        }
        stringBuffer.append(string);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public void formatYear(Object obj, StringBuffer stringBuffer) {
        String string;
        BigInteger year = ((IDateTimeValueType) obj).getBigValue().getYear();
        if (year == null) {
            stringBuffer.append("0000");
            return;
        }
        if (year.signum() <= 0) {
            stringBuffer.append('-');
            string = year.negate().add(BigInteger.ONE).toString();
        } else {
            string = year.toString();
        }
        while (string.length() < 4) {
            string = "0".concat(string);
        }
        stringBuffer.append(string);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter
    public Calendar toCalendar(Object obj) {
        return ((BigDateTimeValueType) obj).toCalendar();
    }
}
