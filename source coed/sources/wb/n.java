package wb;

import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile ExecutorService f36225a;

    public static Executor a() {
        if (f36225a == null) {
            synchronized (n.class) {
                try {
                    if (f36225a == null) {
                        f36225a = Executors.newCachedThreadPool();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f36225a;
    }
}
