package v5;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public final class o implements j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l5.w f35257b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35258c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35260e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35261f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.x f35256a = new d7.x(10);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f35259d = -9223372036854775807L;

    @Override // v5.j
    public final void b() {
        this.f35258c = false;
        this.f35259d = -9223372036854775807L;
    }

    @Override // v5.j
    public final void c(d7.x xVar) {
        d7.a.e(this.f35257b);
        if (this.f35258c) {
            int iA = xVar.a();
            int i10 = this.f35261f;
            if (i10 < 10) {
                int iMin = Math.min(iA, 10 - i10);
                byte[] bArr = xVar.f21581a;
                int i11 = xVar.f21582b;
                d7.x xVar2 = this.f35256a;
                System.arraycopy(bArr, i11, xVar2.f21581a, this.f35261f, iMin);
                if (this.f35261f + iMin == 10) {
                    xVar2.A(0);
                    if (73 != xVar2.q() || 68 != xVar2.q() || 51 != xVar2.q()) {
                        d7.p.f("Id3Reader", "Discarding invalid ID3 tag");
                        this.f35258c = false;
                        return;
                    } else {
                        xVar2.B(3);
                        this.f35260e = xVar2.p() + 10;
                    }
                }
            }
            int iMin2 = Math.min(iA, this.f35260e - this.f35261f);
            this.f35257b.a(iMin2, xVar);
            this.f35261f += iMin2;
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 5);
        this.f35257b = wVarB;
        Format.b bVar = new Format.b();
        cVar.b();
        bVar.f9439a = cVar.f35087e;
        bVar.f9448k = "application/id3";
        wVarB.b(new Format(bVar));
    }

    @Override // v5.j
    public final void e() {
        int i10;
        d7.a.e(this.f35257b);
        if (this.f35258c && (i10 = this.f35260e) != 0 && this.f35261f == i10) {
            long j = this.f35259d;
            if (j != -9223372036854775807L) {
                this.f35257b.d(j, 1, i10, 0, null);
            }
            this.f35258c = false;
        }
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if ((i10 & 4) == 0) {
            return;
        }
        this.f35258c = true;
        if (j != -9223372036854775807L) {
            this.f35259d = j;
        }
        this.f35260e = 0;
        this.f35261f = 0;
    }
}
