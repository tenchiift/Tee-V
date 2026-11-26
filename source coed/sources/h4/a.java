package h4;

import b5.r;
import java.util.Arrays;
import java.util.HashMap;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public interface a {

    /* JADX INFO: renamed from: h4.a$a, reason: collision with other inner class name */
    public static final class C0238a implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashMap f23827a = new HashMap();

        public final boolean equals(Object obj) {
            if (obj == null || C0238a.class != obj.getClass()) {
                return false;
            }
            HashMap map = ((C0238a) obj).f23827a;
            HashMap map2 = this.f23827a;
            if (map2.size() != map.size()) {
                return false;
            }
            for (UUID uuid : map2.keySet()) {
                if (!r.a(map2.get(uuid), map.get(uuid))) {
                    return false;
                }
            }
            return true;
        }

        public final int hashCode() {
            return this.f23827a.hashCode();
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f23828a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f23829b;

        public b(String str, byte[] bArr) {
            this.f23828a = str;
            bArr.getClass();
            this.f23829b = bArr;
        }

        public final boolean equals(Object obj) {
            if (!(obj instanceof b)) {
                return false;
            }
            if (obj == this) {
                return true;
            }
            b bVar = (b) obj;
            return this.f23828a.equals(bVar.f23828a) && Arrays.equals(this.f23829b, bVar.f23829b);
        }

        public final int hashCode() {
            return (Arrays.hashCode(this.f23829b) * 31) + this.f23828a.hashCode();
        }
    }

    public static final class c implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public b f23830a;

        public final boolean equals(Object obj) {
            if (obj == null || c.class != obj.getClass()) {
                return false;
            }
            return r.a(this.f23830a, ((c) obj).f23830a);
        }

        public final int hashCode() {
            return this.f23830a.hashCode();
        }
    }
}
