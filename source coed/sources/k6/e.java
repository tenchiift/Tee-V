package k6;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26268a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f26269b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f26270c;

    public e(String str, String str2, String str3) {
        this.f26268a = str;
        this.f26269b = str2;
        this.f26270c = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && e.class == obj.getClass()) {
            e eVar = (e) obj;
            if (j0.a(this.f26268a, eVar.f26268a) && j0.a(this.f26269b, eVar.f26269b) && j0.a(this.f26270c, eVar.f26270c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode = this.f26268a.hashCode() * 31;
        String str = this.f26269b;
        int iHashCode2 = (iHashCode + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f26270c;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }
}
