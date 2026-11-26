package b5;

import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f4450a = {0, 0, 0, 1};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f4451b = {96000, 88200, 64000, 48000, 44100, 32000, 24000, 22050, 16000, 12000, 11025, aw.ck, 7350};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f4452c = {0, 1, 2, 3, 4, 5, 6, 8, -1, -1, -1, 7, 8, -1, 8, -1};

    public static Pair<Integer, Integer> a(byte[] bArr) {
        int iF;
        int iF2;
        l lVar = new l(bArr, bArr.length);
        int iF3 = lVar.f(5);
        int iF4 = lVar.f(4);
        int[] iArr = f4451b;
        if (iF4 == 15) {
            iF = lVar.f(24);
        } else {
            a1.h.d(iF4 < 13);
            iF = iArr[iF4];
        }
        int iF5 = lVar.f(4);
        if (iF3 == 5 || iF3 == 29) {
            int iF6 = lVar.f(4);
            if (iF6 == 15) {
                iF2 = lVar.f(24);
            } else {
                a1.h.d(iF6 < 13);
                iF2 = iArr[iF6];
            }
            iF = iF2;
            if (lVar.f(5) == 22) {
                iF5 = lVar.f(4);
            }
        }
        int i10 = f4452c[iF5];
        a1.h.d(i10 != -1);
        return Pair.create(Integer.valueOf(iF), Integer.valueOf(i10));
    }
}
