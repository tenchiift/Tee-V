package y2;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f36993a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static d f36994b;

    public static final d a(Context context) {
        d dVar = f36994b;
        if (dVar != null) {
            return dVar;
        }
        synchronized (f36993a) {
            try {
                d dVar2 = f36994b;
                if (dVar2 != null) {
                    return dVar2;
                }
                Object applicationContext = context.getApplicationContext();
                e eVar = applicationContext instanceof e ? (e) applicationContext : null;
                d dVarA = eVar != null ? eVar.a() : new d.a(context).a();
                f36994b = dVarA;
                return dVarA;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
