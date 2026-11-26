package hh;

import ah.z0;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ng.e f24130a;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f24131a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Object f24132b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f24133c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final cc.n f24134d;

        public a(v vVar, String str, List<String> list, String str2) {
            this.f24131a = str;
            this.f24132b = list;
            this.f24133c = str2;
            this.f24134d = new cc.n(new z0(1, this, vVar));
        }

        public final double a() {
            return ((Number) this.f24134d.getValue()).doubleValue();
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f24135a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f24136b;

        public b(String str, String str2) {
            this.f24135a = str;
            this.f24136b = str2;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (b.class.equals(obj != null ? obj.getClass() : null)) {
                return kotlin.jvm.internal.l.a(this.f24136b, ((b) obj).f24136b);
            }
            return false;
        }

        public final int hashCode() {
            return this.f24136b.hashCode();
        }
    }

    public v(ng.e eVar) {
        this.f24130a = eVar;
    }
}
