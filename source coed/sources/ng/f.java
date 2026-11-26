package ng;

import ag.g0;
import cc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f29062a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f29063b;

    public static final class a {
        public static f a(f fVar, int i10) {
            long jCurrentTimeMillis;
            if (fVar != null) {
                jCurrentTimeMillis = fVar.f29063b;
            } else {
                n nVar = g0.f588c;
                jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            }
            int i11 = i10 + (fVar != null ? fVar.f29062a : 0);
            if (i11 == 0) {
                return null;
            }
            return new f(i11, jCurrentTimeMillis);
        }
    }

    public f(int i10, long j) {
        this.f29062a = i10;
        this.f29063b = j;
    }
}
