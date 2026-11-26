package x3;

import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    public static abstract class a {
        public abstract long a();

        public abstract Set<b> b();

        public abstract long c();
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f36633a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f36634b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f36635c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ b[] f36636d;

        static {
            b bVar = new b("NETWORK_UNMETERED", 0);
            f36633a = bVar;
            b bVar2 = new b("DEVICE_IDLE", 1);
            f36634b = bVar2;
            b bVar3 = new b("DEVICE_CHARGING", 2);
            f36635c = bVar3;
            f36636d = new b[]{bVar, bVar2, bVar3};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f36636d.clone();
        }
    }

    public abstract a4.a a();

    public final long b(p3.c cVar, long j, int i10) {
        long jA = j - a().a();
        a aVar = c().get(cVar);
        long jA2 = aVar.a();
        int i11 = i10 - 1;
        return Math.min(Math.max((long) (Math.pow(3.0d, i11) * jA2 * Math.max(1.0d, Math.log(10000.0d) / Math.log((jA2 > 1 ? jA2 : 2L) * ((long) i11)))), jA), aVar.c());
    }

    public abstract Map<p3.c, a> c();
}
