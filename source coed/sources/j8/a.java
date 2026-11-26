package j8;

import android.content.Context;
import android.util.Log;
import com.google.android.gms.dynamite.DynamiteModule;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.lang.reflect.Method;
import javax.annotation.concurrent.GuardedBy;
import org.chromium.net.ApiVersion;
import q7.d;
import q7.e;
import q7.f;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f25615a = d.f31441b;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Object f25616b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @GuardedBy("lock")
    public static DynamiteModule f25617c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @GuardedBy("lock")
    public static String f25618d = "0";

    public static Task<Void> a(Context context) {
        DynamiteModule dynamiteModule;
        g.g(context, "Context must not be null");
        TaskCompletionSource taskCompletionSource = new TaskCompletionSource();
        synchronized (f25616b) {
            dynamiteModule = f25617c;
        }
        if (dynamiteModule != null) {
            taskCompletionSource.setResult(null);
            return taskCompletionSource.getTask();
        }
        new Thread(new b(0, context, taskCompletionSource)).start();
        return taskCompletionSource.getTask();
    }

    public static boolean b() {
        DynamiteModule dynamiteModule;
        synchronized (f25616b) {
            dynamiteModule = f25617c;
        }
        return dynamiteModule != null;
    }

    @Deprecated
    public static void c(Context context) throws e, f {
        synchronized (f25616b) {
            try {
                if (b()) {
                    return;
                }
                g.g(context, "Context must not be null");
                ClassLoader classLoader = a.class.getClassLoader();
                g.f(classLoader);
                try {
                    classLoader.loadClass("org.chromium.net.CronetEngine");
                    int apiLevel = ApiVersion.getApiLevel();
                    d dVar = f25615a;
                    dVar.getClass();
                    d.c(context);
                    try {
                        DynamiteModule dynamiteModuleA = DynamiteModule.a(context, DynamiteModule.f10863b, "com.google.android.gms.cronet_dynamite");
                        try {
                            Class<?> clsLoadClass = dynamiteModuleA.f10873a.getClassLoader().loadClass("org.chromium.net.impl.ImplVersion");
                            if (clsLoadClass.getClassLoader() == a.class.getClassLoader()) {
                                Log.e("a", "ImplVersion class is missing from Cronet module.");
                                throw new e();
                            }
                            Method method = clsLoadClass.getMethod("getApiLevel", null);
                            Method method2 = clsLoadClass.getMethod("getCronetVersion", null);
                            Integer num = (Integer) method.invoke(null, null);
                            g.f(num);
                            int iIntValue = num.intValue();
                            String str = (String) method2.invoke(null, null);
                            g.f(str);
                            f25618d = str;
                            if (apiLevel <= iIntValue) {
                                f25617c = dynamiteModuleA;
                                return;
                            }
                            if (dVar.a(context, 2, "cr") == null) {
                                Log.e("a", "Unable to fetch error resolution intent");
                                throw new e();
                            }
                            String str2 = f25618d;
                            StringBuilder sb2 = new StringBuilder(String.valueOf(str2).length() + 174);
                            sb2.append("Google Play Services update is required. The API Level of the client is ");
                            sb2.append(apiLevel);
                            sb2.append(". The API Level of the implementation is ");
                            sb2.append(iIntValue);
                            sb2.append(". The Cronet implementation version is ");
                            sb2.append(str2);
                            throw new f(sb2.toString());
                        } catch (Exception e10) {
                            Log.e("a", "Unable to read Cronet version from the Cronet module ", e10);
                            throw ((e) new e().initCause(e10));
                        }
                    } catch (DynamiteModule.a e11) {
                        Log.e("a", "Unable to load Cronet module", e11);
                        throw ((e) new e().initCause(e11));
                    }
                } catch (ClassNotFoundException e12) {
                    Log.e("a", "Cronet API is not available. Have you included all required dependencies?");
                    throw ((e) new e().initCause(e12));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
