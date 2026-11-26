package nc;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c f28972a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f28973b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ c[] f28974c;

    static {
        c cVar = new c("TOP_DOWN", 0);
        f28972a = cVar;
        c cVar2 = new c("BOTTOM_UP", 1);
        f28973b = cVar2;
        f28974c = new c[]{cVar, cVar2};
    }

    public c() {
        throw null;
    }

    public static c valueOf(String str) {
        return (c) Enum.valueOf(c.class, str);
    }

    public static c[] values() {
        return (c[]) f28974c.clone();
    }
}
