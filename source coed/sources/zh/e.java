package zh;

import android.os.Process;
import java.util.Map;
import org.json.JSONException;

/* JADX INFO: loaded from: classes4.dex */
public final class e implements xh.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f37680a;

    @Override // xh.c
    public final void a(String str) {
    }

    @Override // xh.c
    public final void b(final studio.scillarium.ottnavigator.b bVar) {
        bVar.getCacheDir();
        Thread.UncaughtExceptionHandler uncaughtExceptionHandler = d.f37677a;
        d.f37677a = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: zh.b
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th2) throws JSONException {
                d.a(th2, null, 4);
                Thread.UncaughtExceptionHandler uncaughtExceptionHandler2 = d.f37677a;
                if (uncaughtExceptionHandler2 != null) {
                    uncaughtExceptionHandler2.uncaughtException(thread, th2);
                    return;
                }
                xh.a aVar = bVar;
                if (aVar != null) {
                    aVar.c(null, false);
                } else {
                    Process.killProcess(Process.myPid());
                    System.exit(10);
                    throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
                }
            }
        });
    }

    @Override // xh.c
    public final void c(String str, Map<String, String> map) {
    }

    @Override // xh.c
    public final void d(Throwable th2, Map<String, String> map) throws JSONException {
        if (this.f37680a) {
            d.a(th2, map, 2);
        }
    }

    @Override // xh.c
    public final void setEnabled(boolean z10) {
        this.f37680a = z10;
    }
}
