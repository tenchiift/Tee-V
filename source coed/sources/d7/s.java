package d7;

import android.text.TextUtils;
import com.unity3d.services.core.device.MimeTypes;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.videolan.libvlc.media.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ArrayList<a> f21548a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f21549b = Pattern.compile("^mp4a\\.([a-zA-Z0-9]{2})(?:\\.([0-9]{1,2}))?$");

    public static final class a {
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f21550a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f21551b;

        public b(int i10, int i11) {
            this.f21550a = i10;
            this.f21551b = i11;
        }
    }

    public static String a(String str) {
        if (str == null) {
            return null;
        }
        for (String str2 : j0.M(str)) {
            String strD = d(str2);
            if (strD != null && j(strD)) {
                return strD;
            }
        }
        return null;
    }

    public static String b(String str, String str2) {
        if (str != null && str2 != null) {
            String[] strArrM = j0.M(str);
            StringBuilder sb2 = new StringBuilder();
            for (String str3 : strArrM) {
                if (str2.equals(d(str3))) {
                    if (sb2.length() > 0) {
                        sb2.append(",");
                    }
                    sb2.append(str3);
                }
            }
            if (sb2.length() > 0) {
                return sb2.toString();
            }
        }
        return null;
    }

    public static int c(String str, String str2) {
        b bVarF;
        str.getClass();
        switch (str) {
            case "audio/eac3-joc":
                return 18;
            case "audio/vnd.dts":
                return 7;
            case "audio/mp4a-latm":
                if (str2 == null || (bVarF = f(str2)) == null) {
                    return 0;
                }
                return e5.a.c(bVarF.f21551b);
            case "audio/ac3":
                return 5;
            case "audio/ac4":
                return 17;
            case "audio/eac3":
                return 6;
            case "audio/mpeg":
                return 9;
            case "audio/vnd.dts.hd":
                return 8;
            case "audio/true-hd":
                return 14;
            default:
                return 0;
        }
    }

    public static String d(String str) {
        b bVarF;
        String strE = null;
        if (str == null) {
            return null;
        }
        String strU = cd.f.u(str.trim());
        if (strU.startsWith("avc1") || strU.startsWith("avc3")) {
            return MimeTypes.VIDEO_H264;
        }
        if (strU.startsWith("hev1") || strU.startsWith("hvc1")) {
            return MimeTypes.VIDEO_H265;
        }
        if (strU.startsWith("dvav") || strU.startsWith("dva1") || strU.startsWith("dvhe") || strU.startsWith("dvh1")) {
            return "video/dolby-vision";
        }
        if (strU.startsWith("av01")) {
            return MimeTypes.VIDEO_AV1;
        }
        if (strU.startsWith("vp9") || strU.startsWith("vp09")) {
            return "video/x-vnd.on2.vp9";
        }
        if (strU.startsWith("vp8") || strU.startsWith("vp08")) {
            return "video/x-vnd.on2.vp8";
        }
        if (strU.startsWith("mp4a")) {
            if (strU.startsWith("mp4a.") && (bVarF = f(strU)) != null) {
                strE = e(bVarF.f21550a);
            }
            return strE == null ? "audio/mp4a-latm" : strE;
        }
        if (strU.startsWith("mha1")) {
            return "audio/mha1";
        }
        if (strU.startsWith("mhm1")) {
            return "audio/mhm1";
        }
        if (strU.startsWith("ac-3") || strU.startsWith("dac3")) {
            return "audio/ac3";
        }
        if (strU.startsWith("ec-3") || strU.startsWith("dec3")) {
            return "audio/eac3";
        }
        if (strU.startsWith("ec+3")) {
            return "audio/eac3-joc";
        }
        if (strU.startsWith("ac-4") || strU.startsWith("dac4")) {
            return "audio/ac4";
        }
        if (strU.startsWith("dtsc")) {
            return "audio/vnd.dts";
        }
        if (strU.startsWith("dtse")) {
            return "audio/vnd.dts.hd;profile=lbr";
        }
        if (strU.startsWith("dtsh") || strU.startsWith("dtsl")) {
            return "audio/vnd.dts.hd";
        }
        if (strU.startsWith("dtsx")) {
            return "audio/vnd.dts.uhd";
        }
        if (strU.startsWith("opus")) {
            return "audio/opus";
        }
        if (strU.startsWith("vorbis")) {
            return "audio/vorbis";
        }
        if (strU.startsWith("flac")) {
            return "audio/flac";
        }
        if (strU.startsWith("stpp")) {
            return "application/ttml+xml";
        }
        if (strU.startsWith("wvtt")) {
            return "text/vtt";
        }
        if (strU.contains("cea708")) {
            return "application/cea-708";
        }
        if (strU.contains("eia608") || strU.contains("cea608")) {
            return "application/cea-608";
        }
        ArrayList<a> arrayList = f21548a;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).getClass();
            if (strU.startsWith(null)) {
                break;
            }
        }
        return null;
    }

    public static String e(int i10) {
        if (i10 == 32) {
            return "video/mp4v-es";
        }
        if (i10 == 33) {
            return MimeTypes.VIDEO_H264;
        }
        if (i10 == 35) {
            return MimeTypes.VIDEO_H265;
        }
        if (i10 == 64) {
            return "audio/mp4a-latm";
        }
        if (i10 == 163) {
            return "video/wvc1";
        }
        if (i10 == 177) {
            return "video/x-vnd.on2.vp9";
        }
        if (i10 == 165) {
            return "audio/ac3";
        }
        if (i10 == 166) {
            return "audio/eac3";
        }
        switch (i10) {
            case 96:
            case 97:
            case 98:
            case 99:
            case 100:
            case 101:
                return "video/mpeg2";
            case 102:
            case 103:
            case 104:
                return "audio/mp4a-latm";
            case 105:
            case 107:
                return "audio/mpeg";
            case 106:
                return "video/mpeg";
            default:
                switch (i10) {
                    case 169:
                    case 172:
                        return "audio/vnd.dts";
                    case 170:
                    case 171:
                        return "audio/vnd.dts.hd";
                    case 173:
                        return "audio/opus";
                    case 174:
                        return "audio/ac4";
                    default:
                        return null;
                }
        }
    }

    public static b f(String str) {
        Matcher matcher = f21549b.matcher(str);
        if (!matcher.matches()) {
            return null;
        }
        String strGroup = matcher.group(1);
        strGroup.getClass();
        String strGroup2 = matcher.group(2);
        try {
            return new b(Integer.parseInt(strGroup, 16), strGroup2 != null ? Integer.parseInt(strGroup2) : 0);
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    public static String g(String str) {
        int iIndexOf;
        if (str == null || (iIndexOf = str.indexOf(47)) == -1) {
            return null;
        }
        return str.substring(0, iIndexOf);
    }

    public static int h(String str) {
        if (TextUtils.isEmpty(str)) {
            return -1;
        }
        if (j(str)) {
            return 1;
        }
        if (l(str)) {
            return 2;
        }
        if (k(str)) {
            return 3;
        }
        if ("application/id3".equals(str) || "application/x-emsg".equals(str) || "application/x-scte35".equals(str)) {
            return 5;
        }
        if ("application/x-camera-motion".equals(str)) {
            return 6;
        }
        ArrayList<a> arrayList = f21548a;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).getClass();
            if (str.equals(null)) {
                return 0;
            }
        }
        return -1;
    }

    public static String i(String str) {
        if (str == null) {
            return null;
        }
        for (String str2 : j0.M(str)) {
            String strD = d(str2);
            if (strD != null && l(strD)) {
                return strD;
            }
        }
        return null;
    }

    public static boolean j(String str) {
        return MimeTypes.BASE_TYPE_AUDIO.equals(g(str));
    }

    public static boolean k(String str) {
        return "text".equals(g(str)) || "application/cea-608".equals(str) || "application/cea-708".equals(str) || "application/x-mp4-cea-608".equals(str) || MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str) || "application/ttml+xml".equals(str) || "application/x-quicktime-tx3g".equals(str) || "application/x-mp4-vtt".equals(str) || "application/x-rawcc".equals(str) || "application/vobsub".equals(str) || "application/pgs".equals(str) || "application/dvbsubs".equals(str);
    }

    public static boolean l(String str) {
        return MimeTypes.BASE_TYPE_VIDEO.equals(g(str));
    }
}
