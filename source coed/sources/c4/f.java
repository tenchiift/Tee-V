package c4;

import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a5.h f4768a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f4769b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap<Object, a> f4770c = new HashMap<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f4771d = ((long) 15000) * 1000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f4772e = ((long) 30000) * 1000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f4773f = 0.2f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f4774g = 0.8f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4775h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f4776i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f4777k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f4778l;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f4779a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4780b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f4781c = false;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f4782d = -1;

        public a(int i10) {
            this.f4779a = i10;
        }
    }

    public f(a5.h hVar) {
        this.f4768a = hVar;
    }

    public final void a(int i10, Object obj) {
        this.f4769b.add(obj);
        this.f4770c.put(obj, new a(i10));
        this.f4775h += i10;
    }

    public final void b() {
        this.f4768a.f(this.f4775h);
    }

    public final void c(Object obj) {
        this.f4769b.remove(obj);
        this.f4775h -= this.f4770c.remove(obj).f4779a;
        e();
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0009  */
    public final boolean d(long j, long j10, Object obj, boolean z10) {
        int i10;
        int i11 = 2;
        if (j10 == -1) {
            i10 = 0;
        } else {
            long j11 = j10 - j;
            if (j11 > this.f4772e) {
                i10 = 0;
            } else {
                i10 = j11 < this.f4771d ? 2 : 1;
            }
        }
        a aVar = this.f4770c.get(obj);
        boolean z11 = (aVar.f4780b == i10 && aVar.f4782d == j10 && aVar.f4781c == z10) ? false : true;
        if (z11) {
            aVar.f4780b = i10;
            aVar.f4782d = j10;
            aVar.f4781c = z10;
        }
        float fA = this.f4768a.a() / this.f4775h;
        if (fA > this.f4774g) {
            i11 = 0;
        } else if (fA >= this.f4773f) {
            i11 = 1;
        }
        boolean z12 = this.j != i11;
        if (z12) {
            this.j = i11;
        }
        if (z11 || z12) {
            e();
        }
        return j10 != -1 && j10 <= this.f4776i;
    }

    public final void e() {
        int iMax = this.j;
        int i10 = 0;
        boolean z10 = false;
        boolean z11 = false;
        while (true) {
            boolean z12 = true;
            if (i10 >= this.f4769b.size()) {
                break;
            }
            a aVar = this.f4770c.get(this.f4769b.get(i10));
            z10 |= aVar.f4781c;
            if (aVar.f4782d == -1) {
                z12 = false;
            }
            z11 |= z12;
            iMax = Math.max(iMax, aVar.f4780b);
            i10++;
        }
        boolean z13 = !this.f4769b.isEmpty() && (z10 || z11) && (iMax == 2 || (iMax == 1 && this.f4777k));
        this.f4777k = z13;
        if (z13 && !this.f4778l) {
            a5.q qVar = a5.q.f400d;
            synchronized (qVar.f401a) {
                qVar.f402b.add(0);
                qVar.f403c = Math.min(qVar.f403c, 0);
            }
            this.f4778l = true;
        } else if (!z13 && this.f4778l && !z10) {
            a5.q.f400d.a();
            this.f4778l = false;
        }
        this.f4776i = -1L;
        if (this.f4777k) {
            for (int i11 = 0; i11 < this.f4769b.size(); i11++) {
                long j = this.f4770c.get(this.f4769b.get(i11)).f4782d;
                if (j != -1) {
                    long j10 = this.f4776i;
                    if (j10 == -1 || j < j10) {
                        this.f4776i = j;
                    }
                }
            }
        }
    }
}
