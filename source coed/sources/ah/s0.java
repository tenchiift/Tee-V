package ah;

import com.unity3d.ads.core.data.datasource.VolumeSettingsChange;

/* JADX INFO: loaded from: classes4.dex */
public class s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static fg.b f1009a;

    public static final int a(int i10, int i11, int i12) {
        if (i12 > 0) {
            if (i10 < i11) {
                int i13 = i11 % i12;
                if (i13 < 0) {
                    i13 += i12;
                }
                int i14 = i10 % i12;
                if (i14 < 0) {
                    i14 += i12;
                }
                int i15 = (i13 - i14) % i12;
                if (i15 < 0) {
                    i15 += i12;
                }
                return i11 - i15;
            }
        } else {
            if (i12 >= 0) {
                throw new IllegalArgumentException("Step is zero.");
            }
            if (i10 > i11) {
                int i16 = -i12;
                int i17 = i10 % i16;
                if (i17 < 0) {
                    i17 += i16;
                }
                int i18 = i11 % i16;
                if (i18 < 0) {
                    i18 += i16;
                }
                int i19 = (i17 - i18) % i16;
                if (i19 < 0) {
                    i19 += i16;
                }
                return i19 + i11;
            }
        }
        return i11;
    }

    public static final void b(bd.x xVar, VolumeSettingsChange volumeSettingsChange) {
        Object objE = xVar.e(volumeSettingsChange);
        if (objE instanceof bd.k.b) {
            Object obj = ((bd.k) zc.f.c(gc.g.f23466a, new bd.m(xVar, volumeSettingsChange, null))).f4646a;
        } else {
            cc.r rVar = cc.r.f5602a;
        }
    }
}
