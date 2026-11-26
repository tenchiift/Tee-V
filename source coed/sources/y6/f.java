package y6;

import android.text.Layout;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f37125a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f37126b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f37127c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f37128d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f37129e;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f37134k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f37135l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Layout.Alignment f37138o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Layout.Alignment f37139p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public b f37141r;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f37130f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f37131g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f37132h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f37133i = -1;
    public int j = -1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f37136m = -1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f37137n = -1;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f37140q = -1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f37142s = Float.MAX_VALUE;

    public final void a(f fVar) {
        int i10;
        Layout.Alignment alignment;
        Layout.Alignment alignment2;
        String str;
        if (fVar != null) {
            if (!this.f37127c && fVar.f37127c) {
                this.f37126b = fVar.f37126b;
                this.f37127c = true;
            }
            if (this.f37132h == -1) {
                this.f37132h = fVar.f37132h;
            }
            if (this.f37133i == -1) {
                this.f37133i = fVar.f37133i;
            }
            if (this.f37125a == null && (str = fVar.f37125a) != null) {
                this.f37125a = str;
            }
            if (this.f37130f == -1) {
                this.f37130f = fVar.f37130f;
            }
            if (this.f37131g == -1) {
                this.f37131g = fVar.f37131g;
            }
            if (this.f37137n == -1) {
                this.f37137n = fVar.f37137n;
            }
            if (this.f37138o == null && (alignment2 = fVar.f37138o) != null) {
                this.f37138o = alignment2;
            }
            if (this.f37139p == null && (alignment = fVar.f37139p) != null) {
                this.f37139p = alignment;
            }
            if (this.f37140q == -1) {
                this.f37140q = fVar.f37140q;
            }
            if (this.j == -1) {
                this.j = fVar.j;
                this.f37134k = fVar.f37134k;
            }
            if (this.f37141r == null) {
                this.f37141r = fVar.f37141r;
            }
            if (this.f37142s == Float.MAX_VALUE) {
                this.f37142s = fVar.f37142s;
            }
            if (!this.f37129e && fVar.f37129e) {
                this.f37128d = fVar.f37128d;
                this.f37129e = true;
            }
            if (this.f37136m != -1 || (i10 = fVar.f37136m) == -1) {
                return;
            }
            this.f37136m = i10;
        }
    }
}
