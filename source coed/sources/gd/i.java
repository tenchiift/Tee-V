package gd;

import com.google.android.gms.common.api.internal.n;
import ed.a0;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f23502a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final long f23503b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f23504c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f23505d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final long f23506e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final e f23507f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final com.unity3d.scar.adapter.common.a f23508g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final com.unity3d.scar.adapter.common.a f23509h;

    static {
        String property;
        int i10 = a0.f22522a;
        try {
            property = System.getProperty("kotlinx.coroutines.scheduler.default.name");
        } catch (SecurityException unused) {
            property = null;
        }
        if (property == null) {
            property = "DefaultDispatcher";
        }
        f23502a = property;
        f23503b = n.h("kotlinx.coroutines.scheduler.resolution.ns", 100000L, 1L, Long.MAX_VALUE);
        int i11 = a0.f22522a;
        if (i11 < 2) {
            i11 = 2;
        }
        f23504c = n.i(i11, 8, "kotlinx.coroutines.scheduler.core.pool.size");
        f23505d = n.i(2097150, 4, "kotlinx.coroutines.scheduler.max.pool.size");
        f23506e = TimeUnit.SECONDS.toNanos(n.h("kotlinx.coroutines.scheduler.keep.alive.sec", 60L, 1L, Long.MAX_VALUE));
        f23507f = e.f23497a;
        f23508g = new com.unity3d.scar.adapter.common.a(0);
        f23509h = new com.unity3d.scar.adapter.common.a(1);
    }
}
