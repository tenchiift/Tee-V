package hd;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f23992a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f23993b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f23994c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f23995d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ d[] f23996e;

    static {
        d dVar = new d("SUCCESSFUL", 0);
        f23992a = dVar;
        d dVar2 = new d("REREGISTER", 1);
        f23993b = dVar2;
        d dVar3 = new d("CANCELLED", 2);
        f23994c = dVar3;
        d dVar4 = new d("ALREADY_SELECTED", 3);
        f23995d = dVar4;
        f23996e = new d[]{dVar, dVar2, dVar3, dVar4};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f23996e.clone();
    }
}
