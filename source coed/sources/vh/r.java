package vh;

import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes4.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f35980a = {0, 0, 31, 59, 90, 120, 151, 181, 212, 243, MediaPlayer.Event.LengthChanged, 304, 334};

    public static boolean a(int i10, String str) {
        char cCharAt;
        return i10 < str.length() && '0' <= (cCharAt = str.charAt(i10)) && cCharAt < ':';
    }

    public static int b(int i10, int i11, String str) {
        int iCharAt = 0;
        while (i10 < i11) {
            iCharAt = (iCharAt * 10) + (str.charAt(i10) - '0');
            i10++;
        }
        return iCharAt;
    }

    public static final long c(String str) {
        int iB;
        int length = str.length();
        if (length >= 10) {
            int iB2 = 0;
            if (Character.isDigit(str.charAt(0))) {
                if (length == 10) {
                    try {
                        return Long.parseLong(str) * ((long) 1000);
                    } catch (NumberFormatException e10) {
                        og.b0.b(e10);
                        return 0L;
                    }
                }
                int i10 = 12;
                if (length >= 12) {
                    int iB3 = b(0, 4, str);
                    int iB4 = b(4, 6, str);
                    int iB5 = b(6, 8, str);
                    int iB6 = b(8, 10, str);
                    int iB7 = b(10, 12, str);
                    if (length >= 14 && a(12, str) && a(13, str)) {
                        iB = b(12, 14, str);
                        i10 = 14;
                    } else {
                        iB = 0;
                    }
                    if (iB3 >= 1970 && iB3 <= 2100) {
                        int i11 = 1;
                        if (1 <= iB4 && iB4 < 13 && 1 <= iB5 && iB5 < 32 && iB6 <= 23 && iB7 <= 59 && iB <= 59) {
                            int length2 = str.length();
                            while (i10 < length2 && str.charAt(i10) == ' ') {
                                i10++;
                            }
                            if (i10 < length2) {
                                char cCharAt = str.charAt(i10);
                                if (cCharAt == '+') {
                                    i10++;
                                } else if (cCharAt == '-') {
                                    i10++;
                                    i11 = -1;
                                }
                                int i12 = i10 + 2;
                                if (i12 <= length2) {
                                    int iB8 = b(i10, i12, str);
                                    if (i12 < length2 && str.charAt(i12) == ':') {
                                        i12 = i10 + 3;
                                    }
                                    int i13 = i12 + 2;
                                    if (i13 <= length2 && a(i12, str)) {
                                        iB2 = b(i12, i13, str);
                                    }
                                    iB2 = ((iB8 * 60) + iB2) * i11;
                                }
                            }
                            int i14 = iB3 - 1;
                            long j = ((((long) iB3) - 1970) * ((long) 365)) + (((long) ((i14 / 400) + ((i14 / 4) - (i14 / 100)))) - ((long) 477)) + ((long) f35980a[iB4]) + ((long) iB5);
                            long j10 = j - 1;
                            if (iB4 <= 2 || iB3 % 4 != 0 || (iB3 % 100 == 0 && iB3 % 400 != 0)) {
                                j = j10;
                            }
                            return ((((long) iB) * 1000) + ((((long) iB7) * 60000) + ((((long) iB6) * 3600000) + (j * 86400000)))) - (((long) iB2) * 60000);
                        }
                    }
                }
            }
        }
        return 0L;
    }
}
