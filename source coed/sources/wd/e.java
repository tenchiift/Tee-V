package wd;

import java.io.IOException;
import vd.i0;
import vd.n;

/* JADX INFO: loaded from: classes3.dex */
public final class e extends n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f36290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f36291b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f36292c;

    public e(i0 i0Var, long j, boolean z10) {
        super(i0Var);
        this.f36290a = j;
        this.f36291b = z10;
    }

    @Override // vd.n, vd.i0
    public final long read(vd.e eVar, long j) throws IOException {
        long j10 = this.f36292c;
        long j11 = this.f36290a;
        if (j10 > j11) {
            j = 0;
        } else if (this.f36291b) {
            long j12 = j11 - j10;
            if (j12 == 0) {
                return -1L;
            }
            j = Math.min(j, j12);
        }
        long j13 = super.read(eVar, j);
        if (j13 != -1) {
            this.f36292c += j13;
        }
        long j14 = this.f36292c;
        if ((j14 >= j11 || j13 != -1) && j14 <= j11) {
            return j13;
        }
        if (j13 > 0 && j14 > j11) {
            long j15 = eVar.f35400b - (j14 - j11);
            vd.e eVar2 = new vd.e();
            eVar2.O(eVar);
            eVar.write(eVar2, j15);
            eVar2.a();
        }
        StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("expected ", j11, " bytes but got ");
        sbD.append(this.f36292c);
        throw new IOException(sbD.toString());
    }
}
