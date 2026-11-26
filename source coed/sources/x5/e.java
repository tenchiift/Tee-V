package x5;

import android.graphics.Point;
import android.media.MediaCodecInfo;
import android.util.Pair;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.p;
import d7.s;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f36720b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f36721c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MediaCodecInfo.CodecCapabilities f36722d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f36723e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f36724f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f36725g;

    public e(String str, String str2, String str3, MediaCodecInfo.CodecCapabilities codecCapabilities, boolean z10, boolean z11) {
        str.getClass();
        this.f36719a = str;
        this.f36720b = str2;
        this.f36721c = str3;
        this.f36722d = codecCapabilities;
        this.f36723e = z10;
        this.f36724f = z11;
        this.f36725g = s.l(str2);
    }

    public static boolean a(MediaCodecInfo.VideoCapabilities videoCapabilities, int i10, int i11, double d10) {
        int widthAlignment = videoCapabilities.getWidthAlignment();
        int heightAlignment = videoCapabilities.getHeightAlignment();
        Point point = new Point(j0.g(i10, widthAlignment) * widthAlignment, j0.g(i11, heightAlignment) * heightAlignment);
        int i12 = point.x;
        int i13 = point.y;
        return (d10 == -1.0d || d10 < 1.0d) ? videoCapabilities.isSizeSupported(i12, i13) : videoCapabilities.areSizeAndRateSupported(i12, i13, Math.floor(d10));
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003d  */
    public static e f(String str, String str2, String str3, MediaCodecInfo.CodecCapabilities codecCapabilities, boolean z10) {
        boolean z11;
        int i10;
        if (codecCapabilities != null && (i10 = j0.f21513a) >= 19 && codecCapabilities.isFeatureSupported("adaptive-playback")) {
            if (i10 <= 22) {
                String str4 = j0.f21516d;
                z11 = (("ODROID-XU3".equals(str4) || "Nexus 10".equals(str4)) && ("OMX.Exynos.AVC.Decoder".equals(str) || "OMX.Exynos.AVC.Decoder.secure".equals(str))) ? false : true;
            }
        }
        if (codecCapabilities != null && j0.f21513a >= 21) {
            codecCapabilities.isFeatureSupported("tunneled-playback");
        }
        return new e(str, str2, str3, codecCapabilities, z11, z10 || (codecCapabilities != null && j0.f21513a >= 21 && codecCapabilities.isFeatureSupported("secure-playback")));
    }

    public final f5.h b(Format format, Format format2) {
        Format format3;
        Format format4;
        int i10 = !j0.a(format.f9425l, format2.f9425l) ? 8 : 0;
        if (this.f36725g) {
            if (format.f9433t != format2.f9433t) {
                i10 |= 1024;
            }
            if (!this.f36723e && (format.f9430q != format2.f9430q || format.f9431r != format2.f9431r)) {
                i10 |= 512;
            }
            if (!j0.a(format.f9436x, format2.f9436x)) {
                i10 |= 2048;
            }
            if (j0.f21516d.startsWith("SM-T230") && "OMX.MARVELL.VIDEO.HW.CODA7542DECODER".equals(this.f36719a) && !format.c(format2)) {
                i10 |= 2;
            }
            if (i10 == 0) {
                return new f5.h(this.f36719a, format, format2, format.c(format2) ? 3 : 2, 0);
            }
            format3 = format;
            format4 = format2;
        } else {
            format3 = format;
            format4 = format2;
            if (format3.f9437y != format4.f9437y) {
                i10 |= 4096;
            }
            if (format3.f9438z != format4.f9438z) {
                i10 |= 8192;
            }
            if (format3.A != format4.A) {
                i10 |= 16384;
            }
            String str = this.f36720b;
            if (i10 == 0 && "audio/mp4a-latm".equals(str)) {
                Pair<Integer, Integer> pairC = i.c(format3);
                Pair<Integer, Integer> pairC2 = i.c(format4);
                if (pairC != null && pairC2 != null) {
                    int iIntValue = ((Integer) pairC.first).intValue();
                    int iIntValue2 = ((Integer) pairC2.first).intValue();
                    if (iIntValue == 42 && iIntValue2 == 42) {
                        return new f5.h(this.f36719a, format3, format4, 3, 0);
                    }
                }
            }
            if (!format3.c(format4)) {
                i10 |= 32;
            }
            if ("audio/opus".equals(str)) {
                i10 |= 2;
            }
            if (i10 == 0) {
                return new f5.h(this.f36719a, format3, format4, 1, 0);
            }
        }
        return new f5.h(this.f36719a, format3, format4, 0, i10);
    }

    public final boolean c(Format format) throws i.b {
        MediaCodecInfo.AudioCapabilities audioCapabilities;
        MediaCodecInfo.AudioCapabilities audioCapabilities2;
        int i10;
        String strD;
        MediaCodecInfo.CodecProfileLevel[] codecProfileLevelArr;
        int i11;
        MediaCodecInfo.VideoCapabilities videoCapabilities;
        String str = format.f9423i;
        int i12 = 16;
        boolean z10 = this.f36725g;
        MediaCodecInfo.CodecCapabilities codecCapabilities = this.f36722d;
        String str2 = this.f36720b;
        if (str != null && str2 != null && (strD = s.d(str)) != null) {
            if (!str2.equals(strD)) {
                int i13 = j0.f21513a;
                return false;
            }
            Pair<Integer, Integer> pairC = i.c(format);
            if (pairC != null) {
                int iIntValue = ((Integer) pairC.first).intValue();
                int iIntValue2 = ((Integer) pairC.second).intValue();
                if (z10 || iIntValue == 42) {
                    if (codecCapabilities == null || (codecProfileLevelArr = codecCapabilities.profileLevels) == null) {
                        codecProfileLevelArr = new MediaCodecInfo.CodecProfileLevel[0];
                    }
                    if (j0.f21513a <= 23 && "video/x-vnd.on2.vp9".equals(str2) && codecProfileLevelArr.length == 0) {
                        int iIntValue3 = (codecCapabilities == null || (videoCapabilities = codecCapabilities.getVideoCapabilities()) == null) ? 0 : ((Integer) videoCapabilities.getBitrateRange().getUpper()).intValue();
                        if (iIntValue3 >= 180000000) {
                            i11 = 1024;
                        } else if (iIntValue3 >= 120000000) {
                            i11 = 512;
                        } else if (iIntValue3 >= 60000000) {
                            i11 = 256;
                        } else if (iIntValue3 >= 30000000) {
                            i11 = 128;
                        } else if (iIntValue3 >= 18000000) {
                            i11 = 64;
                        } else if (iIntValue3 >= 12000000) {
                            i11 = 32;
                        } else if (iIntValue3 >= 7200000) {
                            i11 = 16;
                        } else if (iIntValue3 >= 3600000) {
                            i11 = 8;
                        } else if (iIntValue3 >= 1800000) {
                            i11 = 4;
                        } else {
                            i11 = iIntValue3 >= 800000 ? 2 : 1;
                        }
                        MediaCodecInfo.CodecProfileLevel codecProfileLevel = new MediaCodecInfo.CodecProfileLevel();
                        codecProfileLevel.profile = 1;
                        codecProfileLevel.level = i11;
                        codecProfileLevelArr = new MediaCodecInfo.CodecProfileLevel[]{codecProfileLevel};
                    }
                    int length = codecProfileLevelArr.length;
                    int i14 = 0;
                    while (true) {
                        if (i14 >= length) {
                            int i15 = j0.f21513a;
                            return false;
                        }
                        MediaCodecInfo.CodecProfileLevel codecProfileLevel2 = codecProfileLevelArr[i14];
                        if (codecProfileLevel2.profile == iIntValue && codecProfileLevel2.level >= iIntValue2) {
                            break;
                        }
                        i14++;
                    }
                }
            }
        }
        if (z10) {
            int i16 = format.f9430q;
            if (i16 > 0 && (i10 = format.f9431r) > 0) {
                if (j0.f21513a >= 21) {
                    return e(i16, i10, format.f9432s);
                }
                if (i16 * i10 > i.h()) {
                    return false;
                }
            }
            return true;
        }
        int i17 = j0.f21513a;
        if (i17 >= 21) {
            int i18 = format.f9438z;
            if (i18 == -1 || (codecCapabilities != null && (audioCapabilities2 = codecCapabilities.getAudioCapabilities()) != null && audioCapabilities2.isSampleRateSupported(i18))) {
                int i19 = format.f9437y;
                if (i19 != -1) {
                    if (codecCapabilities != null && (audioCapabilities = codecCapabilities.getAudioCapabilities()) != null) {
                        int maxInputChannelCount = audioCapabilities.getMaxInputChannelCount();
                        if (maxInputChannelCount <= 1 && ((i17 < 26 || maxInputChannelCount <= 0) && !"audio/mpeg".equals(str2) && !"audio/3gpp".equals(str2) && !"audio/amr-wb".equals(str2) && !"audio/mp4a-latm".equals(str2) && !"audio/vorbis".equals(str2) && !"audio/opus".equals(str2) && !"audio/raw".equals(str2) && !"audio/flac".equals(str2) && !"audio/g711-alaw".equals(str2) && !"audio/g711-mlaw".equals(str2) && !"audio/gsm".equals(str2))) {
                            if ("audio/ac3".equals(str2)) {
                                i12 = 6;
                            } else if (!"audio/eac3".equals(str2)) {
                                i12 = 30;
                            }
                            p.f("MediaCodecInfo", "AssumedMaxChannelAdjustment: " + this.f36719a + ", [" + maxInputChannelCount + " to " + i12 + "]");
                            maxInputChannelCount = i12;
                        }
                        if (maxInputChannelCount < i19) {
                        }
                    }
                }
            }
            return false;
        }
        return true;
    }

    public final boolean d(Format format) {
        if (this.f36725g) {
            return this.f36723e;
        }
        Pair<Integer, Integer> pairC = i.c(format);
        return pairC != null && ((Integer) pairC.first).intValue() == 42;
    }

    public final boolean e(int i10, int i11, double d10) {
        MediaCodecInfo.CodecCapabilities codecCapabilities = this.f36722d;
        if (codecCapabilities == null) {
            int i12 = j0.f21513a;
            return false;
        }
        MediaCodecInfo.VideoCapabilities videoCapabilities = codecCapabilities.getVideoCapabilities();
        if (videoCapabilities == null) {
            int i13 = j0.f21513a;
            return false;
        }
        if (a(videoCapabilities, i10, i11, d10)) {
            return true;
        }
        if (i10 >= i11 || (("OMX.MTK.VIDEO.DECODER.HEVC".equals(this.f36719a) && "mcv5a".equals(j0.f21514b)) || !a(videoCapabilities, i11, i10, d10))) {
            int i14 = j0.f21513a;
            return false;
        }
        int i15 = j0.f21513a;
        return true;
    }

    public final String toString() {
        return this.f36719a;
    }
}
