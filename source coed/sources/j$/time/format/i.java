package j$.time.format;

import j$.time.ZoneId;
import j$.time.x;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24688a;

    public /* synthetic */ i(int i10) {
        this.f24688a = i10;
    }

    @Override // j$.time.format.g
    public final boolean i(q qVar, StringBuilder sb2) {
        switch (this.f24688a) {
            case 0:
                Long lA = qVar.a(j$.time.temporal.a.INSTANT_SECONDS);
                j$.time.temporal.n nVar = qVar.f24716a;
                j$.time.temporal.a aVar = j$.time.temporal.a.NANO_OF_SECOND;
                Long lValueOf = nVar.e(aVar) ? Long.valueOf(nVar.w(aVar)) : null;
                int i10 = 0;
                if (lA == null) {
                    return false;
                }
                long jLongValue = lA.longValue();
                int iA = aVar.f24763b.a(lValueOf != null ? lValueOf.longValue() : 0L, aVar);
                if (jLongValue >= -62167219200L) {
                    long j = jLongValue - 253402300800L;
                    long jA = j$.com.android.tools.r8.a.A(j, 315569520000L) + 1;
                    j$.time.h hVarG = j$.time.h.G(j$.com.android.tools.r8.a.z(j, 315569520000L) - 62167219200L, 0, x.f24801f);
                    if (jA > 0) {
                        sb2.append('+');
                        sb2.append(jA);
                    }
                    sb2.append(hVarG);
                    if (hVarG.f24728b.f24737c == 0) {
                        sb2.append(":00");
                    }
                } else {
                    long j10 = jLongValue + 62167219200L;
                    long j11 = j10 / 315569520000L;
                    long j12 = j10 % 315569520000L;
                    j$.time.h hVarG2 = j$.time.h.G(j12 - 62167219200L, 0, x.f24801f);
                    int length = sb2.length();
                    sb2.append(hVarG2);
                    if (hVarG2.f24728b.f24737c == 0) {
                        sb2.append(":00");
                    }
                    if (j11 < 0) {
                        if (hVarG2.f24727a.f24672a == -10000) {
                            sb2.replace(length, length + 2, Long.toString(j11 - 1));
                        } else if (j12 == 0) {
                            sb2.insert(length, j11);
                        } else {
                            sb2.insert(length + 1, Math.abs(j11));
                        }
                    }
                }
                if (iA > 0) {
                    sb2.append('.');
                    int i11 = 100000000;
                    while (true) {
                        if (iA <= 0 && i10 % 3 == 0 && i10 >= -2) {
                            break;
                        }
                        int i12 = iA / i11;
                        sb2.append((char) (i12 + 48));
                        iA -= i12 * i11;
                        i11 /= 10;
                        i10++;
                    }
                }
                sb2.append('Z');
                return true;
            default:
                b bVar = o.f24706f;
                j$.time.temporal.n nVar2 = qVar.f24716a;
                Object objL = nVar2.l(bVar);
                if (objL == null && qVar.f24718c == 0) {
                    throw new j$.time.a("Unable to extract " + bVar + " from temporal " + nVar2);
                }
                ZoneId zoneId = (ZoneId) objL;
                if (zoneId == null) {
                    return false;
                }
                sb2.append(zoneId.h());
                return true;
        }
    }

    public final String toString() {
        switch (this.f24688a) {
            case 0:
                return "Instant()";
            default:
                return "ZoneRegionId()";
        }
    }
}
