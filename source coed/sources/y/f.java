package y;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Comparable<f> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f36964a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f36968e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f36972i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36965b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f36966c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36967d = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f36969f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float[] f36970g = new float[9];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float[] f36971h = new float[9];
    public b[] j = new b[16];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f36973k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f36974l = 0;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f36975a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f36976b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f36977c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f36978d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ a[] f36979e;

        static {
            a aVar = new a("UNRESTRICTED", 0);
            f36975a = aVar;
            a aVar2 = new a("CONSTANT", 1);
            a aVar3 = new a("SLACK", 2);
            f36976b = aVar3;
            a aVar4 = new a("ERROR", 3);
            f36977c = aVar4;
            a aVar5 = new a("UNKNOWN", 4);
            f36978d = aVar5;
            f36979e = new a[]{aVar, aVar2, aVar3, aVar4, aVar5};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f36979e.clone();
        }
    }

    public f(a aVar) {
        this.f36972i = aVar;
    }

    public final void a(b bVar) {
        int i10 = 0;
        while (true) {
            int i11 = this.f36973k;
            if (i10 >= i11) {
                b[] bVarArr = this.j;
                if (i11 >= bVarArr.length) {
                    this.j = (b[]) Arrays.copyOf(bVarArr, bVarArr.length * 2);
                }
                b[] bVarArr2 = this.j;
                int i12 = this.f36973k;
                bVarArr2[i12] = bVar;
                this.f36973k = i12 + 1;
                return;
            }
            if (this.j[i10] == bVar) {
                return;
            } else {
                i10++;
            }
        }
    }

    public final void b(b bVar) {
        int i10 = this.f36973k;
        int i11 = 0;
        while (i11 < i10) {
            if (this.j[i11] == bVar) {
                while (i11 < i10 - 1) {
                    b[] bVarArr = this.j;
                    int i12 = i11 + 1;
                    bVarArr[i11] = bVarArr[i12];
                    i11 = i12;
                }
                this.f36973k--;
                return;
            }
            i11++;
        }
    }

    public final void c() {
        this.f36972i = a.f36978d;
        this.f36967d = 0;
        this.f36965b = -1;
        this.f36966c = -1;
        this.f36968e = 0.0f;
        this.f36969f = false;
        int i10 = this.f36973k;
        for (int i11 = 0; i11 < i10; i11++) {
            this.j[i11] = null;
        }
        this.f36973k = 0;
        this.f36974l = 0;
        this.f36964a = false;
        Arrays.fill(this.f36971h, 0.0f);
    }

    @Override // java.lang.Comparable
    public final int compareTo(f fVar) {
        return this.f36965b - fVar.f36965b;
    }

    public final void d(d dVar, float f10) {
        this.f36968e = f10;
        this.f36969f = true;
        int i10 = this.f36973k;
        this.f36966c = -1;
        for (int i11 = 0; i11 < i10; i11++) {
            this.j[i11].h(dVar, this, false);
        }
        this.f36973k = 0;
    }

    public final void e(d dVar, b bVar) {
        int i10 = this.f36973k;
        for (int i11 = 0; i11 < i10; i11++) {
            this.j[i11].i(dVar, bVar, false);
        }
        this.f36973k = 0;
    }

    public final String toString() {
        return "" + this.f36965b;
    }
}
