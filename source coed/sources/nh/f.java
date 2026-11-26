package nh;

import ag.g0;
import ag.h0;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ag.z<String, a> f29120a = new ag.z<>(3);

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f29121a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f29122b;

        public a() {
            this(0);
        }

        public a(int i10) {
            this.f29121a = 0;
            this.f29122b = 0L;
        }
    }

    public final boolean a(ng.e eVar) {
        a aVarD = this.f29120a.d(eVar.f29043a);
        if (aVarD == null) {
            return false;
        }
        cc.n nVar = g0.f588c;
        return h0.t(Integer.valueOf((int) g3.N.t(true))) + aVarD.f29122b >= System.currentTimeMillis() + g0.f586a && aVarD.f29121a >= 1;
    }
}
