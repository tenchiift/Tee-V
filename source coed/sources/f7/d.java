package f7;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f22738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f22739b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22740c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f22741d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b[] f22742a;

        public a(b... bVarArr) {
            this.f22742a = bVarArr;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22743a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22744b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final float[] f22745c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float[] f22746d;

        public b(int i10, float[] fArr, float[] fArr2, int i11) {
            this.f22743a = i10;
            d7.a.b(((long) fArr.length) * 2 == ((long) fArr2.length) * 3);
            this.f22745c = fArr;
            this.f22746d = fArr2;
            this.f22744b = i11;
        }
    }

    public d(a aVar, a aVar2, int i10) {
        this.f22738a = aVar;
        this.f22739b = aVar2;
        this.f22740c = i10;
        this.f22741d = aVar == aVar2;
    }
}
