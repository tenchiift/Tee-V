package d1;

import android.view.View;
import d1.d;
import java.util.ArrayList;
import l9.o;

/* JADX INFO: loaded from: classes.dex */
public abstract class d<T extends d<T>> implements d1.a.b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final b f21264m = new b();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final c f21265n = new c();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final C0208d f21266o = new C0208d();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final e f21267p = new e();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final f f21268q = new f();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final a f21269r = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final o f21273d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k7.c f21274e;
    public final float j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f21270a = 0.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f21271b = Float.MAX_VALUE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21272c = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21275f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f21276g = Float.MAX_VALUE;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f21277h = -3.4028235E38f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f21278i = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<h> f21279k = new ArrayList<>();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<i> f21280l = new ArrayList<>();

    public class a extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getAlpha();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setAlpha(f10);
        }
    }

    public class b extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getScaleX();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setScaleX(f10);
        }
    }

    public class c extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getScaleY();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setScaleY(f10);
        }
    }

    /* JADX INFO: renamed from: d1.d$d, reason: collision with other inner class name */
    public class C0208d extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getRotation();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setRotation(f10);
        }
    }

    public class e extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getRotationX();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setRotationX(f10);
        }
    }

    public class f extends j {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final float l(o oVar) {
            return ((View) oVar).getRotationY();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((View) oVar).setRotationY(f10);
        }
    }

    public static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f21281a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f21282b;
    }

    public interface h {
        void a(float f10);
    }

    public interface i {
        void h(float f10);
    }

    public static abstract class j extends k7.c {
    }

    public d(o oVar, k7.c cVar) {
        this.f21273d = oVar;
        this.f21274e = cVar;
        if (cVar == f21266o || cVar == f21267p || cVar == f21268q) {
            this.j = 0.1f;
            return;
        }
        if (cVar == f21269r) {
            this.j = 0.00390625f;
        } else if (cVar == f21264m || cVar == f21265n) {
            this.j = 0.002f;
        } else {
            this.j = 1.0f;
        }
    }

    public static d1.a b() {
        ThreadLocal<d1.a> threadLocal = d1.a.f21248i;
        if (threadLocal.get() == null) {
            threadLocal.set(new d1.a(new d1.a.d()));
        }
        return threadLocal.get();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:32:0x010e  */
    /* JADX WARN: Code duplicated, block: B:36:0x0120  */
    /* JADX WARN: Code duplicated, block: B:38:0x0126  */
    /* JADX WARN: Code duplicated, block: B:42:0x013b  */
    /* JADX WARN: Code duplicated, block: B:44:0x0141  */
    /* JADX WARN: Code duplicated, block: B:47:0x0134 A[EDGE_INSN: B:47:0x0134->B:40:0x0134 BREAK  A[LOOP:0: B:34:0x0118->B:39:0x0131], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0131 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x0144 A[SYNTHETIC] */
    @Override // d1.a.b
    public final boolean a(long j10) {
        boolean z10;
        d1.a aVarB;
        ArrayList<d1.a.b> arrayList;
        int iIndexOf;
        ArrayList<h> arrayList2;
        int size;
        long j11 = this.f21278i;
        int i10 = 0;
        if (j11 == 0) {
            this.f21278i = j10;
            c(this.f21271b);
            return false;
        }
        long j12 = j10 - j11;
        this.f21278i = j10;
        float f10 = b().f21255g;
        long j13 = f10 == 0.0f ? 2147483647L : (long) (j12 / f10);
        d1.e eVar = (d1.e) this;
        if (!eVar.u) {
            if (eVar.f21284t != Float.MAX_VALUE) {
                long j14 = j13 / 2;
                g gVarC = eVar.f21283s.c(eVar.f21271b, eVar.f21270a, j14);
                d1.f fVar = eVar.f21283s;
                fVar.f21293i = eVar.f21284t;
                eVar.f21284t = Float.MAX_VALUE;
                g gVarC2 = fVar.c(gVarC.f21281a, gVarC.f21282b, j14);
                eVar.f21271b = gVarC2.f21281a;
                eVar.f21270a = gVarC2.f21282b;
            } else {
                g gVarC3 = eVar.f21283s.c(eVar.f21271b, eVar.f21270a, j13);
                eVar.f21271b = gVarC3.f21281a;
                eVar.f21270a = gVarC3.f21282b;
            }
            float fMax = Math.max(eVar.f21271b, eVar.f21277h);
            eVar.f21271b = fMax;
            float fMin = Math.min(fMax, eVar.f21276g);
            eVar.f21271b = fMin;
            float f11 = eVar.f21270a;
            d1.f fVar2 = eVar.f21283s;
            fVar2.getClass();
            if (Math.abs(f11) >= fVar2.f21289e || Math.abs(fMin - ((float) fVar2.f21293i)) >= fVar2.f21288d) {
                z10 = false;
            } else {
                eVar.f21271b = (float) eVar.f21283s.f21293i;
                eVar.f21270a = 0.0f;
            }
            float fMin2 = Math.min(this.f21271b, this.f21276g);
            this.f21271b = fMin2;
            float fMax2 = Math.max(fMin2, this.f21277h);
            this.f21271b = fMax2;
            c(fMax2);
            if (z10) {
                this.f21275f = false;
                aVarB = b();
                aVarB.f21249a.remove(this);
                arrayList = aVarB.f21250b;
                iIndexOf = arrayList.indexOf(this);
                if (iIndexOf >= 0) {
                    arrayList.set(iIndexOf, null);
                    aVarB.f21254f = true;
                }
                this.f21278i = 0L;
                this.f21272c = false;
                while (true) {
                    arrayList2 = this.f21279k;
                    if (i10 < arrayList2.size()) {
                        break;
                    }
                    if (arrayList2.get(i10) != null) {
                        arrayList2.get(i10).a(this.f21271b);
                    }
                    i10++;
                }
                for (size = arrayList2.size() - 1; size >= 0; size--) {
                    if (arrayList2.get(size) == null) {
                        arrayList2.remove(size);
                    }
                }
            }
            return z10;
        }
        float f12 = eVar.f21284t;
        if (f12 != Float.MAX_VALUE) {
            eVar.f21283s.f21293i = f12;
            eVar.f21284t = Float.MAX_VALUE;
        }
        eVar.f21271b = (float) eVar.f21283s.f21293i;
        eVar.f21270a = 0.0f;
        eVar.u = false;
        z10 = true;
        float fMin3 = Math.min(this.f21271b, this.f21276g);
        this.f21271b = fMin3;
        float fMax3 = Math.max(fMin3, this.f21277h);
        this.f21271b = fMax3;
        c(fMax3);
        if (z10) {
            this.f21275f = false;
            aVarB = b();
            aVarB.f21249a.remove(this);
            arrayList = aVarB.f21250b;
            iIndexOf = arrayList.indexOf(this);
            if (iIndexOf >= 0) {
                arrayList.set(iIndexOf, null);
                aVarB.f21254f = true;
            }
            this.f21278i = 0L;
            this.f21272c = false;
            while (true) {
                arrayList2 = this.f21279k;
                if (i10 < arrayList2.size()) {
                    break;
                    break;
                }
                if (arrayList2.get(i10) != null) {
                    arrayList2.get(i10).a(this.f21271b);
                }
                i10++;
            }
            while (size >= 0) {
                if (arrayList2.get(size) == null) {
                    arrayList2.remove(size);
                }
            }
        }
        return z10;
    }

    public final void c(float f10) {
        ArrayList<i> arrayList;
        this.f21274e.r(this.f21273d, f10);
        int i10 = 0;
        while (true) {
            arrayList = this.f21280l;
            if (i10 >= arrayList.size()) {
                break;
            }
            if (arrayList.get(i10) != null) {
                arrayList.get(i10).h(this.f21271b);
            }
            i10++;
        }
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            if (arrayList.get(size) == null) {
                arrayList.remove(size);
            }
        }
    }
}
