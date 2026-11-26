package o6;

import c5.c1;
import d7.j0;
import d7.p;
import d7.t;
import d7.x;
import java.util.Locale;
import l5.j;
import l5.w;
import n6.f;

/* JADX INFO: loaded from: classes.dex */
public final class c implements d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f29662c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public w f29663d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f29664e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f29667h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f29668i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f29661b = new x(t.f21552a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f29660a = new x();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f29665f = -9223372036854775807L;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f29666g = -1;

    public c(f fVar) {
        this.f29662c = fVar;
    }

    @Override // o6.d
    public final void a(j jVar, int i10) {
        w wVarB = jVar.b(i10, 2);
        this.f29663d = wVarB;
        int i11 = j0.f21513a;
        wVarB.b(this.f29662c.f28868c);
    }

    @Override // o6.d
    public final void b(long j, long j10) {
        this.f29665f = j;
        this.f29667h = 0;
        this.f29668i = j10;
    }

    @Override // o6.d
    public final void c(x xVar, long j, int i10, boolean z10) throws c1 {
        try {
            int i11 = xVar.f21581a[0] & 31;
            d7.a.e(this.f29663d);
            if (i11 > 0 && i11 < 24) {
                int iA = xVar.a();
                this.f29667h = e() + this.f29667h;
                this.f29663d.a(iA, xVar);
                this.f29667h += iA;
                this.f29664e = (xVar.f21581a[0] & 31) != 5 ? 0 : 1;
            } else if (i11 == 24) {
                xVar.q();
                while (xVar.a() > 4) {
                    int iV = xVar.v();
                    this.f29667h = e() + this.f29667h;
                    this.f29663d.a(iV, xVar);
                    this.f29667h += iV;
                }
                this.f29664e = 0;
            } else {
                if (i11 != 28) {
                    throw c1.b(null, String.format("RTP H264 packetization mode [%d] not supported.", Integer.valueOf(i11)));
                }
                byte[] bArr = xVar.f21581a;
                byte b10 = bArr[0];
                byte b11 = bArr[1];
                int i12 = (b10 & 224) | (b11 & 31);
                boolean z11 = (b11 & 128) > 0;
                boolean z12 = (b11 & 64) > 0;
                x xVar2 = this.f29660a;
                if (z11) {
                    this.f29667h = e() + this.f29667h;
                    byte[] bArr2 = xVar.f21581a;
                    bArr2[1] = (byte) i12;
                    xVar2.getClass();
                    xVar2.y(bArr2.length, bArr2);
                    xVar2.A(1);
                } else {
                    int i13 = (this.f29666g + 1) % 65535;
                    if (i10 != i13) {
                        int i14 = j0.f21513a;
                        Locale locale = Locale.US;
                        p.f("RtpH264Reader", androidx.mediarouter.media.x.c("Received RTP packet with unexpected sequence number. Expected: ", i13, "; received: ", i10, ". Dropping packet."));
                    } else {
                        xVar2.getClass();
                        xVar2.y(bArr.length, bArr);
                        xVar2.A(2);
                    }
                }
                int iA2 = xVar2.a();
                this.f29663d.a(iA2, xVar2);
                this.f29667h += iA2;
                if (z12) {
                    this.f29664e = (i12 & 31) != 5 ? 0 : 1;
                }
            }
            if (z10) {
                if (this.f29665f == -9223372036854775807L) {
                    this.f29665f = j;
                }
                this.f29663d.d(this.f29668i + j0.K(j - this.f29665f, 1000000L, 90000L), this.f29664e, this.f29667h, 0, null);
                this.f29667h = 0;
            }
            this.f29666g = i10;
        } catch (IndexOutOfBoundsException e10) {
            throw c1.b(e10, null);
        }
    }

    @Override // o6.d
    public final void d(long j) {
    }

    public final int e() {
        x xVar = this.f29661b;
        xVar.A(0);
        int iA = xVar.a();
        w wVar = this.f29663d;
        wVar.getClass();
        wVar.a(iA, xVar);
        return iA;
    }
}
