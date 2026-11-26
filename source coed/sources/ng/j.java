package ng;

import ah.w;
import cc.n;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'd' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes4.dex */
public final class j {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final n f29078c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j f29079d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final j f29080e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final j f29081f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final j f29082g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final j f29083h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final j f29084i;
    public static final j j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final j f29085k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final j f29086l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final j f29087m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final j f29088n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final j f29089o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ j[] f29090p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f29091a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Integer f29092b;

    static {
        int i10 = 3;
        j jVar = new j("DeferredGroup", 0, i10);
        f29079d = jVar;
        int i11 = 2;
        j jVar2 = new j("SymlinkGroup", 1, i11);
        f29080e = jVar2;
        j jVar3 = new j("Group", i11, i10);
        f29081f = jVar3;
        j jVar4 = new j("Show", i10, i10);
        f29082g = jVar4;
        j jVar5 = new j("Suggest", 4, true, 2);
        f29083h = jVar5;
        j jVar6 = new j("All", 5, true, 5);
        f29084i = jVar6;
        j jVar7 = new j("Favorite", 6, true, 1);
        j = jVar7;
        j jVar8 = new j("RecentlyAdded", 7, true, 3);
        f29085k = jVar8;
        j jVar9 = new j("Discover", 8, true, 4);
        f29086l = jVar9;
        j jVar10 = new j("DiscoverTopRating", 9, i11);
        f29087m = jVar10;
        j jVar11 = new j("DiscoverRandom", 10, i11);
        f29088n = jVar11;
        j jVar12 = new j("SearchGroup", 11, i10);
        f29089o = jVar12;
        f29090p = new j[]{jVar, jVar2, jVar3, jVar4, jVar5, jVar6, jVar7, jVar8, jVar9, jVar10, jVar11, jVar12};
        f29078c = new n(new w(12));
    }

    public /* synthetic */ j(String str, int i10, int i11) {
        this(str, i10, (i11 & 1) == 0, null);
    }

    public j(String str, int i10, boolean z10, Integer num) {
        super(str, i10);
        this.f29091a = z10;
        this.f29092b = num;
    }

    public static j valueOf(String str) {
        return (j) Enum.valueOf(j.class, str);
    }

    public static j[] values() {
        return (j[]) f29090p.clone();
    }
}
