package jf;

import android.app.Application;
import android.os.Build;
import android.os.Process;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import kotlin.jvm.internal.l;
import nc.f;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile String f25651a;

    public static final String a() {
        String strC = f25651a;
        if (strC == null) {
            if (Build.VERSION.SDK_INT >= 28) {
                strC = Application.getProcessName();
            } else {
                try {
                    InputStreamReader inputStreamReader = new InputStreamReader(new FileInputStream(new File("/proc/" + Process.myPid() + "/cmdline")), xc.a.f36813d);
                    try {
                        strC = f.c(inputStreamReader);
                        int length = strC.length();
                        for (int i10 = 0; i10 < length; i10++) {
                            if (l.b(strC.charAt(i10), 0) <= 0) {
                                strC = strC.substring(0, i10);
                                break;
                            }
                            strC = "unknown";
                        }
                        inputStreamReader.close();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(inputStreamReader, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable unused) {
                    strC = "unknown";
                }
            }
            f25651a = strC;
        }
        return strC;
    }
}
