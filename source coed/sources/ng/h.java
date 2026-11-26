package ng;

import androidx.appcompat.app.t;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.Serializable;
import vh.c0;

/* JADX INFO: loaded from: classes4.dex */
public final class h implements Serializable, Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f29064a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f29065b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f29066c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f29067d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f29068e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f29069f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f29070g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f29071h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f29072i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public transient fg.c f29073k;

    public h(int i10, String str, int i11, String str2) {
        this.f29065b = str;
        this.f29066c = i10;
        this.f29067d = i11;
        this.f29064a = str2;
    }

    public h(fg.c cVar) {
        this.f29065b = cVar.f22868a;
        this.f29066c = (int) (cVar.f22874g / 1000);
        this.f29067d = (int) (cVar.f22875h / 1000);
        this.f29064a = cVar.f22876i;
        this.f29068e = cVar.i();
        this.f29071h = cVar.j;
        this.f29072i = cVar.f22877k;
        this.j = cVar.f22878l;
        this.f29073k = cVar;
        a4.b.e(this);
    }

    public final fg.c A() {
        fg.c cVar = this.f29073k;
        if (cVar != null) {
            return cVar;
        }
        fg.c cVar2 = new fg.c(((long) this.f29066c) * 1000, 1000 * ((long) this.f29067d), this.f29064a);
        cVar2.f22868a = k();
        cVar2.j = this.f29071h;
        cVar2.f22877k = this.f29072i;
        cVar2.f22878l = this.j;
        return cVar2;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return c0.d(this, obj);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x003a  */
    public final boolean equals(Object obj) {
        String str;
        if (this == obj) {
            return true;
        }
        if (obj != null && h.class == obj.getClass()) {
            h hVar = (h) obj;
            if (u() != hVar.u()) {
                return false;
            }
            int i10 = this.f29070g;
            int i11 = hVar.f29070g;
            if (i10 != i11) {
                boolean z10 = (i10 == 6 || i10 == 0) ? false : true;
                boolean z11 = (i11 == 6 || i11 == 0) ? false : true;
                if (!z10 && !z11) {
                    if (this.f29065b.equalsIgnoreCase(hVar.f29065b)) {
                        return true;
                    }
                }
            } else if (this.f29065b.equalsIgnoreCase(hVar.f29065b) && this.f29071h == hVar.f29071h && this.f29072i == hVar.f29072i && (((str = this.j) != null || hVar.j == null) && ((str == null || str.equals(hVar.j)) && q() == hVar.q()))) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = this.f29070g * 31;
        String str = this.f29065b;
        return i10 + (str == null ? 0 : str.hashCode());
    }

    public final String k() {
        String str = this.f29069f;
        return str == null ? this.f29065b : str;
    }

    public final long p() {
        return v() - u();
    }

    public final int q() {
        return this.f29067d - this.f29066c;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0029  */
    /* JADX WARN: Code duplicated, block: B:14:0x002d  */
    /* JADX WARN: Code duplicated, block: B:16:0x0043  */
    /* JADX WARN: Code duplicated, block: B:18:0x0047  */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x005b, code lost:
    
        if (r4.f29065b.contains("" + r4.j) != false) goto L22;
     */
    /* JADX WARN: Instruction removed from duplicated block: B:14:0x002d, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:18:0x0047, please report this as an issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.String r() {
        /*
            r4 = this;
            boolean r0 = jg.d.f25667a
            if (r0 == 0) goto L9
            java.lang.String r0 = jg.d.a()
            return r0
        L9:
            java.lang.String r0 = r4.f29069f
            if (r0 != 0) goto L64
            int r0 = r4.f29071h
            java.lang.String r1 = ""
            if (r0 == 0) goto L29
            java.lang.String r0 = r4.f29065b
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            r2.<init>(r1)
            int r3 = r4.f29071h
            r2.append(r3)
            java.lang.String r2 = r2.toString()
            boolean r0 = r0.contains(r2)
            if (r0 == 0) goto L5e
        L29:
            int r0 = r4.f29072i
            if (r0 == 0) goto L43
            java.lang.String r0 = r4.f29065b
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            r2.<init>(r1)
            int r3 = r4.f29072i
            r2.append(r3)
            java.lang.String r2 = r2.toString()
            boolean r0 = r0.contains(r2)
            if (r0 == 0) goto L5e
        L43:
            java.lang.String r0 = r4.j
            if (r0 == 0) goto L61
            java.lang.String r0 = r4.f29065b
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            r2.<init>(r1)
            java.lang.String r1 = r4.j
            r2.append(r1)
            java.lang.String r1 = r2.toString()
            boolean r0 = r0.contains(r1)
            if (r0 == 0) goto L5e
            goto L61
        L5e:
            java.lang.String r0 = r4.f29065b
            goto L64
        L61:
            java.lang.String r0 = r4.f29065b
            return r0
        L64:
            java.lang.String r1 = r4.j
            if (r1 == 0) goto L77
            java.lang.String r1 = " — "
            java.lang.StringBuilder r0 = androidx.appcompat.app.t.f(r0, r1)
            java.lang.String r1 = r4.j
            r0.append(r1)
            java.lang.String r0 = r0.toString()
        L77:
            int r1 = r4.f29071h
            java.lang.String r2 = "  №"
            if (r1 <= 0) goto L99
            int r3 = r4.f29072i
            if (r3 <= 0) goto L99
            java.lang.StringBuilder r0 = androidx.appcompat.app.t.f(r0, r2)
            int r1 = r4.f29071h
            r0.append(r1)
            java.lang.String r1 = "."
            r0.append(r1)
            int r1 = r4.f29072i
            r0.append(r1)
            java.lang.String r0 = r0.toString()
            return r0
        L99:
            if (r1 <= 0) goto La9
            java.lang.StringBuilder r0 = androidx.appcompat.app.t.f(r0, r2)
            int r1 = r4.f29071h
            r0.append(r1)
            java.lang.String r0 = r0.toString()
            return r0
        La9:
            int r1 = r4.f29072i
            if (r1 <= 0) goto Lba
            java.lang.StringBuilder r0 = androidx.appcompat.app.t.f(r0, r2)
            int r1 = r4.f29072i
            r0.append(r1)
            java.lang.String r0 = r0.toString()
        Lba:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: ng.h.r():java.lang.String");
    }

    public final String toString() {
        fg.c cVar = this.f29073k;
        if (cVar != null) {
            return cVar.toString();
        }
        String string = "SHOW{" + this.f29065b;
        if (this.f29071h > 0 || this.f29072i > 0) {
            StringBuilder sbF = t.f(string, " ");
            sbF.append(this.f29071h);
            sbF.append(".");
            sbF.append(this.f29072i);
            string = sbF.toString();
        }
        if (this.j != null) {
            StringBuilder sbF2 = t.f(string, aw.ky);
            sbF2.append(this.j);
            string = sbF2.toString();
        }
        StringBuilder sbF3 = t.f(string, " +");
        sbF3.append(q() / 60);
        sbF3.append("m");
        return sbF3.toString() + '}';
    }

    public final long u() {
        return ((long) this.f29066c) * 1000;
    }

    public final long v() {
        return ((long) this.f29067d) * 1000;
    }

    public final boolean x() {
        return this.f29070g == 6;
    }
}
