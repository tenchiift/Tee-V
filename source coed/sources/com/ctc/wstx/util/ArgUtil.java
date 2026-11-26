package com.ctc.wstx.util;

import a0.a;
import a0.g;

/* JADX INFO: loaded from: classes.dex */
public final class ArgUtil {
    private ArgUtil() {
    }

    public static boolean convertToBoolean(String str, Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj instanceof Boolean) {
            return ((Boolean) obj).booleanValue();
        }
        if (obj instanceof String) {
            String str2 = (String) obj;
            if (str2.equalsIgnoreCase("false")) {
                return false;
            }
            if (str2.equalsIgnoreCase("true")) {
                return true;
            }
            throw new IllegalArgumentException(a.b("Invalid String value for property '", str, "': expected Boolean value."));
        }
        throw new IllegalArgumentException("Invalid value type (" + obj.getClass() + ") for property '" + str + "': expected Boolean value.");
    }

    public static int convertToInt(String str, Object obj, int i10) {
        int iIntValue;
        if (obj == null) {
            iIntValue = 0;
        } else if (obj instanceof Number) {
            iIntValue = ((Number) obj).intValue();
        } else {
            if (!(obj instanceof String)) {
                throw new IllegalArgumentException("Invalid value type (" + obj.getClass() + ") for property '" + str + "': expected Integer value.");
            }
            try {
                iIntValue = Integer.parseInt((String) obj);
            } catch (NumberFormatException unused) {
                throw new IllegalArgumentException(a.b("Invalid String value for property '", str, "': expected a number (Integer)."));
            }
        }
        if (iIntValue >= i10) {
            return iIntValue;
        }
        StringBuilder sb2 = new StringBuilder("Invalid numeric value (");
        sb2.append(iIntValue);
        sb2.append(") for property '");
        sb2.append(str);
        sb2.append("': minimum is ");
        throw new IllegalArgumentException(g.c(sb2, i10, "."));
    }

    public static long convertToLong(String str, Object obj, long j) {
        long jLongValue;
        if (obj == null) {
            jLongValue = 0;
        } else if (obj instanceof Number) {
            jLongValue = ((Number) obj).longValue();
        } else {
            if (!(obj instanceof String)) {
                throw new IllegalArgumentException("Invalid value type (" + obj.getClass() + ") for property '" + str + "': expected Long value.");
            }
            try {
                jLongValue = Long.parseLong((String) obj);
            } catch (NumberFormatException unused) {
                throw new IllegalArgumentException(a.b("Invalid String value for property '", str, "': expected a number (Long)."));
            }
        }
        if (jLongValue >= j) {
            return jLongValue;
        }
        throw new IllegalArgumentException("Invalid numeric value (" + jLongValue + ") for property '" + str + "': minimum is " + j + ".");
    }
}
