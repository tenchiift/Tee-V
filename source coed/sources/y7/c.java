package y7;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f37151b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public b f37152a;

    static {
        c cVar = new c();
        cVar.f37152a = null;
        f37151b = cVar;
    }

    public static b a(Context context) {
        b bVar;
        c cVar = f37151b;
        synchronized (cVar) {
            try {
                if (cVar.f37152a == null) {
                    if (context.getApplicationContext() != null) {
                        context = context.getApplicationContext();
                    }
                    cVar.f37152a = new b(context);
                }
                bVar = cVar.f37152a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bVar;
    }
}
