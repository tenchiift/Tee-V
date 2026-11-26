package x4;

import android.text.Layout;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f36692a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36693b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f36694c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36695d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f36696e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f36697f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f36698g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f36699h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f36700i = -1;
    public int j = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f36701k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f36702l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Layout.Alignment f36703m;

    public final void a(e eVar) {
        if (eVar != null) {
            if (!this.f36694c && eVar.f36694c) {
                this.f36693b = eVar.f36693b;
                this.f36694c = true;
            }
            if (this.f36699h == -1) {
                this.f36699h = eVar.f36699h;
            }
            if (this.f36700i == -1) {
                this.f36700i = eVar.f36700i;
            }
            if (this.f36692a == null) {
                this.f36692a = eVar.f36692a;
            }
            if (this.f36697f == -1) {
                this.f36697f = eVar.f36697f;
            }
            if (this.f36698g == -1) {
                this.f36698g = eVar.f36698g;
            }
            if (this.f36703m == null) {
                this.f36703m = eVar.f36703m;
            }
            if (this.j == -1) {
                this.j = eVar.j;
                this.f36701k = eVar.f36701k;
            }
            if (this.f36696e || !eVar.f36696e) {
                return;
            }
            this.f36695d = eVar.f36695d;
            this.f36696e = true;
        }
    }
}
