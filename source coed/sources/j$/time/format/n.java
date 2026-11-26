package j$.time.format;

import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j$.time.temporal.q f24702a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w f24703b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f24704c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile j f24705d;

    public n(j$.time.temporal.q qVar, w wVar, c cVar) {
        this.f24702a = qVar;
        this.f24703b = wVar;
        this.f24704c = cVar;
    }

    @Override // j$.time.format.g
    public final boolean i(q qVar, StringBuilder sb2) {
        String strA;
        Long lA = qVar.a(this.f24702a);
        if (lA == null) {
            return false;
        }
        j$.time.chrono.m mVar = (j$.time.chrono.m) qVar.f24716a.l(j$.time.temporal.r.f24782b);
        if (mVar == null || mVar == j$.time.chrono.t.f24652c) {
            c cVar = this.f24704c;
            long jLongValue = lA.longValue();
            w wVar = this.f24703b;
            Locale locale = qVar.f24717b.f24677b;
            strA = cVar.f24682a.a(jLongValue, wVar);
        } else {
            c cVar2 = this.f24704c;
            long jLongValue2 = lA.longValue();
            w wVar2 = this.f24703b;
            Locale locale2 = qVar.f24717b.f24677b;
            strA = cVar2.f24682a.a(jLongValue2, wVar2);
        }
        if (strA != null) {
            sb2.append(strA);
            return true;
        }
        if (this.f24705d == null) {
            this.f24705d = new j(this.f24702a, 1, 19, v.NORMAL);
        }
        return this.f24705d.i(qVar, sb2);
    }

    public final String toString() {
        w wVar = w.FULL;
        j$.time.temporal.q qVar = this.f24702a;
        w wVar2 = this.f24703b;
        if (wVar2 == wVar) {
            return "Text(" + qVar + ")";
        }
        return "Text(" + qVar + "," + wVar2 + ")";
    }
}
