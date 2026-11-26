package k6;

import d7.h0;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f26284a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26285b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f26286c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f26287d;

    public i(String str, long j, long j10) {
        this.f26286c = str == null ? "" : str;
        this.f26284a = j;
        this.f26285b = j10;
    }

    public final i a(i iVar, String str) {
        i iVar2;
        String strC = h0.c(str, this.f26286c);
        if (iVar != null) {
            long j = iVar.f26285b;
            if (strC.equals(h0.c(str, iVar.f26286c))) {
                long j10 = this.f26285b;
                if (j10 != -1) {
                    long j11 = this.f26284a;
                    iVar2 = null;
                    if (j11 + j10 == iVar.f26284a) {
                        return new i(strC, j11, j != -1 ? j10 + j : -1L);
                    }
                } else {
                    iVar2 = null;
                }
                if (j == -1) {
                    return iVar2;
                }
                long j12 = iVar.f26284a;
                if (j12 + j == this.f26284a) {
                    return new i(strC, j12, j10 != -1 ? j + j10 : -1L);
                }
                return iVar2;
            }
        }
        return null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && i.class == obj.getClass()) {
            i iVar = (i) obj;
            if (this.f26284a == iVar.f26284a && this.f26285b == iVar.f26285b && this.f26286c.equals(iVar.f26286c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f26287d == 0) {
            this.f26287d = this.f26286c.hashCode() + ((((527 + ((int) this.f26284a)) * 31) + ((int) this.f26285b)) * 31);
        }
        return this.f26287d;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("RangedUri(referenceUri=");
        sb2.append(this.f26286c);
        sb2.append(", start=");
        sb2.append(this.f26284a);
        sb2.append(", length=");
        return a0.g.d(sb2, this.f26285b, ")");
    }
}
