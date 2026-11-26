package g6;

import android.net.Uri;
import c5.q1;
import c5.t0;
import c5.u0;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends q1 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Object f23189o = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23190b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f23191c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f23192d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f23193e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f23194f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f23195g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f23196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f23197i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f23198k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f23199l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final t0 f23200m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final t0.e f23201n;

    static {
        List list = Collections.EMPTY_LIST;
        Map map = Collections.EMPTY_MAP;
        Uri uri = Uri.EMPTY;
        u0 u0Var = u0.f5273s;
    }

    public d0(long j, long j10, long j11, long j12, long j13, long j14, boolean z10, boolean z11, boolean z12, Object obj, t0 t0Var, t0.e eVar) {
        this.f23190b = j;
        this.f23191c = j10;
        this.f23192d = -9223372036854775807L;
        this.f23193e = j11;
        this.f23194f = j12;
        this.f23195g = j13;
        this.f23196h = j14;
        this.f23197i = z10;
        this.j = z11;
        this.f23198k = z12;
        this.f23199l = obj;
        t0Var.getClass();
        this.f23200m = t0Var;
        this.f23201n = eVar;
    }

    public d0(long j, long j10, long j11, long j12, boolean z10, boolean z11, boolean z12, Object obj, t0 t0Var) {
        this(-9223372036854775807L, -9223372036854775807L, j, j10, j11, j12, z10, z11, false, obj, t0Var, z12 ? t0Var.f5245c : null);
    }

    public d0(long j, boolean z10, boolean z11, t0 t0Var) {
        this(j, j, 0L, 0L, z10, false, z11, null, t0Var);
    }

    @Override // c5.q1
    public final int b(Object obj) {
        return f23189o.equals(obj) ? 0 : -1;
    }

    @Override // c5.q1
    public final q1.b f(int i10, q1.b bVar, boolean z10) {
        d7.a.c(i10, 1);
        Object obj = z10 ? f23189o : null;
        long j = -this.f23195g;
        bVar.getClass();
        h6.a aVar = h6.a.f23843c;
        bVar.f5214a = null;
        bVar.f5215b = obj;
        bVar.f5216c = 0;
        bVar.f5217d = this.f23193e;
        bVar.f5218e = j;
        bVar.f5220g = aVar;
        bVar.f5219f = false;
        return bVar;
    }

    @Override // c5.q1
    public final int h() {
        return 1;
    }

    @Override // c5.q1
    public final Object l(int i10) {
        d7.a.c(i10, 1);
        return f23189o;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x002d A[PHI: r1
      0x002d: PHI (r1v2 long) = (r1v1 long), (r1v1 long), (r1v1 long), (r1v5 long) binds: [B:3:0x000c, B:5:0x0010, B:7:0x0016, B:12:0x002a] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // c5.q1
    public final q1.c m(int i10, q1.c cVar, long j) {
        long j10;
        d7.a.c(i10, 1);
        long j11 = this.f23196h;
        boolean z10 = this.j;
        if (!z10 || this.f23198k || j == 0) {
            j10 = j11;
        } else {
            long j12 = this.f23194f;
            if (j12 != -9223372036854775807L) {
                j11 += j;
                if (j11 <= j12) {
                    j10 = j11;
                }
            }
            j10 = -9223372036854775807L;
        }
        cVar.b(q1.c.f5221r, this.f23200m, this.f23199l, this.f23190b, this.f23191c, this.f23192d, this.f23197i, z10, this.f23201n, j10, this.f23194f, 0, 0, this.f23195g);
        return cVar;
    }

    @Override // c5.q1
    public final int o() {
        return 1;
    }
}
