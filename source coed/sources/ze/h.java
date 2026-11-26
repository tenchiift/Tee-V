package ze;

import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37605a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f37606b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f37607c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f37608d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f37609e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f37610f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f37611g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f37612h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f37613i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f37614k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f37615l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Map<String, String> f37616m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Set<f> f37617n;

    public h(String str, long j, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, boolean z10, boolean z11, Map<String, String> map, Set<f> set) {
        this.f37605a = str;
        this.f37606b = j;
        this.f37607c = str2;
        this.f37608d = str3;
        this.f37609e = str4;
        this.f37610f = str5;
        this.f37611g = str6;
        this.f37612h = str7;
        this.f37613i = str8;
        this.j = str9;
        this.f37614k = z10;
        this.f37615l = z11;
        this.f37616m = map;
        this.f37617n = set;
    }

    public static h a(h hVar, boolean z10, Map map, int i10) {
        String str = hVar.f37605a;
        long j = hVar.f37606b;
        String str2 = hVar.f37607c;
        String str3 = hVar.f37608d;
        String str4 = hVar.f37609e;
        String str5 = hVar.f37610f;
        String str6 = hVar.f37611g;
        String str7 = hVar.f37612h;
        String str8 = hVar.f37613i;
        String str9 = hVar.j;
        boolean z11 = (i10 & 1024) != 0 ? hVar.f37614k : z10;
        boolean z12 = hVar.f37615l;
        Map map2 = (i10 & 4096) != 0 ? hVar.f37616m : map;
        Set<f> set = hVar.f37617n;
        hVar.getClass();
        return new h(str, j, str2, str3, str4, str5, str6, str7, str8, str9, z11, z12, map2, set);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return kotlin.jvm.internal.l.a(this.f37605a, hVar.f37605a) && this.f37606b == hVar.f37606b && kotlin.jvm.internal.l.a(this.f37607c, hVar.f37607c) && kotlin.jvm.internal.l.a(this.f37608d, hVar.f37608d) && kotlin.jvm.internal.l.a(this.f37609e, hVar.f37609e) && kotlin.jvm.internal.l.a(this.f37610f, hVar.f37610f) && kotlin.jvm.internal.l.a(this.f37611g, hVar.f37611g) && kotlin.jvm.internal.l.a(this.f37612h, hVar.f37612h) && kotlin.jvm.internal.l.a(this.f37613i, hVar.f37613i) && kotlin.jvm.internal.l.a(this.j, hVar.j) && this.f37614k == hVar.f37614k && this.f37615l == hVar.f37615l && kotlin.jvm.internal.l.a(this.f37616m, hVar.f37616m) && kotlin.jvm.internal.l.a(this.f37617n, hVar.f37617n);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v15, types: [int] */
    /* JADX WARN: Type inference failed for: r0v17, types: [int] */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11, types: [int] */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v7, types: [int] */
    /* JADX WARN: Type inference failed for: r3v9 */
    public final int hashCode() {
        int iHashCode = this.f37605a.hashCode() * 31;
        long j = this.f37606b;
        int iA = a0.a.a((iHashCode + ((int) (j ^ (j >>> 32)))) * 31, 31, this.f37607c);
        String str = this.f37608d;
        int iHashCode2 = (iA + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.f37609e;
        int iA2 = a0.a.a(a0.a.a(a0.a.a(a0.a.a(a0.a.a((iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31, 31, this.f37610f), 31, this.f37611g), 31, this.f37612h), 31, this.f37613i), 31, this.j);
        boolean z10 = this.f37614k;
        ?? r10 = z10;
        if (z10) {
            r10 = 1;
        }
        int i10 = (iA2 + r10) * 31;
        boolean z11 = this.f37615l;
        return this.f37617n.hashCode() + ((this.f37616m.hashCode() + ((i10 + (z11 ? 1 : z11)) * 31)) * 31);
    }

    public final String toString() {
        return "SystemState(versionName=" + this.f37605a + ", versionCode=" + this.f37606b + ", packageName=" + this.f37607c + ", environment=" + this.f37608d + ", buildUuid=" + this.f37609e + ", sessionUuid=" + this.f37610f + ", device=" + this.f37611g + ", deviceId=" + this.f37612h + ", vendor=" + this.f37613i + ", osVersion=" + this.j + ", isInBackground=" + this.f37614k + ", isRooted=" + this.f37615l + ", properties=" + this.f37616m + ", hostedLibrariesInfo=" + this.f37617n + ')';
    }
}
