package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import java.math.BigDecimal;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public class DateTimeFactory {
    public static IDateTimeValueType createFromDate(Number number, Integer num, Integer num2, java.util.TimeZone timeZone) {
        return createFromDateTime(number, num, num2, null, null, null, timeZone);
    }

    public static IDateTimeValueType createFromDateTime(Number number, Integer num, Integer num2, Integer num3, Integer num4, Number number2, java.util.TimeZone timeZone) {
        BigDecimal bigDecimalMovePointLeft;
        if (number instanceof Integer) {
            number = new BigInteger(number.toString());
        }
        if (number2 == null) {
            bigDecimalMovePointLeft = null;
        } else if (number2 instanceof Integer) {
            bigDecimalMovePointLeft = new BigDecimal(number2.toString()).movePointLeft(3);
        } else {
            if (!(number2 instanceof BigDecimal)) {
                throw new UnsupportedOperationException();
            }
            bigDecimalMovePointLeft = ((BigDecimal) number2).movePointLeft(3);
        }
        return new BigDateTimeValueType((BigInteger) number, num, num2, num3, num4, bigDecimalMovePointLeft, timeZone);
    }

    public static IDateTimeValueType createFromTime(Integer num, Integer num2, Number number, java.util.TimeZone timeZone) {
        return createFromDateTime(null, null, null, num, num2, number, timeZone);
    }
}
