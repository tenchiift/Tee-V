package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.Serializable;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public class IntegerValueType extends Number implements Comparable, Serializable {
    private static final long serialVersionUID = 1;
    private final String value;

    private IntegerValueType(long j) {
        this.value = Long.toString(j);
    }

    private IntegerValueType(String str) {
        this.value = str;
    }

    public static IntegerValueType create(String str) {
        int length = str.length();
        if (length == 0) {
            return null;
        }
        int i10 = 0;
        char cCharAt = str.charAt(0);
        String str2 = "";
        if (cCharAt == '+') {
            i10 = 1;
        } else if (cCharAt != '-') {
            switch (cCharAt) {
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                    break;
                default:
                    return null;
            }
        } else {
            str2 = aw.ky;
            i10 = 1;
        }
        if (i10 == length) {
            return null;
        }
        while (i10 < length && str.charAt(i10) == '0') {
            i10++;
        }
        if (i10 == length) {
            return new IntegerValueType("0");
        }
        while (i10 < length) {
            int i11 = i10 + 1;
            char cCharAt2 = str.charAt(i10);
            if ('0' > cCharAt2 || cCharAt2 > '9') {
                return null;
            }
            str2 = str2 + cCharAt2;
            i10 = i11;
        }
        return new IntegerValueType(str2);
    }

    public static IntegerValueType create(BigInteger bigInteger) {
        return create(bigInteger.toString());
    }

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        IntegerValueType integerValueType = obj instanceof IntegerValueType ? (IntegerValueType) obj : new IntegerValueType(((Number) obj).longValue());
        boolean z10 = this.value.charAt(0) == '-';
        boolean z11 = integerValueType.value.charAt(0) == '-';
        if (z10 && !z11) {
            return -1;
        }
        if (z11 && !z10) {
            return 1;
        }
        int i10 = (z10 && z11) ? 1 : 0;
        int length = this.value.length() - i10;
        int length2 = integerValueType.value.length() - i10;
        if (length > length2) {
            return z10 ? -1 : 1;
        }
        if (length < length2) {
            return z10 ? 1 : -1;
        }
        int i11 = length;
        int i12 = i10;
        while (i11 > 0) {
            int i13 = i10 + 1;
            char cCharAt = this.value.charAt(i10);
            int i14 = i12 + 1;
            char cCharAt2 = integerValueType.value.charAt(i12);
            if (cCharAt > cCharAt2) {
                return z10 ? -1 : 1;
            }
            if (cCharAt < cCharAt2) {
                return z10 ? 1 : -1;
            }
            i11--;
            i10 = i13;
            i12 = i14;
        }
        return 0;
    }

    @Override // java.lang.Number
    public double doubleValue() {
        return toBigInteger().doubleValue();
    }

    public boolean equals(Object obj) {
        if (obj instanceof IntegerValueType) {
            return this.value.equals(((IntegerValueType) obj).value);
        }
        return false;
    }

    @Override // java.lang.Number
    public float floatValue() {
        return (float) doubleValue();
    }

    public int hashCode() {
        return this.value.hashCode();
    }

    @Override // java.lang.Number
    public int intValue() {
        return toBigInteger().intValue();
    }

    public boolean isNegative() {
        return this.value.charAt(0) == '-';
    }

    public boolean isNonNegative() {
        return this.value.charAt(0) != '-';
    }

    public boolean isNonPositive() {
        char cCharAt = this.value.charAt(0);
        return cCharAt == '-' || cCharAt == '0';
    }

    public boolean isPositive() {
        char cCharAt = this.value.charAt(0);
        return (cCharAt == '-' || cCharAt == '0') ? false : true;
    }

    @Override // java.lang.Number
    public long longValue() {
        return toBigInteger().longValue();
    }

    public int precision() {
        int length = this.value.length();
        return this.value.charAt(0) == '-' ? length - 1 : length;
    }

    public BigInteger toBigInteger() {
        return new BigInteger(this.value);
    }

    public String toString() {
        return this.value;
    }
}
