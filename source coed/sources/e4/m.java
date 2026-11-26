package e4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class m extends b implements d.a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d f22091m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final long f22092n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f22093o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f22094p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public MediaFormat f22095q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public h4.a f22096r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile int f22097s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public volatile boolean f22098t;

    public m(a5.l lVar, a5.g gVar, int i10, o oVar, long j, long j10, int i11, long j11, d dVar, MediaFormat mediaFormat, int i12, int i13, h4.a aVar, boolean z10, int i14) {
        super(lVar, gVar, i10, oVar, j, j10, i11, z10, i14);
        this.f22091m = dVar;
        this.f22092n = j11;
        this.f22093o = i12;
        this.f22094p = i13;
        this.f22095q = m(mediaFormat, j11, i12, i13);
        this.f22096r = aVar;
    }

    public static MediaFormat m(MediaFormat mediaFormat, long j, int i10, int i11) {
        MediaFormat mediaFormat2 = mediaFormat;
        if (mediaFormat2 == null) {
            return null;
        }
        if (j != 0) {
            long j10 = mediaFormat2.f9405w;
            if (j10 != Long.MAX_VALUE) {
                mediaFormat2 = new MediaFormat(mediaFormat2.f9385a, mediaFormat2.f9386b, mediaFormat2.f9387c, mediaFormat2.f9388d, mediaFormat2.f9389e, mediaFormat2.f9392h, mediaFormat2.f9393i, mediaFormat2.f9395l, mediaFormat2.f9396m, mediaFormat2.f9400q, mediaFormat2.f9401r, mediaFormat2.f9404v, j10 + j, mediaFormat2.f9390f, mediaFormat2.f9391g, mediaFormat2.j, mediaFormat2.f9394k, mediaFormat2.f9402s, mediaFormat2.f9403t, mediaFormat2.u, mediaFormat2.f9398o, mediaFormat2.f9397n, mediaFormat2.f9399p);
            }
        }
        return (i10 == -1 && i11 == -1) ? mediaFormat2 : mediaFormat2.e(i10, i11);
    }

    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        a5.g gVarJ = b5.r.j(this.f22034d, this.f22097s);
        try {
            a5.e eVar = this.f22036f;
            i4.b bVar = new i4.b(eVar, gVarJ.f348b, eVar.a(gVarJ));
            if (this.f22097s == 0) {
                d dVar = this.f22091m;
                i4.e eVar2 = dVar.f22037a;
                dVar.f22039c = this;
                if (dVar.f22038b) {
                    eVar2.b();
                } else {
                    eVar2.f(dVar);
                    dVar.f22038b = true;
                }
            }
            int iG = 0;
            while (iG == 0) {
                try {
                    if (this.f22098t) {
                        break;
                    }
                    iG = this.f22091m.f22037a.g(bVar, null);
                    a1.h.f(iG != 1);
                } catch (Throwable th2) {
                    this.f22097s = (int) (bVar.f24215c - this.f22034d.f348b);
                    throw th2;
                }
            }
            this.f22097s = (int) (bVar.f24215c - this.f22034d.f348b);
            b5.r.d(this.f22036f);
        } catch (Throwable th3) {
            b5.r.d(this.f22036f);
            throw th3;
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f22098t = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f22098t;
    }

    @Override // e4.d.a
    public final void d(i4.l lVar) {
    }

    @Override // e4.c
    public final long e() {
        return this.f22097s;
    }

    @Override // e4.d.a
    public final void f(h4.a aVar) {
        this.f22096r = aVar;
    }

    @Override // i4.m
    public final void g(long j, int i10, int i11, int i12, byte[] bArr) {
        this.f22029k.g(this.f22092n + j, i10, i11, i12, bArr);
    }

    @Override // i4.m
    public final void h(MediaFormat mediaFormat) {
        this.f22095q = m(mediaFormat, this.f22092n, this.f22093o, this.f22094p);
    }

    @Override // i4.m
    public final void i(int i10, b5.m mVar) {
        this.f22029k.i(i10, mVar);
    }

    @Override // i4.m
    public final int j(i4.b bVar, int i10, boolean z10) throws InterruptedException, IOException {
        return this.f22029k.j(bVar, i10, z10);
    }

    @Override // e4.b
    public final h4.a k() {
        return this.f22096r;
    }

    @Override // e4.b
    public final MediaFormat l() {
        return this.f22095q;
    }
}
