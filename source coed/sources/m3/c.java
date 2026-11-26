package m3;

import android.graphics.Bitmap;
import android.os.Build;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public static final boolean a(Bitmap.Config config) {
        return Build.VERSION.SDK_INT >= 26 && config == Bitmap.Config.HARDWARE;
    }

    public static final int b(i3.a aVar, i3.f fVar) {
        if (aVar instanceof i3.a.C0245a) {
            return ((i3.a.C0245a) aVar).f24187a;
        }
        int iOrdinal = fVar.ordinal();
        if (iOrdinal == 0) {
            return Integer.MIN_VALUE;
        }
        if (iOrdinal == 1) {
            return NetworkUtil.UNAVAILABLE;
        }
        throw new cc.h();
    }
}
