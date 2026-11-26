package jh;

import java.io.Serializable;

/* JADX INFO: loaded from: classes4.dex */
public final class e0 implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25907a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25908b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f25909c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25910d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f25911e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f25912f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f25913g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f25914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f25915i;
    public final String j;

    public e0(String str, String str2, int i10, int i11, int i12, int i13, int i14, String str3, String str4, String str5) {
        this.f25907a = i10;
        this.f25908b = i11;
        this.f25909c = str;
        this.f25910d = i12;
        this.f25911e = i13;
        this.f25912f = i14;
        this.f25913g = str2;
        this.f25914h = str3;
        this.f25915i = str4;
        this.j = str5;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e0)) {
            return false;
        }
        e0 e0Var = (e0) obj;
        return this.f25907a == e0Var.f25907a && this.f25908b == e0Var.f25908b && kotlin.jvm.internal.l.a(this.f25909c, e0Var.f25909c) && this.f25910d == e0Var.f25910d && this.f25911e == e0Var.f25911e && this.f25912f == e0Var.f25912f && kotlin.jvm.internal.l.a(this.f25913g, e0Var.f25913g) && kotlin.jvm.internal.l.a(this.f25914h, e0Var.f25914h) && kotlin.jvm.internal.l.a(this.f25915i, e0Var.f25915i) && kotlin.jvm.internal.l.a(this.j, e0Var.j);
    }

    public final int hashCode() {
        int iA = (((((a0.a.a(((this.f25907a * 31) + this.f25908b) * 31, 31, this.f25909c) + this.f25910d) * 31) + this.f25911e) * 31) + this.f25912f) * 31;
        String str = this.f25913g;
        int iHashCode = (iA + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.f25914h;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.f25915i;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.j;
        return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
    }

    public final String toString() {
        StringBuilder sbF = androidx.appcompat.widget.z.f("Data(type=", this.f25907a, ", pid=", this.f25908b, ", name=");
        sbF.append(this.f25909c);
        sbF.append(", season=");
        sbF.append(this.f25910d);
        sbF.append(", ep=");
        sbF.append(this.f25911e);
        sbF.append(", part=");
        sbF.append(this.f25912f);
        sbF.append(", name2=");
        a0.f.d(sbF, this.f25913g, ", url=", this.f25914h, ", marker=");
        return androidx.transition.j.g(sbF, this.f25915i, ", image=", this.j, ")");
    }
}
