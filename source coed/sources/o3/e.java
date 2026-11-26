package o3;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f29316c = new e(a.f29320a, null);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e f29317d = new e(a.f29325f, b.f29330a);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f29318a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f29319b;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f29320a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f29321b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f29322c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f29323d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f29324e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final a f29325f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final a f29326g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final a f29327h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final a f29328i;
        public static final a j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public static final /* synthetic */ a[] f29329k;

        static {
            a aVar = new a("none", 0);
            f29320a = aVar;
            a aVar2 = new a("xMinYMin", 1);
            f29321b = aVar2;
            a aVar3 = new a("xMidYMin", 2);
            f29322c = aVar3;
            a aVar4 = new a("xMaxYMin", 3);
            f29323d = aVar4;
            a aVar5 = new a("xMinYMid", 4);
            f29324e = aVar5;
            a aVar6 = new a("xMidYMid", 5);
            f29325f = aVar6;
            a aVar7 = new a("xMaxYMid", 6);
            f29326g = aVar7;
            a aVar8 = new a("xMinYMax", 7);
            f29327h = aVar8;
            a aVar9 = new a("xMidYMax", 8);
            f29328i = aVar9;
            a aVar10 = new a("xMaxYMax", 9);
            j = aVar10;
            f29329k = new a[]{aVar, aVar2, aVar3, aVar4, aVar5, aVar6, aVar7, aVar8, aVar9, aVar10};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f29329k.clone();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f29330a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f29331b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ b[] f29332c;

        static {
            b bVar = new b("meet", 0);
            f29330a = bVar;
            b bVar2 = new b("slice", 1);
            f29331b = bVar2;
            f29332c = new b[]{bVar, bVar2};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f29332c.clone();
        }
    }

    public e(a aVar, b bVar) {
        this.f29318a = aVar;
        this.f29319b = bVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || e.class != obj.getClass()) {
            return false;
        }
        e eVar = (e) obj;
        return this.f29318a == eVar.f29318a && this.f29319b == eVar.f29319b;
    }

    public final String toString() {
        return this.f29318a + " " + this.f29319b;
    }
}
