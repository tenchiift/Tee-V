package t5;

import d7.j0;
import d7.x;
import java.util.Arrays;
import l5.m;
import l5.n;
import l5.o;
import l5.p;
import l5.u;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: loaded from: classes.dex */
public final class b extends h {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public p f34198n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public a f34199o;

    public static final class a implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public p f34200a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public p.a f34201b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f34202c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f34203d;

        @Override // t5.f
        public final long a(l5.i iVar) {
            long j = this.f34203d;
            if (j < 0) {
                return -1L;
            }
            long j10 = -(j + 2);
            this.f34203d = -1L;
            return j10;
        }

        @Override // t5.f
        public final u b() {
            d7.a.d(this.f34202c != -1);
            return new o(this.f34200a, this.f34202c);
        }

        @Override // t5.f
        public final void c(long j) {
            long[] jArr = this.f34201b.f27353a;
            this.f34203d = jArr[j0.f(jArr, j, true)];
        }
    }

    @Override // t5.h
    public final long b(x xVar) {
        byte[] bArr = xVar.f21581a;
        if (bArr[0] != -1) {
            return -1L;
        }
        int i10 = (bArr[2] & 255) >> 4;
        if (i10 == 6 || i10 == 7) {
            xVar.B(4);
            xVar.w();
        }
        int iB = m.b(i10, xVar);
        xVar.A(0);
        return iB;
    }

    @Override // t5.h
    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    public final boolean c(x xVar, long j, h.a aVar) {
        byte[] bArr = xVar.f21581a;
        p pVar = this.f34198n;
        if (pVar == null) {
            p pVar2 = new p(bArr, 17);
            this.f34198n = pVar2;
            aVar.f34233a = pVar2.d(Arrays.copyOfRange(bArr, 9, xVar.f21583c), null);
            return true;
        }
        byte b10 = bArr[0];
        if ((b10 & 127) != 3) {
            if (b10 != -1) {
                return true;
            }
            a aVar2 = this.f34199o;
            if (aVar2 != null) {
                aVar2.f34202c = j;
                aVar.f34234b = aVar2;
            }
            aVar.f34233a.getClass();
            return false;
        }
        p.a aVarB = n.b(xVar);
        p pVar3 = new p(pVar.f27342a, pVar.f27343b, pVar.f27344c, pVar.f27345d, pVar.f27346e, pVar.f27348g, pVar.f27349h, pVar.j, aVarB, pVar.f27352l);
        this.f34198n = pVar3;
        a aVar3 = new a();
        aVar3.f34200a = pVar3;
        aVar3.f34201b = aVarB;
        aVar3.f34202c = -1L;
        aVar3.f34203d = -1L;
        this.f34199o = aVar3;
        return true;
    }

    @Override // t5.h
    public final void d(boolean z10) {
        super.d(z10);
        if (z10) {
            this.f34198n = null;
            this.f34199o = null;
        }
    }
}
