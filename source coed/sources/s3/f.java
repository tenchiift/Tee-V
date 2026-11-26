package s3;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    public static abstract class a {
        public final void a(String str, String str2) {
            HashMap map = ((s3.a.C0335a) this).f32379f;
            if (map == null) {
                throw new IllegalStateException("Property \"autoMetadata\" has not been set");
            }
            map.put(str, str2);
        }
    }

    public final String a(String str) {
        String str2 = b().get(str);
        return str2 == null ? "" : str2;
    }

    public abstract Map<String, String> b();

    public abstract Integer c();

    public abstract e d();

    public abstract long e();

    public final int f(String str) {
        String str2 = b().get(str);
        if (str2 == null) {
            return 0;
        }
        return Integer.valueOf(str2).intValue();
    }

    public abstract String g();

    public abstract long h();

    public final s3.a.C0335a i() {
        s3.a.C0335a c0335a = new s3.a.C0335a();
        String strG = g();
        if (strG == null) {
            throw new NullPointerException("Null transportName");
        }
        c0335a.f32374a = strG;
        c0335a.f32375b = c();
        e eVarD = d();
        if (eVarD == null) {
            throw new NullPointerException("Null encodedPayload");
        }
        c0335a.f32376c = eVarD;
        c0335a.f32377d = Long.valueOf(e());
        c0335a.f32378e = Long.valueOf(h());
        c0335a.f32379f = new HashMap(b());
        return c0335a;
    }
}
