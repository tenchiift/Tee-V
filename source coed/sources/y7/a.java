package y7;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Context f37148a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Boolean f37149b;

    public static synchronized boolean a(Context context) {
        Boolean bool;
        Context applicationContext = context.getApplicationContext();
        Context context2 = f37148a;
        if (context2 != null && (bool = f37149b) != null && context2 == applicationContext) {
            return bool.booleanValue();
        }
        f37149b = null;
        if (x7.c.a()) {
            f37149b = Boolean.valueOf(applicationContext.getPackageManager().isInstantApp());
        } else {
            try {
                context.getClassLoader().loadClass("com.google.android.instantapps.supervisor.InstantAppsRuntime");
                f37149b = Boolean.TRUE;
            } catch (ClassNotFoundException unused) {
                f37149b = Boolean.FALSE;
            }
        }
        f37148a = applicationContext;
        return f37149b.booleanValue();
    }
}
