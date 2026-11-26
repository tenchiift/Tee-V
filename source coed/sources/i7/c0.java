package i7;

import android.content.Context;
import android.os.Handler;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.zzar;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends r7.c<a.b> implements x0 {
    public static final o7.b F = new o7.b("CastClient");
    public static final r7.a<a.b> G = new r7.a<>("Cast.API_CXLESS", new v(), o7.i.f29689a);
    public final HashMap A;
    public final HashMap B;
    public final j7.e0 C;
    public final List<w0> D;
    public int E;
    public final b0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public com.google.android.gms.internal.cast.i0 f24429k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f24430l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f24431m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TaskCompletionSource<a.InterfaceC0246a> f24432n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TaskCompletionSource<Status> f24433o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final AtomicLong f24434p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Object f24435q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Object f24436r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ApplicationMetadata f24437s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f24438t;
    public double u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f24439v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f24440w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f24441x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public zzar f24442y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final CastDevice f24443z;

    public c0(Context context, a.b bVar) {
        super(context, G, bVar, r7.c.a.f32112c);
        this.j = new b0(this);
        this.f24435q = new Object();
        this.f24436r = new Object();
        this.D = DesugarCollections.synchronizedList(new ArrayList());
        this.C = bVar.f24418c;
        this.f24443z = bVar.f24417b;
        this.A = new HashMap();
        this.B = new HashMap();
        this.f24434p = new AtomicLong(0L);
        this.E = 1;
        j();
    }

    public static void d(c0 c0Var, long j, int i10) {
        TaskCompletionSource taskCompletionSource;
        synchronized (c0Var.A) {
            HashMap map = c0Var.A;
            Long lValueOf = Long.valueOf(j);
            taskCompletionSource = (TaskCompletionSource) map.get(lValueOf);
            c0Var.A.remove(lValueOf);
        }
        if (taskCompletionSource != null) {
            if (i10 == 0) {
                taskCompletionSource.setResult(null);
            } else {
                Status status = new Status(i10, null);
                taskCompletionSource.setException(status.f10665d != null ? new r7.g(status) : new r7.b(status));
            }
        }
    }

    public static void e(c0 c0Var, int i10) {
        synchronized (c0Var.f24436r) {
            try {
                TaskCompletionSource<Status> taskCompletionSource = c0Var.f24433o;
                if (taskCompletionSource == null) {
                    return;
                }
                if (i10 == 0) {
                    taskCompletionSource.setResult(new Status(0, null));
                } else {
                    Status status = new Status(i10, null);
                    taskCompletionSource.setException(status.f10665d != null ? new r7.g(status) : new r7.b(status));
                }
                c0Var.f24433o = null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static Handler k(c0 c0Var) {
        if (c0Var.f24429k == null) {
            c0Var.f24429k = new com.google.android.gms.internal.cast.i0(c0Var.f32108f);
        }
        return c0Var.f24429k;
    }

    public final Task<Boolean> f(o7.g gVar) {
        com.google.android.gms.common.api.internal.h.a<L> aVar = b(gVar).f10736a;
        t7.g.g(aVar, "Key must not be null");
        com.google.android.gms.common.api.internal.e eVar = this.f32111i;
        eVar.getClass();
        TaskCompletionSource taskCompletionSource = new TaskCompletionSource();
        eVar.e(taskCompletionSource, 8415, this);
        com.google.android.gms.common.api.internal.w0 w0Var = new com.google.android.gms.common.api.internal.w0(aVar, taskCompletionSource);
        f8.f fVar = eVar.f10724m;
        fVar.sendMessage(fVar.obtainMessage(13, new com.google.android.gms.common.api.internal.j0(w0Var, eVar.f10721i.get(), this)));
        return taskCompletionSource.getTask();
    }

    public final void g() {
        t7.g.h("Not connected to device", this.E == 2);
    }

    public final void h() {
        F.a("removing all MessageReceivedCallbacks", new Object[0]);
        synchronized (this.B) {
            this.B.clear();
        }
    }

    public final void i(int i10) {
        synchronized (this.f24435q) {
            try {
                TaskCompletionSource<a.InterfaceC0246a> taskCompletionSource = this.f24432n;
                if (taskCompletionSource != null) {
                    Status status = new Status(i10, null);
                    taskCompletionSource.setException(status.f10665d != null ? new r7.g(status) : new r7.b(status));
                }
                this.f24432n = null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @RequiresNonNull({"device"})
    public final void j() {
        CastDevice castDevice = this.f24443z;
        if (castDevice.g(2048) || !castDevice.g(4) || castDevice.g(1)) {
            return;
        }
        "Chromecast Audio".equals(castDevice.f10367e);
    }
}
