package k6;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26279a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f26280b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f26281c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f26282d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f26283e;

    public h(String str, String str2, String str3, String str4, String str5) {
        this.f26279a = str;
        this.f26280b = str2;
        this.f26281c = str3;
        this.f26282d = str4;
        this.f26283e = str5;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return j0.a(this.f26279a, hVar.f26279a) && j0.a(this.f26280b, hVar.f26280b) && j0.a(this.f26281c, hVar.f26281c) && j0.a(this.f26282d, hVar.f26282d) && j0.a(this.f26283e, hVar.f26283e);
    }

    public final int hashCode() {
        String str = this.f26279a;
        int iHashCode = (527 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f26280b;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f26281c;
        int iHashCode3 = (iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31;
        String str4 = this.f26282d;
        int iHashCode4 = (iHashCode3 + (str4 != null ? str4.hashCode() : 0)) * 31;
        String str5 = this.f26283e;
        return iHashCode4 + (str5 != null ? str5.hashCode() : 0);
    }
}
