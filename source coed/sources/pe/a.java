package pe;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f30979a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f30980b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f30981c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f30982d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f30983e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f30984f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final a f30985g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final a f30986h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a f30987i;
    public static final /* synthetic */ a[] j;

    static {
        a aVar = new a("NIL", 0);
        f30979a = aVar;
        a aVar2 = new a("BOOLEAN", 1);
        f30980b = aVar2;
        a aVar3 = new a(com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a.f15249b, 2);
        f30981c = aVar3;
        a aVar4 = new a("FLOAT", 3);
        f30982d = aVar4;
        a aVar5 = new a("STRING", 4);
        f30983e = aVar5;
        a aVar6 = new a("BINARY", 5);
        f30984f = aVar6;
        a aVar7 = new a("ARRAY", 6);
        f30985g = aVar7;
        a aVar8 = new a("MAP", 7);
        f30986h = aVar8;
        a aVar9 = new a("EXTENSION", 8);
        f30987i = aVar9;
        j = new a[]{aVar, aVar2, aVar3, aVar4, aVar5, aVar6, aVar7, aVar8, aVar9};
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) j.clone();
    }
}
