package ag;

import com.huawei.openalliance.ad.ppskit.constant.di;
import java.io.FileNotFoundException;
import java.net.MalformedURLException;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.Collections;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import javax.net.ssl.SSLException;

/* JADX INFO: loaded from: classes.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static long f586a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static long f587b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final cc.n f588c = new cc.n(new d0(0));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f589d = new cc.n(new e0(0));

    public static final class a implements ThreadFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AtomicInteger f590a = new AtomicInteger();

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, androidx.appcompat.view.menu.r.f(this.f590a.incrementAndGet(), "exec-"));
        }
    }

    public static boolean a(Throwable th2) {
        if ((th2 instanceof SocketTimeoutException) || (th2 instanceof SocketException) || (th2 instanceof UnknownHostException) || (th2 instanceof MalformedURLException) || (th2 instanceof SSLException) || (th2 instanceof FileNotFoundException) || (th2 instanceof OutOfMemoryError)) {
            return true;
        }
        return kotlin.jvm.internal.l.a(th2 != null ? th2.getClass().getName() : null, "android.os.DeadSystemException");
    }

    public static void b(Exception exc, String str) {
        if (a(exc) || a(exc.getCause())) {
            return;
        }
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        Map<String, String> mapSingletonMap = str != null ? Collections.singletonMap(di.am, str) : dc.v.f21756a;
        if (xh.b.f36924c) {
            Iterator<xh.c> it = xh.b.f36922a.iterator();
            while (it.hasNext()) {
                it.next().d(exc, mapSingletonMap);
            }
        }
    }

    public static void c(long j, pc.a aVar) {
        ((ScheduledThreadPoolExecutor) f589d.getValue()).schedule(new f0(aVar, 0), j, TimeUnit.MILLISECONDS);
    }

    public static void d(pc.a aVar) {
        Integer num = 10;
        c(num.longValue(), aVar);
    }
}
