package k8;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.SystemClock;
import android.util.Log;
import com.google.android.gms.dynamite.DynamiteModule;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.lang.reflect.Method;
import java.util.concurrent.atomic.AtomicBoolean;
import q7.d;
import q7.e;
import q7.f;
import q7.h;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f26414a = d.f31441b;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Object f26415b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Method f26416c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Method f26417d;

    public static void a(Context context) throws e, f {
        Context context2;
        Context contextCreatePackageContext;
        g.g(context, "Context must not be null");
        f26414a.getClass();
        d.c(context);
        synchronized (f26415b) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            try {
                context2 = DynamiteModule.a(context, DynamiteModule.f10864c, "com.google.android.gms.providerinstaller.dynamite").f10873a;
            } catch (DynamiteModule.a e10) {
                String strValueOf = String.valueOf(e10.getMessage());
                Log.w("ProviderInstaller", strValueOf.length() != 0 ? "Failed to load providerinstaller module: ".concat(strValueOf) : new String("Failed to load providerinstaller module: "));
                context2 = null;
            }
            if (context2 != null) {
                b(context2, "com.google.android.gms.providerinstaller.ProviderInstallerImpl");
                return;
            }
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            AtomicBoolean atomicBoolean = h.f31443a;
            try {
                contextCreatePackageContext = context.createPackageContext(aw.gJ, 3);
            } catch (PackageManager.NameNotFoundException unused) {
                contextCreatePackageContext = null;
            }
            if (contextCreatePackageContext != null) {
                try {
                    if (f26417d == null) {
                        Class<?> cls = Long.TYPE;
                        f26417d = contextCreatePackageContext.getClassLoader().loadClass("com.google.android.gms.common.security.ProviderInstallerImpl").getMethod("reportRequestStats", Context.class, cls, cls);
                    }
                    f26417d.invoke(null, context, Long.valueOf(jElapsedRealtime), Long.valueOf(jElapsedRealtime2));
                } catch (Exception e11) {
                    String strValueOf2 = String.valueOf(e11.getMessage());
                    Log.w("ProviderInstaller", strValueOf2.length() != 0 ? "Failed to report request stats: ".concat(strValueOf2) : new String("Failed to report request stats: "));
                }
            }
            if (contextCreatePackageContext != null) {
                b(contextCreatePackageContext, "com.google.android.gms.common.security.ProviderInstallerImpl");
            } else {
                Log.e("ProviderInstaller", "Failed to get remote context");
                throw new e();
            }
        }
    }

    public static void b(Context context, String str) throws e {
        try {
            if (f26416c == null) {
                f26416c = context.getClassLoader().loadClass(str).getMethod("insertProvider", Context.class);
            }
            f26416c.invoke(null, context);
        } catch (Exception e10) {
            Throwable cause = e10.getCause();
            if (Log.isLoggable("ProviderInstaller", 6)) {
                String strValueOf = String.valueOf(cause == null ? e10.getMessage() : cause.getMessage());
                Log.e("ProviderInstaller", strValueOf.length() != 0 ? "Failed to install provider: ".concat(strValueOf) : new String("Failed to install provider: "));
            }
            throw new e();
        }
    }
}
