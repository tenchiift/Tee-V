package com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Calendar;
import java.util.GregorianCalendar;

/* JADX INFO: loaded from: classes.dex */
public class BigDateTimeValueType implements IDateTimeValueType {
    private static final long serialVersionUID = 1;
    private Integer day;
    private Integer hour;
    private Integer minute;
    private Integer month;
    private IDateTimeValueType normalizedValue;
    private BigDecimal second;
    private BigInteger year;
    private java.util.TimeZone zone;

    public BigDateTimeValueType() {
        this.normalizedValue = null;
    }

    public BigDateTimeValueType(BigDateTimeValueType bigDateTimeValueType, java.util.TimeZone timeZone) {
        this(bigDateTimeValueType.year, bigDateTimeValueType.month, bigDateTimeValueType.day, bigDateTimeValueType.hour, bigDateTimeValueType.minute, bigDateTimeValueType.second, timeZone);
    }

    public BigDateTimeValueType(BigInteger bigInteger, int i10, int i11, int i12, int i13, BigDecimal bigDecimal, java.util.TimeZone timeZone) {
        this(bigInteger, new Integer(i10), new Integer(i11), new Integer(i12), new Integer(i13), bigDecimal, timeZone);
    }

    public BigDateTimeValueType(BigInteger bigInteger, Integer num, Integer num2, Integer num3, Integer num4, BigDecimal bigDecimal, java.util.TimeZone timeZone) {
        this.normalizedValue = null;
        this.year = bigInteger;
        this.month = num;
        this.day = num2;
        this.hour = num3;
        this.minute = num4;
        this.second = bigDecimal;
        this.zone = timeZone;
    }

    public static int compare(BigDateTimeValueType bigDateTimeValueType, BigDateTimeValueType bigDateTimeValueType2) {
        BigDateTimeValueType bigDateTimeValueType3 = (BigDateTimeValueType) bigDateTimeValueType.normalize();
        BigDateTimeValueType bigDateTimeValueType4 = (BigDateTimeValueType) bigDateTimeValueType2.normalize();
        java.util.TimeZone timeZone = bigDateTimeValueType3.zone;
        if ((timeZone != null && bigDateTimeValueType4.zone != null) || (timeZone == null && bigDateTimeValueType4.zone == null)) {
            if (!Util.objEqual(bigDateTimeValueType3.year, bigDateTimeValueType4.year)) {
                return Util.objCompare(bigDateTimeValueType3.year, bigDateTimeValueType4.year);
            }
            if (!Util.objEqual(bigDateTimeValueType3.month, bigDateTimeValueType4.month)) {
                return Util.objCompare(bigDateTimeValueType3.month, bigDateTimeValueType4.month);
            }
            if (!Util.objEqual(bigDateTimeValueType3.day, bigDateTimeValueType4.day)) {
                return Util.objCompare(bigDateTimeValueType3.day, bigDateTimeValueType4.day);
            }
            if (!Util.objEqual(bigDateTimeValueType3.hour, bigDateTimeValueType4.hour)) {
                return Util.objCompare(bigDateTimeValueType3.hour, bigDateTimeValueType4.hour);
            }
            if (!Util.objEqual(bigDateTimeValueType3.minute, bigDateTimeValueType4.minute)) {
                return Util.objCompare(bigDateTimeValueType3.minute, bigDateTimeValueType4.minute);
            }
            if (Util.objEqual(bigDateTimeValueType3.second, bigDateTimeValueType4.second)) {
                return 0;
            }
            return Util.objCompare(bigDateTimeValueType3.second, bigDateTimeValueType4.second);
        }
        if (timeZone == null) {
            int iCompare = compare((BigDateTimeValueType) new BigDateTimeValueType(bigDateTimeValueType3, Util.timeZoneNeg14).normalize(), bigDateTimeValueType4);
            if (iCompare == 0 || iCompare == -1) {
                return -1;
            }
            int iCompare2 = compare((BigDateTimeValueType) new BigDateTimeValueType(bigDateTimeValueType3, Util.timeZonePos14).normalize(), bigDateTimeValueType4);
            if (iCompare2 == 0 || iCompare2 == 1) {
                return 1;
            }
            return Comparator.UNDECIDABLE;
        }
        int iCompare3 = compare(bigDateTimeValueType3, new BigDateTimeValueType(bigDateTimeValueType4, Util.timeZonePos14));
        if (iCompare3 == 0 || iCompare3 == -1) {
            return -1;
        }
        int iCompare4 = compare(bigDateTimeValueType3, new BigDateTimeValueType(bigDateTimeValueType4, Util.timeZoneNeg14));
        if (iCompare4 == 0 || iCompare4 == 1) {
            return 1;
        }
        return Comparator.UNDECIDABLE;
    }

