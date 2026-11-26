package o6;

import d7.j0;
import d7.x;
import l5.j;
import l5.w;
import n6.f;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f29653a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public w f29655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f29656d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f29658f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f29659g;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.w f29654b = new d7.w();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f29657e = -9223372036854775807L;

    public b(f fVar) {
        this.f29653a = fVar;
    }

    @Override // o6.d
    public final void a(j jVar, int i10) {
        w wVarB = jVar.b(i10, 1);
        this.f29655c = wVarB;
        wVarB.b(this.f29653a.f28868c);
    }

    @Override // o6.d
    public final void b(long j, long j10) {
        this.f29657e = j;
        this.f29659g = j10;
    }

    @Override // o6.d
    public final void c(x xVar, long j, int i10, boolean z10) {
        int iQ = xVar.q() & 3;
        int iQ2 = xVar.q() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        long jK = this.f29659g + j0.K(j - this.f29657e, 1000000L, this.f29653a.f28867b);
        if (iQ != 0) {
            if (iQ == 1 || iQ == 2) {
                int i11 = this.f29656d;
                if (i11 > 0) {
                    this.f29655c.d(this.f29658f, 1, i11, 0, null);
                    this.f29656d = 0;
                }
            } else if (iQ != 3) {
                throw new IllegalArgumentException(String.valueOf(iQ));
            }
            int iA = xVar.a();
            w wVar = this.f29655c;
            wVar.getClass();
            wVar.a(iA, xVar);
            int i12 = this.f29656d + iA;
            this.f29656d = i12;
            this.f29658f = jK;
            if (z10 && iQ == 3) {
                this.f29655c.d(jK, 1, i12, 0, null);
                this.f29656d = 0;
                return;
            }
            return;
        }
        int i13 = this.f29656d;
        if (i13 > 0) {
            this.f29655c.d(this.f29658f, 1, i13, 0, null);
            this.f29656d = 0;
        }
        if (iQ2 == 1) {
            int iA2 = xVar.a();
            w wVar2 = this.f29655c;
            wVar2.getClass();
            wVar2.a(iA2, xVar);
            this.f29655c.d(jK, 1, iA2, 0, null);
            return;
        }
        byte[] bArr = xVar.f21581a;
        d7.w wVar3 = this.f29654b;
        wVar3.getClass();
        wVar3.i(bArr.length, bArr);
        wVar3.m(2);
        long j10 = jK;
        for (int i14 = 0; i14 < iQ2; i14++) {
            e5.b.a aVarB = e5.b.b(wVar3);
            int i15 = aVarB.f22163d;
            w wVar4 = this.f29655c;
            wVar4.getClass();
            wVar4.a(i15, xVar);
            w wVar5 = this.f29655c;
            int i16 = j0.f21513a;
            wVar5.d(j10, 1, aVarB.f22163d, 0, null);
            j10 += ((long) (aVarB.f22164e / aVarB.f22161b)) * 1000000;
            wVar3.m(i15);
        }
    }

    @Override // o6.d
    public final void d(long j) {
        d7.a.d(this.f29657e == -9223372036854775807L);
        this.f29657e = j;
    }
}
