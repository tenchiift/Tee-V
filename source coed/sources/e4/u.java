package e4;

import android.content.Context;
import android.graphics.Point;
import android.media.MediaCodecInfo;
import c4.x;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.hms.framework.common.NetworkUtil;
import com.unity3d.services.core.device.MimeTypes;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class u {
    /* JADX WARN: Code duplicated, block: B:10:0x0031  */
    /* JADX WARN: Code duplicated, block: B:34:0x0082  */
    public static int[] a(Context context, List list, boolean z10) throws x.b {
        int i10;
        boolean z11;
        int iMax;
        int i11;
        int i12;
        int i13;
        Point pointI = b5.r.i(context);
        int i14 = pointI.x;
        int i15 = pointI.y;
        ArrayList arrayList = new ArrayList();
        int size = list.size();
        int i16 = NetworkUtil.UNAVAILABLE;
        for (int i17 = 0; i17 < size; i17++) {
            o format = ((q) list.get(i17)).getFormat();
            if (!z10 || (format.f22105d < 1280 && format.f22106e < 720)) {
                int i18 = format.f22105d;
                int i19 = format.f22106e;
                if (i18 > 0 && i19 > 0) {
                    int i20 = b5.r.f4539a;
                    String str = MimeTypes.VIDEO_H264;
                    if (i20 >= 21) {
                        String strE = b5.i.e(format.f22110i);
                        if (!"video/x-unknown".equals(strE)) {
                            str = strE;
                        }
                        float f10 = format.f22107f;
                        if (f10 > 0.0f) {
                            double d10 = f10;
                            c4.e eVar = x.f4881a;
                            a1.h.f(i20 >= 21);
                            c4.e eVarA = x.a(str, false);
                            MediaCodecInfo.VideoCapabilities videoCapabilities = eVarA != null ? eVarA.f4760b.getVideoCapabilities() : null;
                            if (videoCapabilities == null || !videoCapabilities.areSizeAndRateSupported(i18, i19, d10)) {
                                z11 = false;
                            } else {
                                z11 = true;
                            }
                        } else {
                            c4.e eVar2 = x.f4881a;
                            a1.h.f(i20 >= 21);
                            c4.e eVarA2 = x.a(str, false);
                            MediaCodecInfo.VideoCapabilities videoCapabilities2 = eVarA2 != null ? eVarA2.f4760b.getVideoCapabilities() : null;
                            if (videoCapabilities2 == null || !videoCapabilities2.isSizeSupported(i18, i19)) {
                                z11 = false;
                            } else {
                                z11 = true;
                            }
                        }
                    } else {
                        int i21 = i18 * i19;
                        if (x.f4883c == -1) {
                            c4.e eVarA3 = x.a(MimeTypes.VIDEO_H264, false);
                            if (eVarA3 != null) {
                                int iMax2 = 0;
                                for (MediaCodecInfo.CodecProfileLevel codecProfileLevel : eVarA3.f4760b.profileLevels) {
                                    int i22 = codecProfileLevel.level;
                                    if (i22 != 1 && i22 != 2) {
                                        i11 = InputConfigFlags.CFG_XMLID_TYPING;
                                        switch (i22) {
                                            case 8:
                                            case 16:
                                            case 32:
                                                i11 = 101376;
                                                break;
                                            case 64:
                                                i11 = 202752;
                                                break;
                                            case 128:
                                            case 256:
                                                i11 = 414720;
                                                break;
                                            case 512:
                                                i11 = 921600;
                                                break;
                                            case 1024:
                                                i11 = 1310720;
                                                break;
                                            case 2048:
                                            case 4096:
                                                break;
                                            case 8192:
                                                i11 = 2228224;
                                                break;
                                            case 16384:
                                                i11 = 5652480;
                                                break;
                                            case 32768:
                                                i11 = 9437184;
                                                break;
                                            default:
                                                i11 = -1;
                                                break;
                                        }
                                    } else {
                                        i11 = 25344;
                                    }
                                    iMax2 = Math.max(i11, iMax2);
                                }
                                iMax = Math.max(iMax2, 172800);
                            } else {
                                iMax = 0;
                            }
                            x.f4883c = iMax;
                        }
                        if (i21 > x.f4883c) {
                            z11 = false;
                        }
                    }
                }
                z11 = true;
            } else {
                z11 = false;
            }
            int i23 = format.f22106e;
            int i24 = format.f22105d;
            if (z11) {
                arrayList.add(Integer.valueOf(i17));
                if (i24 > 0 && i23 > 0 && i14 > 0 && i15 > 0) {
                    if ((i24 > i23) != (i14 > i15)) {
                        i13 = i15;
                        i12 = i14;
                    } else {
                        i12 = i15;
                        i13 = i14;
                    }
                    int i25 = i24 * i12;
                    int i26 = i23 * i13;
                    Point point = i25 >= i26 ? new Point(i13, ((i26 + i24) - 1) / i24) : new Point(((i25 + i23) - 1) / i23, i12);
                    int i27 = i24 * i23;
                    if (i24 >= ((int) (point.x * 0.98f)) && i23 >= ((int) (point.y * 0.98f)) && i27 < i16) {
                        i16 = i27;
                    }
                }
            }
        }
        if (i16 != Integer.MAX_VALUE) {
            for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                o format2 = ((q) list.get(((Integer) arrayList.get(size2)).intValue())).getFormat();
                int i28 = format2.f22105d;
                if (i28 > 0 && (i10 = format2.f22106e) > 0 && i28 * i10 > i16) {
                    arrayList.remove(size2);
                }
            }
        }
        int i29 = b5.r.f4539a;
        int size3 = arrayList.size();
        int[] iArr = new int[size3];
        for (int i30 = 0; i30 < size3; i30++) {
            iArr[i30] = ((Integer) arrayList.get(i30)).intValue();
        }
        return iArr;
    }
}
