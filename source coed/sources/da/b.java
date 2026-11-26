package da;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f21660b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f21661a;

    static {
        b bVar = new b();
        try {
            Class.forName("com.huawei.appgallery.log.LogAdaptor");
            bVar.f21661a = true;
        } catch (ClassNotFoundException unused) {
            bVar.f21661a = false;
        }
        f21660b = bVar;
    }

    public final void a(Exception exc, String str, String str2) {
        if (this.f21661a) {
            a.f21659a.e(str, str2, exc);
        } else {
            Log.e(str, str2, exc);
        }
    }

    public final void b(String str, String str2) {
        if (this.f21661a) {
            a.f21659a.e(str, str2);
        } else {
            Log.e(str, str2);
        }
    }

    public final void c(String str, String str2) {
        if (this.f21661a) {
            a.f21659a.i(str, str2);
        } else {
            Log.i(str, str2);
        }
    }

    public final void d(String str) {
        if (this.f21661a) {
            a.f21659a.w("X509CertUtil", str);
        } else {
            Log.w("X509CertUtil", str);
        }
    }
}
