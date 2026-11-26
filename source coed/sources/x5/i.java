package x5;

import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.text.TextUtils;
import android.util.Pair;
import androidx.appcompat.view.menu.r;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.video.ColorInfo;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import d7.p;
import d7.s;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f36776a = Pattern.compile("^\\D?(\\d+)$");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap<a, List<x5.e>> f36777b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static int f36778c = -1;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36779a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f36780b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f36781c;

        public a(String str, boolean z10, boolean z11) {
            this.f36779a = str;
            this.f36780b = z10;
            this.f36781c = z11;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || obj.getClass() != a.class) {
                return false;
            }
            a aVar = (a) obj;
            return TextUtils.equals(this.f36779a, aVar.f36779a) && this.f36780b == aVar.f36780b && this.f36781c == aVar.f36781c;
        }

        public final int hashCode() {
            return ((a0.a.a(31, 31, this.f36779a) + (this.f36780b ? 1231 : 1237)) * 31) + (this.f36781c ? 1231 : 1237);
        }
    }

    public static class b extends Exception {
    }

    public interface c {
        MediaCodecInfo a(int i10);

        int b();

        boolean c();

        boolean d(String str, String str2, MediaCodecInfo.CodecCapabilities codecCapabilities);

        boolean e(String str, MediaCodecInfo.CodecCapabilities codecCapabilities);
    }

    public static final class d implements c {
        @Override // x5.i.c
        public final MediaCodecInfo a(int i10) {
            return MediaCodecList.getCodecInfoAt(i10);
        }

        @Override // x5.i.c
        public final int b() {
            return MediaCodecList.getCodecCount();
        }

        @Override // x5.i.c
        public final boolean c() {
            return false;
        }

        @Override // x5.i.c
        public final boolean d(String str, String str2, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return "secure-playback".equals(str) && MimeTypes.VIDEO_H264.equals(str2);
        }

        @Override // x5.i.c
        public final boolean e(String str, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return false;
        }
    }

    public static final class e implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36782a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public MediaCodecInfo[] f36783b;

        public e(boolean z10, boolean z11) {
            this.f36782a = (z10 || z11) ? 1 : 0;
        }

        @Override // x5.i.c
        public final MediaCodecInfo a(int i10) {
            if (this.f36783b == null) {
                this.f36783b = new MediaCodecList(this.f36782a).getCodecInfos();
            }
            return this.f36783b[i10];
        }

        @Override // x5.i.c
        public final int b() {
            if (this.f36783b == null) {
                this.f36783b = new MediaCodecList(this.f36782a).getCodecInfos();
            }
            return this.f36783b.length;
        }

        @Override // x5.i.c
        public final boolean c() {
            return true;
        }

        @Override // x5.i.c
        public final boolean d(String str, String str2, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return codecCapabilities.isFeatureSupported(str);
        }

        @Override // x5.i.c
        public final boolean e(String str, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return codecCapabilities.isFeatureRequired(str);
        }
    }

    public interface f<T> {
        int a(T t10);
    }

    public static void a(String str, ArrayList arrayList) {
        if ("audio/raw".equals(str)) {
            if (j0.f21513a < 26 && j0.f21514b.equals("R9") && arrayList.size() == 1 && ((x5.e) arrayList.get(0)).f36719a.equals("OMX.MTK.AUDIO.DECODER.RAW")) {
                arrayList.add(x5.e.f("OMX.google.raw.decoder", "audio/raw", "audio/raw", null, false));
            }
            Collections.sort(arrayList, new h(new com.applovin.impl.mediation.ads.d()));
        }
        int i10 = j0.f21513a;
        if (i10 < 21 && arrayList.size() > 1) {
            String str2 = ((x5.e) arrayList.get(0)).f36719a;
            if ("OMX.SEC.mp3.dec".equals(str2) || "OMX.SEC.MP3.Decoder".equals(str2) || "OMX.brcm.audio.mp3.decoder".equals(str2)) {
                Collections.sort(arrayList, new h(new r(13)));
            }
        }
        if (i10 >= 32 || arrayList.size() <= 1 || !"OMX.qti.audio.decoder.flac".equals(((x5.e) arrayList.get(0)).f36719a)) {
            return;
        }
        arrayList.add((x5.e) arrayList.remove(0));
    }

    public static String b(MediaCodecInfo mediaCodecInfo, String str, String str2) {
        for (String str3 : mediaCodecInfo.getSupportedTypes()) {
            if (str3.equalsIgnoreCase(str2)) {
                return str3;
            }
        }
        if (str2.equals("video/dolby-vision")) {
            if ("OMX.MS.HEVCDV.Decoder".equals(str)) {
                return "video/hevcdv";
            }
            if ("OMX.RTK.video.decoder".equals(str) || "OMX.realtek.video.decoder.tunneled".equals(str)) {
                return "video/dv_hevc";
            }
            return null;
        }
        if (str2.equals("audio/alac") && "OMX.lge.alac.decoder".equals(str)) {
            return "audio/x-lg-alac";
        }
        if (str2.equals("audio/flac") && "OMX.lge.flac.decoder".equals(str)) {
            return "audio/x-lg-flac";
        }
        return null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:155:0x0236  */
    /* JADX WARN: Code duplicated, block: B:302:0x03da  */
    /* JADX WARN: Code duplicated, block: B:305:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:59:0x0129  */
    /* JADX WARN: Code duplicated, block: B:78:0x0157  */
    /* JADX WARN: Code duplicated, block: B:81:0x0162  */
    public static Pair<Integer, Integer> c(Format format) {
        byte b10;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        Integer num;
        Integer numValueOf = 1024;
        String str = format.f9423i;
        String str2 = format.f9423i;
        if (str == null) {
            return null;
        }
        String[] strArrSplit = str.split("\\.");
        boolean zEquals = "video/dolby-vision".equals(format.f9425l);
        Pattern pattern = f36776a;
        if (zEquals) {
            if (strArrSplit.length < 3) {
                a0.f.c("Ignoring malformed Dolby Vision codec string: ", str2, "MediaCodecUtil");
                return null;
            }
            Matcher matcher = pattern.matcher(strArrSplit[1]);
            if (!matcher.matches()) {
                a0.f.c("Ignoring malformed Dolby Vision codec string: ", str2, "MediaCodecUtil");
                return null;
            }
            String strGroup = matcher.group(1);
            if (strGroup != null) {
                switch (strGroup) {
                    case "00":
                        num = 1;
                        break;
                    case "01":
                        num = 2;
                        break;
                    case "02":
                        num = 4;
                        break;
                    case "03":
                        num = 8;
                        break;
                    case "04":
                        num = 16;
                        break;
                    case "05":
                        num = 32;
                        break;
                    case "06":
                        num = 64;
                        break;
                    case "07":
                        num = 128;
                        break;
                    case "08":
                        num = 256;
                        break;
                    case "09":
                        num = 512;
                        break;
                    default:
                        num = null;
                        break;
                }
            } else {
                num = null;
            }
            if (num == null) {
                a0.f.c("Unknown Dolby Vision profile string: ", strGroup, "MediaCodecUtil");
                return null;
            }
            String str3 = strArrSplit[2];
            if (str3 != null) {
                switch (str3) {
                    case "01":
                        numValueOf = 1;
                        break;
                    case "02":
                        numValueOf = 2;
                        break;
                    case "03":
                        numValueOf = 4;
                        break;
                    case "04":
                        numValueOf = 8;
                        break;
                    case "05":
                        numValueOf = 16;
                        break;
                    case "06":
                        numValueOf = 32;
                        break;
                    case "07":
                        numValueOf = 64;
                        break;
                    case "08":
                        numValueOf = 128;
                        break;
                    case "09":
                        numValueOf = 256;
                        break;
                    case "10":
                        numValueOf = 512;
                        break;
                    case "11":
                        break;
                    case "12":
                        numValueOf = 2048;
                        break;
                    case "13":
                        numValueOf = 4096;
                        break;
                    default:
                        numValueOf = null;
                        break;
                }
            } else {
                numValueOf = null;
            }
            if (numValueOf != null) {
                return new Pair<>(num, numValueOf);
            }
            a0.f.c("Unknown Dolby Vision level string: ", str3, "MediaCodecUtil");
            return null;
        }
        String str4 = strArrSplit[0];
        str4.getClass();
        switch (str4) {
            case "av01":
                b10 = 0;
                break;
            case "avc1":
                b10 = 1;
                break;
            case "avc2":
                b10 = 2;
                break;
            case "hev1":
                b10 = 3;
                break;
            case "hvc1":
                b10 = 4;
                break;
            case "mp4a":
                b10 = 5;
                break;
            case "vp09":
                b10 = 6;
                break;
            default:
                b10 = -1;
                break;
        }
        int i19 = 20;
        switch (b10) {
            case 0:
                ColorInfo colorInfo = format.f9436x;
                if (strArrSplit.length < 4) {
                    a0.f.c("Ignoring malformed AV1 codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                try {
                    int i20 = Integer.parseInt(strArrSplit[1]);
                    int i21 = Integer.parseInt(strArrSplit[2].substring(0, 2));
                    int i22 = Integer.parseInt(strArrSplit[3]);
                    if (i20 != 0) {
                        a9.b.e(i20, "Unknown AV1 profile: ", "MediaCodecUtil");
                        return null;
                    }
                    int i23 = 8;
                    if (i22 != 8 && i22 != 10) {
                        a9.b.e(i22, "Unknown AV1 bit depth: ", "MediaCodecUtil");
                        return null;
                    }
                    if (i22 == 8) {
                        i10 = 1;
                    } else {
                        i10 = (colorInfo == null || !(colorInfo.f10262d != null || (i11 = colorInfo.f10261c) == 7 || i11 == 6)) ? 2 : 4096;
                    }
                    switch (i21) {
                        case 0:
                            i23 = 1;
                            break;
                        case 1:
                            i23 = 2;
                            break;
                        case 2:
                            i23 = 4;
                            break;
                        case 3:
                            break;
                        case 4:
                            i23 = 16;
                            break;
                        case 5:
                            i23 = 32;
                            break;
                        case 6:
                            i23 = 64;
                            break;
                        case 7:
                            i23 = 128;
                            break;
                        case 8:
                            i23 = 256;
                            break;
                        case 9:
                            i23 = 512;
                            break;
                        case 10:
                            i23 = 1024;
                            break;
                        case 11:
                            i23 = 2048;
                            break;
                        case 12:
                            i23 = 4096;
                            break;
                        case 13:
                            i23 = 8192;
                            break;
                        case 14:
                            i23 = 16384;
                            break;
                        case 15:
                            i23 = 32768;
                            break;
                        case 16:
                            i23 = 65536;
                            break;
                        case 17:
                            i23 = InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID;
                            break;
                        case 18:
                            i23 = InputConfigFlags.CFG_LAZY_PARSING;
                            break;
                        case 19:
                            i23 = 524288;
                            break;
                        case 20:
                            i23 = 1048576;
                            break;
                        case 21:
                            i23 = InputConfigFlags.CFG_XMLID_TYPING;
                            break;
                        case 22:
                            i23 = InputConfigFlags.CFG_XMLID_UNIQ_CHECKS;
                            break;
                        case 23:
                            i23 = InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS;
                            break;
                        default:
                            i23 = -1;
                            break;
                    }
                    if (i23 != -1) {
                        return new Pair<>(Integer.valueOf(i10), Integer.valueOf(i23));
                    }
                    a9.b.e(i21, "Unknown AV1 level: ", "MediaCodecUtil");
                    return null;
                } catch (NumberFormatException unused) {
                    a0.f.c("Ignoring malformed AV1 codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
            case 1:
            case 2:
                if (strArrSplit.length < 2) {
                    a0.f.c("Ignoring malformed AVC codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                try {
                    if (strArrSplit[1].length() == 6) {
                        i12 = 16;
                        i13 = Integer.parseInt(strArrSplit[1].substring(0, 2), 16);
                        i14 = Integer.parseInt(strArrSplit[1].substring(4), 16);
                    } else {
                        i12 = 16;
                        if (strArrSplit.length < 3) {
                            p.f("MediaCodecUtil", "Ignoring malformed AVC codec string: " + str2);
                            return null;
                        }
                        i13 = Integer.parseInt(strArrSplit[1]);
                        i14 = Integer.parseInt(strArrSplit[2]);
                    }
                    if (i13 == 66) {
                        i15 = 1;
                    } else if (i13 == 77) {
                        i15 = 2;
                    } else if (i13 == 88) {
                        i15 = 4;
                    } else if (i13 == 100) {
                        i15 = 8;
                    } else if (i13 == 110) {
                        i15 = 16;
                    } else if (i13 != 122) {
                        i15 = i13 != 244 ? -1 : 64;
                    } else {
                        i15 = 32;
                    }
                    if (i15 == -1) {
                        a9.b.e(i13, "Unknown AVC profile: ", "MediaCodecUtil");
                        return null;
                    }
                    switch (i14) {
                        case 10:
                            i12 = 1;
                            break;
                        case 11:
                            i12 = 4;
                            break;
                        case 12:
                            i12 = 8;
                            break;
                        case 13:
                            break;
                        default:
                            switch (i14) {
                                case 20:
                                    i12 = 32;
                                    break;
                                case 21:
                                    i12 = 64;
                                    break;
                                case 22:
                                    i12 = 128;
                                    break;
                                default:
                                    switch (i14) {
                                        case 30:
                                            i12 = 256;
                                            break;
                                        case 31:
                                            i12 = 512;
                                            break;
                                        case 32:
                                            i12 = 1024;
                                            break;
                                        default:
                                            switch (i14) {
                                                case 40:
                                                    i12 = 2048;
                                                    break;
                                                case 41:
                                                    i12 = 4096;
                                                    break;
                                                case 42:
                                                    i12 = 8192;
                                                    break;
                                                default:
                                                    switch (i14) {
                                                        case 50:
                                                            i12 = 16384;
                                                            break;
                                                        case 51:
                                                            i12 = 32768;
                                                            break;
                                                        case 52:
                                                            i12 = 65536;
                                                            break;
                                                        default:
                                                            i12 = -1;
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                    if (i12 != -1) {
                        return new Pair<>(Integer.valueOf(i15), Integer.valueOf(i12));
                    }
                    a9.b.e(i14, "Unknown AVC level: ", "MediaCodecUtil");
                    return null;
                } catch (NumberFormatException unused2) {
                    a0.f.c("Ignoring malformed AVC codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
            case 3:
            case 4:
                if (strArrSplit.length < 4) {
                    a0.f.c("Ignoring malformed HEVC codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                Matcher matcher2 = pattern.matcher(strArrSplit[1]);
                if (!matcher2.matches()) {
                    a0.f.c("Ignoring malformed HEVC codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                String strGroup2 = matcher2.group(1);
                if ("1".equals(strGroup2)) {
                    i16 = 1;
                } else {
                    if (!"2".equals(strGroup2)) {
                        a0.f.c("Unknown HEVC profile string: ", strGroup2, "MediaCodecUtil");
                        return null;
                    }
                    i16 = 2;
                }
                String str5 = strArrSplit[3];
                if (str5 != null) {
                    switch (str5) {
                        case "H30":
                            numValueOf = 2;
                            break;
                        case "H60":
                            numValueOf = 8;
                            break;
                        case "H63":
                            numValueOf = 32;
                            break;
                        case "H90":
                            numValueOf = 128;
                            break;
                        case "H93":
                            numValueOf = 512;
                            break;
                        case "L30":
                            numValueOf = 1;
                            break;
                        case "L60":
                            numValueOf = 4;
                            break;
                        case "L63":
                            numValueOf = 16;
                            break;
                        case "L90":
                            numValueOf = 64;
                            break;
                        case "L93":
                            numValueOf = 256;
                            break;
                        case "H120":
                            numValueOf = 2048;
                            break;
                        case "H123":
                            numValueOf = 8192;
                            break;
                        case "H150":
                            numValueOf = 32768;
                            break;
                        case "H153":
                            numValueOf = Integer.valueOf(InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID);
                            break;
                        case "H156":
                            numValueOf = 524288;
                            break;
                        case "H180":
                            numValueOf = Integer.valueOf(InputConfigFlags.CFG_XMLID_TYPING);
                            break;
                        case "H183":
                            numValueOf = Integer.valueOf(InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS);
                            break;
                        case "H186":
                            numValueOf = 33554432;
                            break;
                        case "L120":
                            break;
                        case "L123":
                            numValueOf = 4096;
                            break;
                        case "L150":
                            numValueOf = 16384;
                            break;
                        case "L153":
                            numValueOf = 65536;
                            break;
                        case "L156":
                            numValueOf = Integer.valueOf(InputConfigFlags.CFG_LAZY_PARSING);
                            break;
                        case "L180":
                            numValueOf = 1048576;
                            break;
                        case "L183":
                            numValueOf = Integer.valueOf(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS);
                            break;
                        case "L186":
                            numValueOf = 16777216;
                            break;
                        default:
                            numValueOf = null;
                            break;
                    }
                } else {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    return new Pair<>(Integer.valueOf(i16), numValueOf);
                }
                a0.f.c("Unknown HEVC level string: ", str5, "MediaCodecUtil");
                return null;
            case 5:
                if (strArrSplit.length != 3) {
                    a0.f.c("Ignoring malformed MP4A codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                try {
                    if ("audio/mp4a-latm".equals(s.e(Integer.parseInt(strArrSplit[1], 16)))) {
                        int i24 = Integer.parseInt(strArrSplit[2]);
                        if (i24 == 17) {
                            i19 = 17;
                        } else if (i24 != 20) {
                            if (i24 == 23) {
                                i19 = 23;
                            } else if (i24 == 29) {
                                i19 = 29;
                            } else if (i24 == 39) {
                                i19 = 39;
                            } else if (i24 != 42) {
                                switch (i24) {
                                    case 1:
                                        i19 = 1;
                                        break;
                                    case 2:
                                        i19 = 2;
                                        break;
                                    case 3:
                                        i19 = 3;
                                        break;
                                    case 4:
                                        i19 = 4;
                                        break;
                                    case 5:
                                        i19 = 5;
                                        break;
                                    case 6:
                                        i19 = 6;
                                        break;
                                    default:
                                        i19 = -1;
                                        break;
                                }
                            } else {
                                i19 = 42;
                            }
                        }
                        if (i19 != -1) {
                            return new Pair<>(Integer.valueOf(i19), 0);
                        }
                    }
                } catch (NumberFormatException unused3) {
                    a0.f.c("Ignoring malformed MP4A codec string: ", str2, "MediaCodecUtil");
                }
                return null;
            case 6:
                if (strArrSplit.length < 3) {
                    a0.f.c("Ignoring malformed VP9 codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
                try {
                    int i25 = Integer.parseInt(strArrSplit[1]);
                    int i26 = Integer.parseInt(strArrSplit[2]);
                    if (i25 == 0) {
                        i17 = 1;
                    } else if (i25 == 1) {
                        i17 = 2;
                    } else if (i25 != 2) {
                        i17 = i25 != 3 ? -1 : 8;
                    } else {
                        i17 = 4;
                    }
                    if (i17 == -1) {
                        a9.b.e(i25, "Unknown VP9 profile: ", "MediaCodecUtil");
                        return null;
                    }
                    if (i26 == 10) {
                        i18 = 1;
                    } else if (i26 == 11) {
                        i18 = 2;
                    } else if (i26 == 20) {
                        i18 = 4;
                    } else if (i26 == 21) {
                        i18 = 8;
                    } else if (i26 == 30) {
                        i18 = 16;
                    } else if (i26 == 31) {
                        i18 = 32;
                    } else if (i26 == 40) {
                        i18 = 64;
                    } else if (i26 == 41) {
                        i18 = 128;
                    } else if (i26 == 50) {
                        i18 = 256;
                    } else if (i26 != 51) {
                        switch (i26) {
                            case 60:
                                i18 = 2048;
                                break;
                            case 61:
                                i18 = 4096;
                                break;
                            case 62:
                                i18 = 8192;
                                break;
                            default:
                                i18 = -1;
                                break;
                        }
                    } else {
                        i18 = 512;
                    }
                    if (i18 != -1) {
                        return new Pair<>(Integer.valueOf(i17), Integer.valueOf(i18));
                    }
                    a9.b.e(i26, "Unknown VP9 level: ", "MediaCodecUtil");
                    return null;
                } catch (NumberFormatException unused4) {
                    a0.f.c("Ignoring malformed VP9 codec string: ", str2, "MediaCodecUtil");
                    return null;
                }
            default:
                return null;
        }
    }

    public static synchronized List<x5.e> d(String str, boolean z10, boolean z11) throws b {
        try {
            a aVar = new a(str, z10, z11);
            HashMap<a, List<x5.e>> map = f36777b;
            List<x5.e> list = map.get(aVar);
            if (list != null) {
                return list;
            }
            int i10 = j0.f21513a;
            ArrayList<x5.e> arrayListE = e(aVar, i10 >= 21 ? new e(z10, z11) : new d());
            if (z10 && arrayListE.isEmpty() && 21 <= i10 && i10 <= 23) {
                arrayListE = e(aVar, new d());
                if (!arrayListE.isEmpty()) {
                    p.f("MediaCodecUtil", "MediaCodecList API didn't list secure decoder for: " + str + ". Assuming: " + arrayListE.get(0).f36719a);
                }
            }
            a(str, arrayListE);
            List<x5.e> listUnmodifiableList = DesugarCollections.unmodifiableList(arrayListE);
            map.put(aVar, listUnmodifiableList);
            return listUnmodifiableList;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public static ArrayList<x5.e> e(a aVar, c cVar) throws b {
        String strB;
        boolean z10 = aVar.f36780b;
        try {
            ArrayList<x5.e> arrayList = new ArrayList<>();
            String str = aVar.f36779a;
            int iB = cVar.b();
            boolean zC = cVar.c();
            for (int i10 = 0; i10 < iB; i10++) {
                MediaCodecInfo mediaCodecInfoA = cVar.a(i10);
                int i11 = j0.f21513a;
                if (i11 < 29 || !mediaCodecInfoA.isAlias()) {
                    String name = mediaCodecInfoA.getName();
                    if (f(mediaCodecInfoA, name, zC, str) && (strB = b(mediaCodecInfoA, name, str)) != null) {
                        try {
                            MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfoA.getCapabilitiesForType(strB);
                            boolean zD = cVar.d("tunneled-playback", strB, capabilitiesForType);
                            boolean zE = cVar.e("tunneled-playback", capabilitiesForType);
                            boolean z11 = aVar.f36781c;
                            if ((z11 || !zE) && (!z11 || zD)) {
                                boolean zD2 = cVar.d("secure-playback", strB, capabilitiesForType);
                                boolean zE2 = cVar.e("secure-playback", capabilitiesForType);
                                if ((z10 || !zE2) && (!z10 || zD2)) {
                                    if (i11 >= 29) {
                                        mediaCodecInfoA.isHardwareAccelerated();
                                    } else {
                                        g(mediaCodecInfoA);
                                    }
                                    g(mediaCodecInfoA);
                                    if (i11 >= 29) {
                                        mediaCodecInfoA.isVendor();
                                    } else {
                                        String strU = cd.f.u(mediaCodecInfoA.getName());
                                        if (!strU.startsWith("omx.google.") && !strU.startsWith("c2.android.")) {
                                            strU.startsWith("c2.google.");
                                        }
                                    }
                                    if ((!zC || z10 != zD2) && (zC || z10)) {
                                        if (!zC && zD2) {
                                            arrayList.add(x5.e.f(name + ".secure", str, strB, capabilitiesForType, true));
                                            break;
                                        }
                                    } else {
                                        try {
                                            arrayList.add(x5.e.f(name, str, strB, capabilitiesForType, false));
                                        } catch (Exception e10) {
                                            e = e10;
                                            if (j0.f21513a > 23 || arrayList.isEmpty()) {
                                                p.b("MediaCodecUtil", "Failed to query codec " + name + " (" + strB + ")");
                                                throw e;
                                            }
                                            p.b("MediaCodecUtil", "Skipping codec " + name + " (failed to query capabilities)");
                                        }
                                    }
                                }
                            }
                        } catch (Exception e11) {
                            e = e11;
                        }
                    }
                }
            }
            return arrayList;
        } catch (Exception e12) {
            throw new b("Failed to query underlying media codecs", e12);
        }
    }

    public static boolean f(MediaCodecInfo mediaCodecInfo, String str, boolean z10, String str2) {
        if (mediaCodecInfo.isEncoder()) {
            return false;
        }
        if (!z10 && str.endsWith(".secure")) {
            return false;
        }
        int i10 = j0.f21513a;
        if (i10 < 21 && ("CIPAACDecoder".equals(str) || "CIPMP3Decoder".equals(str) || "CIPVorbisDecoder".equals(str) || "CIPAMRNBDecoder".equals(str) || "AACDecoder".equals(str) || "MP3Decoder".equals(str))) {
            return false;
        }
        if (i10 < 18 && "OMX.MTK.AUDIO.DECODER.AAC".equals(str)) {
            String str3 = j0.f21514b;
            if ("a70".equals(str3)) {
                return false;
            }
            if ("Xiaomi".equals(j0.f21515c) && str3.startsWith("HM")) {
                return false;
            }
        }
        if (i10 == 16 && "OMX.qcom.audio.decoder.mp3".equals(str)) {
            String str4 = j0.f21514b;
            if ("dlxu".equals(str4) || "protou".equals(str4) || "ville".equals(str4) || "villeplus".equals(str4) || "villec2".equals(str4) || str4.startsWith("gee") || "C6602".equals(str4) || "C6603".equals(str4) || "C6606".equals(str4) || "C6616".equals(str4) || "L36h".equals(str4) || "SO-02E".equals(str4)) {
                return false;
            }
        }
        if (i10 == 16 && "OMX.qcom.audio.decoder.aac".equals(str)) {
            String str5 = j0.f21514b;
            if ("C1504".equals(str5) || "C1505".equals(str5) || "C1604".equals(str5) || "C1605".equals(str5)) {
                return false;
            }
        }
        if (i10 < 24 && (("OMX.SEC.aac.dec".equals(str) || "OMX.Exynos.AAC.Decoder".equals(str)) && "samsung".equals(j0.f21515c))) {
            String str6 = j0.f21514b;
            if (str6.startsWith("zeroflte") || str6.startsWith("zerolte") || str6.startsWith("zenlte") || "SC-05G".equals(str6) || "marinelteatt".equals(str6) || "404SC".equals(str6) || "SC-04G".equals(str6) || "SCV31".equals(str6)) {
                return false;
            }
        }
        if (i10 <= 19 && "OMX.SEC.vp8.dec".equals(str) && "samsung".equals(j0.f21515c)) {
            String str7 = j0.f21514b;
            if (str7.startsWith("d2") || str7.startsWith("serrano") || str7.startsWith("jflte") || str7.startsWith("santos") || str7.startsWith("t0")) {
                return false;
            }
        }
        if (i10 <= 19 && j0.f21514b.startsWith("jflte") && "OMX.qcom.video.decoder.vp8".equals(str)) {
            return false;
        }
        return ("audio/eac3-joc".equals(str2) && "OMX.MTK.AUDIO.DECODER.DSPAC3".equals(str)) ? false : true;
    }

    public static boolean g(MediaCodecInfo mediaCodecInfo) {
        if (j0.f21513a >= 29) {
            return mediaCodecInfo.isSoftwareOnly();
        }
        String strU = cd.f.u(mediaCodecInfo.getName());
        if (strU.startsWith("arc.")) {
            return false;
        }
        if (strU.startsWith("omx.google.") || strU.startsWith("omx.ffmpeg.")) {
            return true;
        }
        if ((strU.startsWith("omx.sec.") && strU.contains(".sw.")) || strU.equals("omx.qcom.video.decoder.hevcswvdec") || strU.startsWith("c2.android.") || strU.startsWith("c2.google.")) {
            return true;
        }
        return (strU.startsWith("omx.") || strU.startsWith("c2.")) ? false : true;
    }

    public static int h() throws b {
        MediaCodecInfo.CodecProfileLevel[] codecProfileLevelArr;
        int i10;
        if (f36778c == -1) {
            int iMax = 0;
            List<x5.e> listD = d(MimeTypes.VIDEO_H264, false, false);
            x5.e eVar = listD.isEmpty() ? null : listD.get(0);
            if (eVar != null) {
                MediaCodecInfo.CodecCapabilities codecCapabilities = eVar.f36722d;
                if (codecCapabilities == null || (codecProfileLevelArr = codecCapabilities.profileLevels) == null) {
                    codecProfileLevelArr = new MediaCodecInfo.CodecProfileLevel[0];
                }
                int length = codecProfileLevelArr.length;
                int iMax2 = 0;
                while (iMax < length) {
                    int i11 = codecProfileLevelArr[iMax].level;
                    if (i11 != 1 && i11 != 2) {
                        switch (i11) {
                            case 8:
                            case 16:
                            case 32:
                                i10 = 101376;
                                break;
                            case 64:
                                i10 = 202752;
                                break;
                            case 128:
                            case 256:
                                i10 = 414720;
                                break;
                            case 512:
                                i10 = 921600;
                                break;
                            case 1024:
                                i10 = 1310720;
                                break;
                            case 2048:
                            case 4096:
                                i10 = InputConfigFlags.CFG_XMLID_TYPING;
                                break;
                            case 8192:
                                i10 = 2228224;
                                break;
                            case 16384:
                                i10 = 5652480;
                                break;
                            case 32768:
                            case 65536:
                                i10 = 9437184;
                                break;
                            case InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID /* 131072 */:
                            case InputConfigFlags.CFG_LAZY_PARSING /* 262144 */:
                            case 524288:
                                i10 = 35651584;
                                break;
                            default:
                                i10 = -1;
                                break;
                        }
                    } else {
                        i10 = 25344;
                    }
                    iMax2 = Math.max(i10, iMax2);
                    iMax++;
                }
                iMax = Math.max(iMax2, j0.f21513a >= 21 ? 345600 : 172800);
            }
            f36778c = iMax;
        }
        return f36778c;
    }
}
