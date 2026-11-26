package jd;

import a1.h;
import android.database.Cursor;
import java.io.Closeable;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.Set;
import jg.n0;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.b;
import xc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements n0 {
    public static final void c(Closeable closeable, Throwable th2) {
        if (closeable != null) {
            if (th2 == null) {
                closeable.close();
                return;
            }
            try {
                closeable.close();
            } catch (Throwable th3) {
                h.b(th2, th3);
            }
        }
    }

    public static int d(Cursor cursor, String str) {
        int columnIndex = cursor.getColumnIndex(str);
        if (columnIndex >= 0) {
            return columnIndex;
        }
        return cursor.getColumnIndexOrThrow("`" + str + "`");
    }

    public static final void e(PrintWriter printWriter, Set set, Throwable th2, Set set2) {
        if (th2 != null) {
            if (set2.contains(th2)) {
                printWriter.println("\t[CIRCULAR REFERENCE:" + th2 + ']');
                return;
            }
            set2.add(th2);
            printWriter.println("Caused by: " + th2);
            f(printWriter, set, th2.getStackTrace());
            e(printWriter, set, th2.getCause(), set2);
        }
    }

    public static final void f(PrintWriter printWriter, Set set, StackTraceElement[] stackTraceElementArr) {
        String str;
        if (stackTraceElementArr.length == 0) {
            return;
        }
        int length = stackTraceElementArr.length;
        int i10 = 0;
        loop0: while (true) {
            if (i10 >= length) {
                i10 = -1;
                break;
            }
            StackTraceElement stackTraceElement = stackTraceElementArr[i10];
            if (set == null || !set.isEmpty()) {
                Iterator it = set.iterator();
                while (it.hasNext()) {
                    if (l.w(stackTraceElement.getClassName(), (String) it.next(), false)) {
                        break loop0;
                    }
                }
            }
            i10++;
        }
        int i11 = i10 >= 0 ? i10 : 0;
        if (i11 > 0) {
            str = i11 + " more ... ";
        } else {
            str = "\t";
        }
        printWriter.print(str);
        printWriter.print("at " + stackTraceElementArr[i11]);
        int length2 = (stackTraceElementArr.length + (-1)) - i11;
        if (length2 <= 0) {
            printWriter.println();
            return;
        }
        printWriter.println(" ... " + length2 + " more");
    }

    public static double g(String str, String str2) {
        if (kotlin.jvm.internal.l.a(str, str2)) {
            return 1.0d;
        }
        int iMax = Math.max(str.length(), str2.length());
        Integer numValueOf = Integer.valueOf(iMax);
        if (iMax <= 0) {
            numValueOf = null;
        }
        if (numValueOf == null) {
            return 1.0d;
        }
        double dIntValue = numValueOf.intValue();
        int length = str.length();
        int length2 = str2.length();
        int i10 = length + 1;
        int[][] iArr = new int[i10][];
        for (int i11 = 0; i11 < i10; i11++) {
            iArr[i11] = new int[length2 + 1];
        }
        if (length >= 0) {
            int i12 = 0;
            while (true) {
                iArr[i12][0] = i12;
                if (i12 == length) {
                    break;
                }
                i12++;
            }
        }
        int i13 = 1;
        if (1 <= length2) {
            int i14 = 1;
            while (true) {
                iArr[0][i14] = i14;
                if (i14 == length2) {
                    break;
                }
                i14++;
            }
        }
        if (1 <= length) {
            int i15 = 1;
            while (true) {
                if (i13 <= length2) {
                    int i16 = 1;
                    while (true) {
                        int i17 = i15 - 1;
                        int i18 = i16 - 1;
                        int i19 = str.charAt(i17) == str2.charAt(i18) ? 0 : 1;
                        int[] iArr2 = iArr[i15];
                        int[] iArr3 = iArr[i17];
                        iArr2[i16] = Math.min(iArr3[i16] + i13, Math.min(iArr2[i18] + 1, iArr3[i18] + i19));
                        if (i16 == length2) {
                            break;
                        }
                        i16++;
                        i13 = 1;
                    }
                }
                if (i15 == length) {
                    break;
                }
                i15++;
                i13 = 1;
            }
        }
        return (dIntValue - ((double) iArr[length][length2])) / dIntValue;
    }

    public static final void h(String str) {
        throw new IllegalArgumentException(str);
    }

    @Override // jg.n0
    public boolean a() {
        if ((jg.a.f25653b & 128) == 128) {
            if (!((jg.a.f25653b & 1) == 1)) {
                return true;
            }
        }
        return false;
    }

    @Override // jg.n0
    public String b() {
        if ((jg.a.f25653b & 1) != 1) {
            return null;
        }
        b bVar = b.f33462g;
        return b.a.a().getString(R.string.no_network_connection);
    }
}
