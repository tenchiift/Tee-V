package dg;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21823a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f21824b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21825c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f21826d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f21827e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f21828f;

    public a(int i10, String str, boolean z10, String str2, String str3) {
        this.f21823a = i10;
        this.f21824b = str;
        this.f21825c = z10;
        this.f21826d = str2;
        this.f21827e = str3;
        this.f21828f = i10 == 0;
    }

    public /* synthetic */ a(String str, int i10, int i11, boolean z10) {
        this(i10, str, (i11 & 4) != 0 ? false : z10, null, null);
    }
}
