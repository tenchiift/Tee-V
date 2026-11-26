package androidx.work;

import com.huawei.hms.framework.common.NetworkUtil;
import e8.m;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import k2.s;
import k2.t;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ExecutorService f4264a = Executors.newFixedThreadPool(Math.max(2, Math.min(Runtime.getRuntime().availableProcessors() - 1, 4)), new k2.b(false));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ExecutorService f4265b = Executors.newFixedThreadPool(Math.max(2, Math.min(Runtime.getRuntime().availableProcessors() - 1, 4)), new k2.b(true));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f4266c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g0 f4267d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final m f4268e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4269f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f4270g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4271h;

    /* JADX INFO: renamed from: androidx.work.a$a, reason: collision with other inner class name */
    public static final class C0043a {
    }

    public interface b {
        a a();
    }

    public a(C0043a c0043a) {
        String str = t.f26201a;
        this.f4266c = new s();
        this.f4267d = new g0();
        this.f4268e = new m();
        this.f4269f = 4;
        this.f4270g = NetworkUtil.UNAVAILABLE;
        this.f4271h = 20;
    }
}
