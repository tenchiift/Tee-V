package vh;

import ah.e2;
import ah.p2;
import android.app.Application;
import android.media.AudioManager;
import android.os.Build;
import android.os.Process;
import android.text.Html;
import com.huawei.openalliance.ad.ppskit.am;
import com.unity3d.services.core.device.MimeTypes;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.Collections;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Integer f35911a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile String f35912b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static AudioManager f35913c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a0.a f35914d;

    static {
        cc.n nVar = b0.f35783a;
        f35914d = new a0.a(6);
    }

    public static boolean a(int i10, og.i0 i0Var) {
        try {
            if (g3.f26746s1.l(true)) {
                e2.f761a.getClass();
                e2.f764d.getClass();
                int iG = p2.g();
                cg.k.l(am.f13885be, Integer.valueOf(Math.max(0, Math.min(100, i10 > 0 ? iG + 2 : iG - 2))).toString());
                i0Var.s();
                return true;
            }
            if (f35913c == null) {
                f35913c = (AudioManager) studio.scillarium.ottnavigator.b.f33462g.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
            }
            if (f35913c.isVolumeFixed()) {
                return false;
            }
            f35913c.adjustStreamVolume(3, i10, 0);
            return true;
        } catch (SecurityException unused) {
        }
    }

    public static String b(String str) {
        if (str == null) {
            return "";
        }
        String string = Html.fromHtml(str).toString();
        if (string.contains("￼")) {
            string = string.replace("￼", "");
        }
        return string.trim();
    }

    public static int c() {
        if (f35911a == null) {
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                f35911a = Integer.valueOf(bVar.getPackageManager().getPackageInfo(bVar.getPackageName(), 0).versionCode);
            } catch (Exception unused) {
                studio.scillarium.ottnavigator.b.f33462g.getClass();
                f35911a = 26033008;
            }
        }
        return f35911a.intValue();
    }

    public static boolean d(studio.scillarium.ottnavigator.b bVar) throws Throwable {
        BufferedReader bufferedReader;
        String strTrim;
        String packageName = bVar.getPackageName();
        if (Build.VERSION.SDK_INT >= 28) {
            strTrim = Application.getProcessName();
        } else {
            int iMyPid = Process.myPid();
            BufferedReader bufferedReader2 = null;
            if (iMyPid <= 0) {
                strTrim = null;
            } else {
                try {
                    bufferedReader = new BufferedReader(new FileReader("/proc/" + iMyPid + "/cmdline"));
                    try {
                        strTrim = bufferedReader.readLine().trim();
                        try {
                            bufferedReader.close();
                        } catch (Exception unused) {
                        }
                    } catch (IOException unused2) {
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (Exception unused3) {
                            }
                        }
                        strTrim = null;
                    } catch (Throwable th2) {
                        th = th2;
                        bufferedReader2 = bufferedReader;
                        if (bufferedReader2 != null) {
                            try {
                                bufferedReader2.close();
                            } catch (Exception unused4) {
                            }
                        }
                        throw th;
                    }
                } catch (IOException unused5) {
                    bufferedReader = null;
                } catch (Throwable th3) {
                    th = th3;
                }
            }
        }
        return packageName.equals(strTrim);
    }

    public static boolean e(og.i0 i0Var) {
        try {
            int i10 = 100;
            if (g3.f26746s1.l(true)) {
                e2.f761a.getClass();
                e2.f764d.getClass();
                if (p2.g() != 0) {
                    i10 = 0;
                }
                cg.k.l(am.f13885be, Integer.valueOf(i10).toString());
                i0Var.s();
                return true;
            }
            if (f35913c == null) {
                f35913c = (AudioManager) studio.scillarium.ottnavigator.b.f33462g.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
            }
            if (f35913c.isVolumeFixed()) {
                return false;
            }
            if (Build.VERSION.SDK_INT < 23) {
                boolean z10 = f35913c.getStreamVolume(3) == 0;
                AudioManager audioManager = f35913c;
                audioManager.setStreamVolume(3, z10 ? audioManager.getStreamMaxVolume(3) : 0, 0);
                return true;
            }
            boolean zIsStreamMute = f35913c.isStreamMute(3);
            AudioManager audioManager2 = f35913c;
            if (!zIsStreamMute) {
                i10 = -100;
            }
            audioManager2.adjustStreamVolume(3, i10, 0);
            return true;
        } catch (SecurityException unused) {
        }
    }

    public static String f() {
        String strY;
        if (f35912b == null) {
            synchronized (k.class) {
                g3 g3Var = g3.f26699k1;
                strY = g3Var.y(false);
                if ((strY == null || strY.isEmpty()) && strY == null) {
                    f35914d.getClass();
                    cc.n nVar = b0.f35783a;
                    strY = b0.c(0, 3);
                    g3.f26686i.getClass();
                    ah.a.f(205514185113600L, xa.k.f36809a);
                    g3.a.a(Collections.singletonMap(g3Var, strY), false);
                    CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
                    xh.b.c(b0.a(strY));
                }
            }
            f35912b = strY;
        }
        return f35912b;
    }
}
