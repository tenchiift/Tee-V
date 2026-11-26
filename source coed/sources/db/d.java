package db;

import androidx.appcompat.widget.x;

/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21674a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21675b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21676c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21677d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21678e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21679f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f21680g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21681h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21682i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f21683k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f21684l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f21685m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f21686n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public za.a f21687o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f21688p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f21689q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f21690r;

    public final void a() {
        this.f21678e = -1;
        this.f21682i = 0;
        this.f21681h = 0;
        this.f21677d = 0;
        this.j = 0;
    }

    public final boolean b() {
        return this.f21674a == 2;
    }

    public final void c() {
        int iB = x.b(this.f21676c) + this.f21678e;
        this.f21678e = iB;
        za.a aVar = this.f21687o;
        if (aVar == za.a.f37392a || !this.f21689q) {
            return;
        }
        int i10 = this.f21688p;
        if (iB == i10) {
            this.f21678e = 0;
            return;
        }
        if (iB != -1) {
            return;
        }
        if (aVar == za.a.f37393b) {
            this.f21678e = i10 - 1;
        } else if (this.f21690r) {
            this.f21678e = i10 - 1;
            this.f21690r = false;
        }
    }

    public final void d(int i10) {
        this.f21677d = Math.max(0, i10);
    }

    public final String toString() {
        String str;
        int i10 = this.f21674a;
        int i11 = this.f21677d;
        int i12 = this.f21678e;
        int i13 = this.j;
        StringBuilder sb2 = new StringBuilder("LayoutRequest(direction=");
        if (i10 != 1) {
            str = i10 != 2 ? "null" : "END";
        } else {
            str = "START";
        }
        sb2.append(str);
        sb2.append(", fillSpace=");
        sb2.append(i11);
        sb2.append(", currentPosition=");
        sb2.append(i12);
        sb2.append(", checkpoint=");
        sb2.append(i13);
        sb2.append(", ");
        return sb2.toString();
    }
}
