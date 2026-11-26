package e5;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.ShortBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f22165b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f22166c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f22167d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g.a f22168e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public g.a f22169f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public g.a f22170g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g.a f22171h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f22172i;
    public a0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ByteBuffer f22173k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ShortBuffer f22174l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ByteBuffer f22175m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f22176n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f22177o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f22178p;

    @Override // e5.g
    public final ByteBuffer a() {
        a0 a0Var = this.j;
        if (a0Var != null) {
            int i10 = a0Var.f22135b;
            int i11 = a0Var.f22145m * i10 * 2;
            if (i11 > 0) {
                if (this.f22173k.capacity() < i11) {
                    ByteBuffer byteBufferOrder = ByteBuffer.allocateDirect(i11).order(ByteOrder.nativeOrder());
                    this.f22173k = byteBufferOrder;
                    this.f22174l = byteBufferOrder.asShortBuffer();
                } else {
                    this.f22173k.clear();
                    this.f22174l.clear();
                }
                ShortBuffer shortBuffer = this.f22174l;
                int iMin = Math.min(shortBuffer.remaining() / i10, a0Var.f22145m);
                int i12 = iMin * i10;
                shortBuffer.put(a0Var.f22144l, 0, i12);
                int i13 = a0Var.f22145m - iMin;
                a0Var.f22145m = i13;
                short[] sArr = a0Var.f22144l;
                System.arraycopy(sArr, i12, sArr, 0, i13 * i10);
                this.f22177o += (long) i11;
                this.f22173k.limit(i11);
                this.f22175m = this.f22173k;
            }
        }
        ByteBuffer byteBuffer = this.f22175m;
        this.f22175m = g.f22196a;
        return byteBuffer;
    }

    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        if (byteBuffer.hasRemaining()) {
            a0 a0Var = this.j;
            a0Var.getClass();
            ShortBuffer shortBufferAsShortBuffer = byteBuffer.asShortBuffer();
            int iRemaining = byteBuffer.remaining();
            this.f22176n += (long) iRemaining;
            int iRemaining2 = shortBufferAsShortBuffer.remaining();
            int i10 = a0Var.f22135b;
            int i11 = iRemaining2 / i10;
            short[] sArrC = a0Var.c(a0Var.j, a0Var.f22143k, i11);
            a0Var.j = sArrC;
            shortBufferAsShortBuffer.get(sArrC, a0Var.f22143k * i10, ((i11 * i10) * 2) / 2);
            a0Var.f22143k += i11;
            a0Var.f();
            byteBuffer.position(byteBuffer.position() + iRemaining);
        }
    }

    @Override // e5.g
    public final g.a c(g.a aVar) throws g.b {
        if (aVar.f22200c != 2) {
            throw new g.b(aVar);
        }
        int i10 = this.f22165b;
        if (i10 == -1) {
            i10 = aVar.f22198a;
        }
        this.f22168e = aVar;
        g.a aVar2 = new g.a(i10, aVar.f22199b, 2);
        this.f22169f = aVar2;
        this.f22172i = true;
        return aVar2;
    }

    @Override // e5.g
    public final void d() {
        a0 a0Var = this.j;
        if (a0Var != null) {
            int i10 = a0Var.f22143k;
            float f10 = a0Var.f22136c;
            float f11 = a0Var.f22137d;
            int i11 = a0Var.f22145m + ((int) ((((i10 / (f10 / f11)) + a0Var.f22147o) / (a0Var.f22138e * f11)) + 0.5f));
            short[] sArr = a0Var.j;
            int i12 = a0Var.f22141h * 2;
            a0Var.j = a0Var.c(sArr, i10, i12 + i10);
            int i13 = 0;
            while (true) {
                int i14 = a0Var.f22135b;
                if (i13 >= i12 * i14) {
                    break;
                }
                a0Var.j[(i14 * i10) + i13] = 0;
                i13++;
            }
            a0Var.f22143k = i12 + a0Var.f22143k;
            a0Var.f();
            if (a0Var.f22145m > i11) {
                a0Var.f22145m = i11;
            }
            a0Var.f22143k = 0;
            a0Var.f22150r = 0;
            a0Var.f22147o = 0;
        }
        this.f22178p = true;
    }

    @Override // e5.g
    public final void flush() {
        if (isActive()) {
            g.a aVar = this.f22168e;
            this.f22170g = aVar;
            g.a aVar2 = this.f22169f;
            this.f22171h = aVar2;
            if (this.f22172i) {
                this.j = new a0(aVar.f22198a, aVar.f22199b, this.f22166c, this.f22167d, aVar2.f22198a);
            } else {
                a0 a0Var = this.j;
                if (a0Var != null) {
                    a0Var.f22143k = 0;
                    a0Var.f22145m = 0;
                    a0Var.f22147o = 0;
                    a0Var.f22148p = 0;
                    a0Var.f22149q = 0;
                    a0Var.f22150r = 0;
                    a0Var.f22151s = 0;
                    a0Var.f22152t = 0;
                    a0Var.u = 0;
                    a0Var.f22153v = 0;
                }
            }
        }
        this.f22175m = g.f22196a;
        this.f22176n = 0L;
        this.f22177o = 0L;
        this.f22178p = false;
    }

    @Override // e5.g
    public final boolean isActive() {
        if (this.f22169f.f22198a != -1) {
            return Math.abs(this.f22166c - 1.0f) >= 1.0E-4f || Math.abs(this.f22167d - 1.0f) >= 1.0E-4f || this.f22169f.f22198a != this.f22168e.f22198a;
        }
        return false;
    }

    @Override // e5.g
    public final boolean isEnded() {
        if (!this.f22178p) {
            return false;
        }
        a0 a0Var = this.j;
        return a0Var == null || (a0Var.f22145m * a0Var.f22135b) * 2 == 0;
    }

    @Override // e5.g
    public final void reset() {
        this.f22166c = 1.0f;
        this.f22167d = 1.0f;
        g.a aVar = g.a.f22197e;
        this.f22168e = aVar;
        this.f22169f = aVar;
        this.f22170g = aVar;
        this.f22171h = aVar;
        ByteBuffer byteBuffer = g.f22196a;
        this.f22173k = byteBuffer;
        this.f22174l = byteBuffer.asShortBuffer();
        this.f22175m = byteBuffer;
        this.f22165b = -1;
        this.f22172i = false;
        this.j = null;
        this.f22176n = 0L;
        this.f22177o = 0L;
        this.f22178p = false;
    }
}
