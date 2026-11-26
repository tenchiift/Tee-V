package d7;

import android.text.TextUtils;
import android.util.Log;
import java.net.UnknownHostException;
import org.checkerframework.dataflow.qual.Pure;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static int f21544a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f21545b = true;

    @Pure
    public static String a(String str, Throwable th2) {
        String strReplace;
        if (th2 != null) {
            Throwable cause = th2;
            while (true) {
                if (cause == null) {
                    if (!f21545b) {
                        strReplace = th2.getMessage();
                        break;
                    }
                    strReplace = Log.getStackTraceString(th2).trim().replace("\t", "    ");
                    break;
                }
                if (cause instanceof UnknownHostException) {
                    strReplace = "UnknownHostException (no network)";
                    break;
                }
                cause = cause.getCause();
            }
        } else {
            strReplace = null;
        }
        if (TextUtils.isEmpty(strReplace)) {
            return str;
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(str, "\n  ");
        sbF.append(strReplace.replace("\n", "\n  "));
        sbF.append('\n');
        return sbF.toString();
    }

    @Pure
    public static void b(String str, String str2) {
        if (f21544a <= 3) {
            Log.e(str, str2);
        }
    }

    @Pure
    public static void c(String str, String str2, Throwable th2) {
        b(str, a(str2, th2));
    }

    @Pure
    public static void d(String str, String str2) {
        if (f21544a <= 1) {
            Log.i(str, str2);
        }
    }

    @Pure
    public static void e(Exception exc, String str, String str2) {
        f(str, a(str2, exc));
    }

    @Pure
    public static void f(String str, String str2) {
        if (f21544a <= 2) {
            Log.w(str, str2);
        }
    }
}
