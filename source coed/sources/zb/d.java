package zb;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f37432a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f37433b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f37434c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f37435d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final d f37436e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final d f37437f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final d f37438g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final d f37439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final d f37440i;
    public static final d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final d f37441k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ d[] f37442l;

    static {
        d dVar = new d("TOP_LEFT_CORNER", 0);
        f37432a = dVar;
        d dVar2 = new d("TOP_RIGHT_CORNER", 1);
        f37433b = dVar2;
        d dVar3 = new d("TOP_MID", 2);
        f37434c = dVar3;
        d dVar4 = new d("LEFT_MID", 3);
        f37435d = dVar4;
        d dVar5 = new d("RIGHT_MID", 4);
        f37436e = dVar5;
        d dVar6 = new d("CENTER", 5);
        f37437f = dVar6;
        d dVar7 = new d("BOTTOM_LEFT_CORNER", 6);
        f37438g = dVar7;
        d dVar8 = new d("BOTTOM_RIGHT_CORNER", 7);
        f37439h = dVar8;
        d dVar9 = new d("BOTTOM_MID", 8);
        f37440i = dVar9;
        d dVar10 = new d("MARGIN", 9);
        j = dVar10;
        d dVar11 = new d("UNKNOWN", 10);
        f37441k = dVar11;
        f37442l = new d[]{dVar, dVar2, dVar3, dVar4, dVar5, dVar6, dVar7, dVar8, dVar9, dVar10, dVar11};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f37442l.clone();
    }
}
