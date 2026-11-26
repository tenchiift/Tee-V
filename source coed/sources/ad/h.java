package ad;

import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Choreographer;
import cc.k;

/* JADX INFO: loaded from: classes3.dex */
public final class h {
    private static volatile Choreographer choreographer;

    static {
        Object aVar;
        try {
            aVar = new f(a(Looper.getMainLooper()), false);
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (aVar instanceof k.a) {
            aVar = null;
        }
    }

    public static final Handler a(Looper looper) {
        if (Build.VERSION.SDK_INT >= 28) {
            return (Handler) Handler.class.getDeclaredMethod("createAsync", Looper.class).invoke(null, looper);
        }
        try {
            return (Handler) Handler.class.getDeclaredConstructor(Looper.class, Handler.Callback.class, Boolean.TYPE).newInstance(looper, null, Boolean.TRUE);
        } catch (NoSuchMethodException unused) {
            return new Handler(looper);
        }
    }
}
