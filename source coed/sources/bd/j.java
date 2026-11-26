package bd;

import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes3.dex */
public final class j {
    public static b a(int i10, int i11, a aVar) {
        int i12 = i11 & 2;
        a aVar2 = a.f4601a;
        if (i12 != 0) {
            aVar = aVar2;
        }
        if (i10 == -2) {
            if (aVar != aVar2) {
                return new p(1, aVar);
            }
            g.X8.getClass();
            return new b(g.a.f4643b);
        }
        if (i10 == -1) {
            if (aVar == aVar2) {
                return new p(1, a.f4602b);
            }
            throw new IllegalArgumentException("CONFLATED capacity cannot be used with non-default onBufferOverflow");
        }
        if (i10 == 0) {
            return aVar == aVar2 ? new b(0) : new p(1, aVar);
        }
        if (i10 != Integer.MAX_VALUE) {
            return aVar == aVar2 ? new b(i10) : new p(i10, aVar);
        }
        return new b(NetworkUtil.UNAVAILABLE);
    }
}
