package n4;

import com.google.android.exoplayer.MediaFormat;

/* JADX INFO: loaded from: classes.dex */
public final class j extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b5.m f28729b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b5.j f28730c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f28731d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28732e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f28733f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f28734g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f28735h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f28736i;
    public long j;

    public j(i4.m mVar) {
        super(mVar);
        this.f28731d = 0;
        b5.m mVar2 = new b5.m(4);
        this.f28729b = mVar2;
        mVar2.f4523a[0] = -1;
        this.f28730c = new b5.j();
    }

    @Override // n4.e
    public final void a(b5.m mVar) {
        while (mVar.a() > 0) {
            int i10 = this.f28731d;
            b5.m mVar2 = this.f28729b;
            if (i10 == 0) {
                byte[] bArr = mVar.f4523a;
                int i11 = mVar.f4524b;
                int i12 = mVar.f4525c;
                while (true) {
                    if (i11 >= i12) {
                        mVar.w(i12);
                        break;
                    }
                    byte b10 = bArr[i11];
                    boolean z10 = (b10 & 255) == 255;
                    boolean z11 = this.f28734g && (b10 & 224) == 224;
                    this.f28734g = z10;
                    if (z11) {
                        mVar.w(i11 + 1);
                        this.f28734g = false;
                        mVar2.f4523a[1] = bArr[i11];
                        this.f28732e = 2;
                        this.f28731d = 1;
                        break;
                    }
                    i11++;
                }
            } else {
                i4.m mVar3 = this.f28644a;
                if (i10 == 1) {
                    int iMin = Math.min(mVar.a(), 4 - this.f28732e);
                    mVar.c(this.f28732e, mVar2.f4523a, iMin);
                    int i13 = this.f28732e + iMin;
                    this.f28732e = i13;
                    if (i13 >= 4) {
                        mVar2.w(0);
                        int iE = mVar2.e();
                        b5.j jVar = this.f28730c;
                        if (b5.j.b(iE, jVar)) {
                            this.f28736i = jVar.f4498c;
                            if (!this.f28733f) {
                                long j = ((long) jVar.f4502g) * 1000000;
                                int i14 = jVar.f4499d;
                                this.f28735h = j / ((long) i14);
                                mVar3.h(MediaFormat.f(null, jVar.f4497b, -1, 4096, -1L, jVar.f4500e, i14, null, null, -1));
                                this.f28733f = true;
                            }
                            mVar2.w(0);
                            mVar3.i(4, mVar2);
                            this.f28731d = 2;
                        } else {
                            this.f28732e = 0;
                            this.f28731d = 1;
                        }
                    }
                } else if (i10 == 2) {
                    int iMin2 = Math.min(mVar.a(), this.f28736i - this.f28732e);
                    mVar3.i(iMin2, mVar);
                    int i15 = this.f28732e + iMin2;
                    this.f28732e = i15;
                    int i16 = this.f28736i;
                    if (i15 >= i16) {
                        this.f28644a.g(this.j, 1, i16, 0, null);
                        this.j += this.f28735h;
                        this.f28732e = 0;
                        this.f28731d = 0;
                    }
                }
            }
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        this.j = j;
    }

    @Override // n4.e
    public final void d() {
        this.f28731d = 0;
        this.f28732e = 0;
        this.f28734g = false;
    }
}
