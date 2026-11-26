package cd;

import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes3.dex */
public final class m0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ed.z f5696a = new ed.z("NO_VALUE", 0);

    public static final k0 a(int i10, int i11, bd.a aVar) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "replay cannot be negative, but was ").toString());
        }
        if (i11 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i11, "extraBufferCapacity cannot be negative, but was ").toString());
        }
        if (i10 <= 0 && i11 <= 0 && aVar != bd.a.f4601a) {
            throw new IllegalArgumentException(("replay or extraBufferCapacity must be positive with non-default onBufferOverflow strategy " + aVar).toString());
        }
        int i12 = i11 + i10;
        if (i12 < 0) {
            i12 = NetworkUtil.UNAVAILABLE;
        }
        return new k0(i10, i12, aVar);
    }

    public static final Object c(Object[] objArr, long j) {
        return objArr[(objArr.length - 1) & ((int) j)];
    }

    public static final void d(Object[] objArr, long j, Object obj) {
        objArr[(objArr.length - 1) & ((int) j)] = obj;
    }
}
