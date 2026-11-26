package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import com.huawei.openalliance.ad.ppskit.am;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.SimpleTimeZone;

/* JADX INFO: loaded from: classes.dex */
class Util {
    protected static final BigInteger the4 = new BigInteger("4");
    protected static final BigInteger the10 = new BigInteger("10");
    protected static final BigInteger the12 = new BigInteger(am.f13896k);
    protected static final BigInteger the24 = new BigInteger(am.f13907w);
    protected static final BigInteger the60 = new BigInteger(am.Y);
    protected static final BigInteger the100 = new BigInteger(am.aK);
    protected static final BigInteger the400 = new BigInteger("400");
    protected static final BigInteger the210379680 = new BigInteger("210379680");
    protected static final BigDecimal decimal0 = new BigDecimal(BigInteger.ZERO, 0);
    protected static final Integer int0 = new Integer(0);
    protected static java.util.TimeZone timeZonePos14 = new SimpleTimeZone(50400000, "");
    protected static java.util.TimeZone timeZoneNeg14 = new SimpleTimeZone(-50400000, "");
    private static final int[] dayInMonth = {31, -1, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

    public static BigInteger int2bi(int i10) {
        return new BigInteger(Integer.toString(i10));
    }

    public static BigInteger int2bi(Integer num) {
        return num == null ? BigInteger.ZERO : new BigInteger(num.toString());
    }

    public static int maximumDayInMonthFor(int i10, int i11) {
        if (i11 != 1) {
            return dayInMonth[i11];
        }
        if (i10 % 400 == 0) {
            return 29;
        }
        return (i10 % 4 != 0 || i10 % 100 == 0) ? 28 : 29;
    }

    public static int maximumDayInMonthFor(BigInteger bigInteger, int i10) {
        if (i10 != 1) {
            return dayInMonth[i10];
        }
        if (bigInteger.mod(the400).intValue() == 0) {
            return 29;
        }
        return (bigInteger.mod(the4).intValue() != 0 || bigInteger.mod(the100).intValue() == 0) ? 28 : 29;
    }

    public static int objCompare(Comparable comparable, Comparable comparable2) {
        if (comparable == null && comparable2 == null) {
            return 0;
        }
        if (comparable == null || comparable2 == null) {
            return Comparator.UNDECIDABLE;
        }
        int iCompareTo = comparable.compareTo(comparable2);
        if (iCompareTo < 0) {
            return -1;
        }
        return iCompareTo > 0 ? 1 : 0;
    }

    public static boolean objEqual(Object obj, Object obj2) {
        if (obj == null && obj2 == null) {
            return true;
        }
        return (obj == null || obj2 == null || !obj.equals(obj2)) ? false : true;
    }

    public static int objHashCode(Object obj) {
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }
}
