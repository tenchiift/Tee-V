package e4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class r extends c implements d.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d f22118g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MediaFormat f22119h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public h4.a f22120i;
    public i4.l j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile int f22121k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public volatile boolean f22122l;

    public r(a5.l lVar, a5.g gVar, int i10, o oVar, d dVar, int i11) {
        super(lVar, gVar, 2, i10, oVar, i11);
        this.f22118g = dVar;
    }

    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        a5.g gVarJ = b5.r.j(this.f22034d, this.f22121k);
        try {
            a5.e eVar = this.f22036f;
            i4.b bVar = new i4.b(eVar, gVarJ.f348b, eVar.a(gVarJ));
            if (this.f22121k == 0) {
                d dVar = this.f22118g;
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
                    if (this.f22122l) {
                        break;
                    }
                    iG = this.f22118g.f22037a.g(bVar, null);
                    a1.h.f(iG != 1);
                } catch (Throwable th2) {
                    this.f22121k = (int) (bVar.f24215c - this.f22034d.f348b);
                    throw th2;
                }
            }
            this.f22121k = (int) (bVar.f24215c - this.f22034d.f348b);
            b5.r.d(this.f22036f);
        } catch (Throwable th3) {
            b5.r.d(this.f22036f);
            throw th3;
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f22122l = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f22122l;
    }

    @Override // e4.d.a
    public final void d(i4.l lVar) {
        this.j = lVar;
    }

    @Override // e4.c
    public final long e() {
        return this.f22121k;
    }

    @Override // e4.d.a
    public final void f(h4.a aVar) {
        this.f22120i = aVar;
    }

    @Override // i4.m
    public final void g(long j, int i10, int i11, int i12, byte[] bArr) {
        throw new IllegalStateException("Unexpected sample data in initialization chunk");
    }

    @Override // i4.m
    public final void h(MediaFormat mediaFormat) {
        this.f22119h = mediaFormat;
    }

    @Override // i4.m
    public final void i(int i10, b5.m mVar) {
        throw new IllegalStateException("Unexpected sample data in initialization chunk");
    }

    @Override // i4.m
    public final int j(i4.b bVar, int i10, boolean z10) throws InterruptedException, IOException {
        throw new IllegalStateException("Unexpected sample data in initialization chunk");
    }
}
