package r2;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static g f31919e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f31920a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public b f31921b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public e f31922c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public f f31923d;

    public static synchronized g a(Context context, w2.a aVar) {
        try {
            if (f31919e == null) {
                g gVar = new g();
                Context applicationContext = context.getApplicationContext();
                gVar.f31920a = new a(applicationContext, aVar);
                gVar.f31921b = new b(applicationContext, aVar);
                gVar.f31922c = new e(applicationContext, aVar);
                gVar.f31923d = new f(applicationContext, aVar);
                f31919e = gVar;
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f31919e;
    }
}
