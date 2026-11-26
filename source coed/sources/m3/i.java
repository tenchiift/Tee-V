package m3;

import android.graphics.Bitmap;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class i {
    public static final float a(i3.a aVar, i3.f fVar) {
        if (aVar instanceof i3.a.C0245a) {
            return ((i3.a.C0245a) aVar).f24187a;
        }
        int iOrdinal = fVar.ordinal();
        if (iOrdinal == 0) {
            return Float.MIN_VALUE;
        }
        if (iOrdinal == 1) {
            return Float.MAX_VALUE;
        }
        throw new cc.h();
    }

    public static final Bitmap.Config b(Bitmap.Config config) {
        return (config == null || (Build.VERSION.SDK_INT >= 26 && config == Bitmap.Config.HARDWARE)) ? Bitmap.Config.ARGB_8888 : config;
    }
}
