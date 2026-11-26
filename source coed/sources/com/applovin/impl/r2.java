package com.applovin.impl;

/* JADX INFO: loaded from: classes.dex */
public class r2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f7997a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f7998b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7999c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f8000d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f8001a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f8002b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f8003c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f8004d;

        public a a(int i10) {
            this.f8004d = i10;
            return this;
        }

        public a a(String str) {
            this.f8002b = str;
            return this;
        }

        public r2 a() {
            return new r2(this.f8001a, this.f8002b, this.f8003c, this.f8004d);
        }

        public a b(int i10) {
            this.f8003c = i10;
            return this;
        }

        public a b(String str) {
            this.f8001a = str;
            return this;
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("LicenseVerificationObject.LicenseVerificationObjectBuilder(signedData=");
            sb2.append(this.f8001a);
            sb2.append(", signature=");
            sb2.append(this.f8002b);
            sb2.append(", responseCode=");
            sb2.append(this.f8003c);
            sb2.append(", nonce=");
            return a0.g.c(sb2, this.f8004d, ")");
        }
    }

    public r2(String str, String str2, int i10, int i11) {
        this.f7997a = str;
        this.f7998b = str2;
        this.f7999c = i10;
        this.f8000d = i11;
    }

    public static a a() {
        return new a();
    }

    public boolean a(Object obj) {
        return obj instanceof r2;
    }

    public int b() {
        return this.f8000d;
    }

    public int c() {
        return this.f7999c;
    }

    public String d() {
        return this.f7998b;
    }

    public String e() {
        return this.f7997a;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof r2)) {
            return false;
        }
        r2 r2Var = (r2) obj;
        if (!r2Var.a(this) || c() != r2Var.c() || b() != r2Var.b()) {
            return false;
        }
        String strE = e();
        String strE2 = r2Var.e();
        if (strE != null ? !strE.equals(strE2) : strE2 != null) {
            return false;
        }
        String strD = d();
        String strD2 = r2Var.d();
        return strD != null ? strD.equals(strD2) : strD2 == null;
    }

    public int hashCode() {
        int iB = b() + ((c() + 59) * 59);
        String strE = e();
        int iHashCode = (iB * 59) + (strE == null ? 43 : strE.hashCode());
        String strD = d();
        return (iHashCode * 59) + (strD != null ? strD.hashCode() : 43);
    }

    public String toString() {
        return "LicenseVerificationObject(signedData=" + e() + ", signature=" + d() + ", responseCode=" + c() + ", nonce=" + b() + ")";
    }
}