    private static BigInteger[] divideAndRemainder(BigInteger bigInteger, BigInteger bigInteger2) {
        BigInteger[] bigIntegerArrDivideAndRemainder = bigInteger.divideAndRemainder(bigInteger2);
        if (bigIntegerArrDivideAndRemainder[1].signum() < 0) {
            bigIntegerArrDivideAndRemainder[1] = bigIntegerArrDivideAndRemainder[1].add(bigInteger2);
            bigIntegerArrDivideAndRemainder[0] = bigIntegerArrDivideAndRemainder[0].subtract(BigInteger.ONE);
        }
        return bigIntegerArrDivideAndRemainder;
    }

    private static BigDecimal nullAs0(BigDecimal bigDecimal) {
        return bigDecimal != null ? bigDecimal : Util.decimal0;
    }

    private static BigInteger nullAs0(BigInteger bigInteger) {
        return bigInteger != null ? bigInteger : BigInteger.ZERO;
    }

    private BigDecimal signed(BigTimeDurationValueType bigTimeDurationValueType, BigDecimal bigDecimal) {
        return bigTimeDurationValueType.signum < 0 ? bigDecimal.negate() : bigDecimal;
    }

    private BigInteger signed(BigTimeDurationValueType bigTimeDurationValueType, BigInteger bigInteger) {
        return bigTimeDurationValueType.signum < 0 ? bigInteger.negate() : bigInteger;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.IDateTimeValueType
    public IDateTimeValueType add(ITimeDurationValueType iTimeDurationValueType) {
        if (!(iTimeDurationValueType instanceof BigTimeDurationValueType)) {
            return add(iTimeDurationValueType.getBigValue());
        }
        BigTimeDurationValueType bigTimeDurationValueType = (BigTimeDurationValueType) iTimeDurationValueType;
        BigInteger[] bigIntegerArrDivideAndRemainder = divideAndRemainder(Util.int2bi(this.month).add(signed(bigTimeDurationValueType, bigTimeDurationValueType.month)), Util.the12);
        int iIntValue = bigIntegerArrDivideAndRemainder[1].intValue();
        BigInteger bigIntegerAdd = bigIntegerArrDivideAndRemainder[0].add(nullAs0(this.year)).add(signed(bigTimeDurationValueType, bigTimeDurationValueType.year));
        BigDecimal bigDecimalAdd = nullAs0(this.second).add(signed(bigTimeDurationValueType, bigTimeDurationValueType.second));
        BigInteger bigIntegerUnscaledValue = bigDecimalAdd.unscaledValue();
        BigInteger bigInteger = Util.the60;
        BigInteger[] bigIntegerArrDivideAndRemainder2 = divideAndRemainder(bigIntegerUnscaledValue, bigInteger.multiply(Util.the10.pow(bigDecimalAdd.scale())));
        BigDecimal bigDecimal = new BigDecimal(bigIntegerArrDivideAndRemainder2[1], bigDecimalAdd.scale());
        BigInteger[] bigIntegerArrDivideAndRemainder3 = divideAndRemainder(bigIntegerArrDivideAndRemainder2[0].add(Util.int2bi(this.minute)).add(signed(bigTimeDurationValueType, bigTimeDurationValueType.minute)), bigInteger);
        int iIntValue2 = bigIntegerArrDivideAndRemainder3[1].intValue();
        BigInteger[] bigIntegerArrDivideAndRemainder4 = divideAndRemainder(bigIntegerArrDivideAndRemainder3[0].add(Util.int2bi(this.hour)).add(signed(bigTimeDurationValueType, bigTimeDurationValueType.hour)), Util.the24);
        int iIntValue3 = bigIntegerArrDivideAndRemainder4[1].intValue();
        int iMaximumDayInMonthFor = Util.maximumDayInMonthFor(bigIntegerAdd, iIntValue);
        Integer num = this.day;
        int iIntValue4 = num != null ? num.intValue() : 0;
        if (iIntValue4 < 0) {
            iIntValue4 = 0;
        } else if (iIntValue4 >= iMaximumDayInMonthFor) {
            iIntValue4 = iMaximumDayInMonthFor - 1;
        }
        BigInteger bigIntegerAdd2 = signed(bigTimeDurationValueType, bigTimeDurationValueType.day).add(bigIntegerArrDivideAndRemainder4[0]).add(Util.int2bi(iIntValue4));
        while (true) {
            int i10 = -1;
            if (bigIntegerAdd2.signum() != -1) {
                BigInteger bigIntegerInt2bi = Util.int2bi(Util.maximumDayInMonthFor(bigIntegerAdd, iIntValue));
                if (bigIntegerAdd2.compareTo(bigIntegerInt2bi) < 0) {
                    break;
                }
                bigIntegerAdd2 = bigIntegerAdd2.subtract(bigIntegerInt2bi);
                i10 = 1;
            } else {
                bigIntegerAdd2 = bigIntegerAdd2.add(Util.int2bi(Util.maximumDayInMonthFor(bigIntegerAdd, (iIntValue + 11) % 12)));
            }
            int i11 = iIntValue + i10;
            if (i11 < 0) {
                i11 += 12;
                bigIntegerAdd = bigIntegerAdd.subtract(BigInteger.ONE);
            }
            bigIntegerAdd = bigIntegerAdd.add(Util.int2bi(i11 / 12));
            iIntValue = i11 % 12;
        }
        return new BigDateTimeValueType(this.year != null ? bigIntegerAdd : null, this.month != null ? new Integer(iIntValue) : null, this.day != null ? new Integer(bigIntegerAdd2.intValue()) : null, this.hour != null ? new Integer(iIntValue3) : null, this.minute != null ? new Integer(iIntValue2) : null, this.second != null ? bigDecimal : null, this.zone);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.IDateTimeValueType
    public int compare(IDateTimeValueType iDateTimeValueType) {
        if (!(iDateTimeValueType instanceof BigDateTimeValueType)) {
            iDateTimeValueType = iDateTimeValueType.getBigValue();
        }
        return compare(this, (BigDateTimeValueType) iDateTimeValueType);
    }

    public java.util.TimeZone createJavaTimeZone() {
        java.util.TimeZone timeZone = getTimeZone();
        return timeZone == null ? TimeZone.MISSING : timeZone;
    }

    public boolean equals(BigDateTimeValueType bigDateTimeValueType, BigDateTimeValueType bigDateTimeValueType2) {
        return compare(bigDateTimeValueType, bigDateTimeValueType2) == 0;
    }

    public boolean equals(IDateTimeValueType iDateTimeValueType) {
        if (!(iDateTimeValueType instanceof BigDateTimeValueType)) {
            iDateTimeValueType = iDateTimeValueType.getBigValue();
        }
        return equals(this, (BigDateTimeValueType) iDateTimeValueType);
    }

    public boolean equals(Object obj) {
        return equals((IDateTimeValueType) obj);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.IDateTimeValueType
    public BigDateTimeValueType getBigValue() {
        return this;
    }

    public Integer getDay() {
        return this.day;
    }

    public Integer getHour() {
        return this.hour;
    }

    public Integer getMinute() {
        return this.minute;
    }

    public Integer getMonth() {
        return this.month;
    }

    public BigDecimal getSecond() {
        return this.second;
    }

    public java.util.TimeZone getTimeZone() {
        return this.zone;
    }

    public BigInteger getYear() {
        return this.year;
    }

    public int hashCode() {
        BigDateTimeValueType bigDateTimeValueType = (BigDateTimeValueType) normalize();
        return Util.objHashCode(bigDateTimeValueType.year) + Util.objHashCode(bigDateTimeValueType.month) + Util.objHashCode(bigDateTimeValueType.day) + Util.objHashCode(bigDateTimeValueType.hour) + Util.objHashCode(bigDateTimeValueType.minute) + Util.objHashCode(bigDateTimeValueType.second) + Util.objHashCode(bigDateTimeValueType.zone);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.IDateTimeValueType
    public IDateTimeValueType normalize() {
        java.util.TimeZone timeZone = this.zone;
        java.util.TimeZone timeZone2 = TimeZone.ZERO;
        if (timeZone == timeZone2 || timeZone == null) {
            return this;
        }
        IDateTimeValueType iDateTimeValueType = this.normalizedValue;
        if (iDateTimeValueType != null) {
            return iDateTimeValueType;
        }
        IDateTimeValueType iDateTimeValueTypeAdd = add(BigTimeDurationValueType.fromMinutes((-timeZone.getRawOffset()) / 60000));
        this.normalizedValue = iDateTimeValueTypeAdd;
        ((BigDateTimeValueType) iDateTimeValueTypeAdd).zone = timeZone2;
        return iDateTimeValueTypeAdd;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.IDateTimeValueType
    public Calendar toCalendar() {
        GregorianCalendar gregorianCalendar = new GregorianCalendar(0, 0, 0);
        gregorianCalendar.setTimeZone(createJavaTimeZone());
        gregorianCalendar.clear(1);
        gregorianCalendar.clear(2);
        gregorianCalendar.clear(5);
        if (getYear() != null) {
            gregorianCalendar.set(1, getYear().intValue());
        }
        if (getMonth() != null) {
            gregorianCalendar.set(2, getMonth().intValue());
        }
        if (getDay() != null) {
            gregorianCalendar.set(5, getDay().intValue() + 1);
        }
        if (getHour() != null) {
            gregorianCalendar.set(11, getHour().intValue());
        }
        if (getMinute() != null) {
            gregorianCalendar.set(12, getMinute().intValue());
        }
        if (getSecond() != null) {
            gregorianCalendar.set(13, getSecond().intValue());
            gregorianCalendar.set(14, getSecond().movePointRight(3).intValue() % 1000);
        }
        return gregorianCalendar;
    }

    public String toString() {
        return PreciseCalendarFormatter.format("%Y-%M-%DT%h:%m:%s%z", this);
    }
}
