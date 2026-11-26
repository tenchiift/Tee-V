package j$.time.format;

import j$.time.Instant;
import j$.time.ZoneId;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements j$.time.temporal.n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j$.time.chrono.b f24712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Instant f24713b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ j$.time.chrono.m f24714c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ZoneId f24715d;

    public p(j$.time.chrono.b bVar, Instant instant, j$.time.chrono.m mVar, ZoneId zoneId) {
        this.f24712a = bVar;
        this.f24713b = instant;
        this.f24714c = mVar;
        this.f24715d = zoneId;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        j$.time.chrono.b bVar = this.f24712a;
        return (bVar == null || !qVar.isDateBased()) ? this.f24713b.e(qVar) : bVar.e(qVar);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ int i(j$.time.temporal.q qVar) {
        return j$.time.temporal.r.a(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        j$.time.chrono.b bVar = this.f24712a;
        return (bVar == null || !qVar.isDateBased()) ? j$.time.temporal.r.d(this.f24713b, qVar) : bVar.k(qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(b bVar) {
        if (bVar == j$.time.temporal.r.f24782b) {
            return this.f24714c;
        }
        if (bVar == j$.time.temporal.r.f24781a) {
            return this.f24715d;
        }
        return bVar == j$.time.temporal.r.f24783c ? this.f24713b.l(bVar) : bVar.a(this);
    }

    public final String toString() {
        String str;
        String str2 = "";
        j$.time.chrono.m mVar = this.f24714c;
        if (mVar != null) {
            str = " with chronology " + mVar;
        } else {
            str = "";
        }
        ZoneId zoneId = this.f24715d;
        if (zoneId != null) {
            str2 = " with zone " + zoneId;
        }
        return this.f24713b + str + str2;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        j$.time.chrono.b bVar = this.f24712a;
        return (bVar == null || !qVar.isDateBased()) ? this.f24713b.w(qVar) : bVar.w(qVar);
    }
}
