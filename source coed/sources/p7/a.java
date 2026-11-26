package p7;

import androidx.annotation.RecentlyNullable;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @RecentlyNullable
    public static Integer a(String str) {
        if (str == null) {
            return null;
        }
        switch (str.hashCode()) {
            case -1118317585:
                if (str.equals("REPEAT_ALL_AND_SHUFFLE")) {
                    return 3;
                }
                return null;
            case -962896020:
                if (str.equals("REPEAT_SINGLE")) {
                    return 2;
                }
                return null;
            case 1645938909:
                if (str.equals("REPEAT_ALL")) {
                    return 1;
                }
                return null;
            case 1645952171:
                if (str.equals("REPEAT_OFF")) {
                    return 0;
                }
                return null;
            default:
                return null;
        }
    }

    @RecentlyNullable
    public static String b(Integer num) {
        if (num == null) {
            return null;
        }
        int iIntValue = num.intValue();
        if (iIntValue == 0) {
            return "REPEAT_OFF";
        }
        if (iIntValue == 1) {
            return "REPEAT_ALL";
        }
        if (iIntValue == 2) {
            return "REPEAT_SINGLE";
        }
        if (iIntValue != 3) {
            return null;
        }
        return "REPEAT_ALL_AND_SHUFFLE";
    }
}
