package t3;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f34102a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f34103b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f34104c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ a[] f34105d;

        static {
            a aVar = new a("OK", 0);
            f34102a = aVar;
            a aVar2 = new a("TRANSIENT_ERROR", 1);
            f34103b = aVar2;
            a aVar3 = new a("FATAL_ERROR", 2);
            f34104c = aVar3;
            f34105d = new a[]{aVar, aVar2, aVar3};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f34105d.clone();
        }
    }

    public abstract long a();

    public abstract a b();
}
