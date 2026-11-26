package r3;

/* JADX INFO: loaded from: classes.dex */
public final class h extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Integer f31960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f31962c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f31963d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31964e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f31965f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f31966g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f31967h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f31968i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f31969k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f31970l;

    public h(Integer num, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11) {
        this.f31960a = num;
        this.f31961b = str;
        this.f31962c = str2;
        this.f31963d = str3;
        this.f31964e = str4;
        this.f31965f = str5;
        this.f31966g = str6;
        this.f31967h = str7;
        this.f31968i = str8;
        this.j = str9;
        this.f31969k = str10;
        this.f31970l = str11;
    }

    @Override // r3.a
    public final String a() {
        return this.f31970l;
    }

    @Override // r3.a
    public final String b() {
        return this.j;
    }

    @Override // r3.a
    public final String c() {
        return this.f31963d;
    }

    @Override // r3.a
    public final String d() {
        return this.f31967h;
    }

    @Override // r3.a
    public final String e() {
        return this.f31962c;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        Integer num = this.f31960a;
        if (num == null) {
            if (aVar.l() != null) {
                return false;
            }
        } else if (!num.equals(aVar.l())) {
            return false;
        }
        String str = this.f31961b;
        if (str == null) {
            if (aVar.i() != null) {
                return false;
            }
        } else if (!str.equals(aVar.i())) {
            return false;
        }
        String str2 = this.f31962c;
        if (str2 == null) {
            if (aVar.e() != null) {
                return false;
            }
        } else if (!str2.equals(aVar.e())) {
            return false;
        }
        String str3 = this.f31963d;
        if (str3 == null) {
            if (aVar.c() != null) {
                return false;
            }
        } else if (!str3.equals(aVar.c())) {
            return false;
        }
        String str4 = this.f31964e;
        if (str4 == null) {
            if (aVar.k() != null) {
                return false;
            }
        } else if (!str4.equals(aVar.k())) {
            return false;
        }
        String str5 = this.f31965f;
        if (str5 == null) {
            if (aVar.j() != null) {
                return false;
            }
        } else if (!str5.equals(aVar.j())) {
            return false;
        }
        String str6 = this.f31966g;
        if (str6 == null) {
            if (aVar.g() != null) {
                return false;
            }
        } else if (!str6.equals(aVar.g())) {
            return false;
        }
        String str7 = this.f31967h;
        if (str7 == null) {
            if (aVar.d() != null) {
                return false;
            }
        } else if (!str7.equals(aVar.d())) {
            return false;
        }
        String str8 = this.f31968i;
        if (str8 == null) {
            if (aVar.f() != null) {
                return false;
            }
        } else if (!str8.equals(aVar.f())) {
            return false;
        }
        String str9 = this.j;
        if (str9 == null) {
            if (aVar.b() != null) {
                return false;
            }
        } else if (!str9.equals(aVar.b())) {
            return false;
        }
        String str10 = this.f31969k;
        if (str10 == null) {
            if (aVar.h() != null) {
                return false;
            }
        } else if (!str10.equals(aVar.h())) {
            return false;
        }
        String str11 = this.f31970l;
        if (str11 == null) {
            return aVar.a() == null;
        }
        return str11.equals(aVar.a());
    }

    @Override // r3.a
    public final String f() {
        return this.f31968i;
    }

    @Override // r3.a
    public final String g() {
        return this.f31966g;
    }

    @Override // r3.a
    public final String h() {
        return this.f31969k;
    }

    public final int hashCode() {
        Integer num = this.f31960a;
        int iHashCode = ((num == null ? 0 : num.hashCode()) ^ 1000003) * 1000003;
        String str = this.f31961b;
        int iHashCode2 = (iHashCode ^ (str == null ? 0 : str.hashCode())) * 1000003;
        String str2 = this.f31962c;
        int iHashCode3 = (iHashCode2 ^ (str2 == null ? 0 : str2.hashCode())) * 1000003;
        String str3 = this.f31963d;
        int iHashCode4 = (iHashCode3 ^ (str3 == null ? 0 : str3.hashCode())) * 1000003;
        String str4 = this.f31964e;
        int iHashCode5 = (iHashCode4 ^ (str4 == null ? 0 : str4.hashCode())) * 1000003;
        String str5 = this.f31965f;
        int iHashCode6 = (iHashCode5 ^ (str5 == null ? 0 : str5.hashCode())) * 1000003;
        String str6 = this.f31966g;
        int iHashCode7 = (iHashCode6 ^ (str6 == null ? 0 : str6.hashCode())) * 1000003;
        String str7 = this.f31967h;
        int iHashCode8 = (iHashCode7 ^ (str7 == null ? 0 : str7.hashCode())) * 1000003;
        String str8 = this.f31968i;
        int iHashCode9 = (iHashCode8 ^ (str8 == null ? 0 : str8.hashCode())) * 1000003;
        String str9 = this.j;
        int iHashCode10 = (iHashCode9 ^ (str9 == null ? 0 : str9.hashCode())) * 1000003;
        String str10 = this.f31969k;
        int iHashCode11 = (iHashCode10 ^ (str10 == null ? 0 : str10.hashCode())) * 1000003;
        String str11 = this.f31970l;
        return (str11 != null ? str11.hashCode() : 0) ^ iHashCode11;
    }

    @Override // r3.a
    public final String i() {
        return this.f31961b;
    }

    @Override // r3.a
    public final String j() {
        return this.f31965f;
    }

    @Override // r3.a
    public final String k() {
        return this.f31964e;
    }

    @Override // r3.a
    public final Integer l() {
        return this.f31960a;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("AndroidClientInfo{sdkVersion=");
        sb2.append(this.f31960a);
        sb2.append(", model=");
        sb2.append(this.f31961b);
        sb2.append(", hardware=");
        sb2.append(this.f31962c);
        sb2.append(", device=");
        sb2.append(this.f31963d);
        sb2.append(", product=");
        sb2.append(this.f31964e);
        sb2.append(", osBuild=");
        sb2.append(this.f31965f);
        sb2.append(", manufacturer=");
        sb2.append(this.f31966g);
        sb2.append(", fingerprint=");
        sb2.append(this.f31967h);
        sb2.append(", locale=");
        sb2.append(this.f31968i);
        sb2.append(", country=");
        sb2.append(this.j);
        sb2.append(", mccMnc=");
        sb2.append(this.f31969k);
        sb2.append(", applicationBuild=");
        return a0.a.c(sb2, this.f31970l, "}");
    }
}
