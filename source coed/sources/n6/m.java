package n6;

import android.net.Uri;
import c5.c1;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import d7.j0;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f28904a = Pattern.compile("([a-z])=\\s?(.+)");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f28905b = Pattern.compile("([0-9A-Za-z-]+)(?::(.*))?");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f28906c = Pattern.compile("(\\S+)\\s(\\S+)\\s(\\S+)\\s(\\S+)");

    public static l a(String str) throws c1 {
        String str2;
        l.a aVar = new l.a();
        String str3 = com.google.android.exoplayer2.source.rtsp.h.f9933h;
        if (!str.contains(str3)) {
            str3 = com.google.android.exoplayer2.source.rtsp.h.f9932g;
        }
        int i10 = j0.f21513a;
        String[] strArrSplit = str.split(str3, -1);
        int length = strArrSplit.length;
        a.C0286a c0286a = null;
        int i11 = 0;
        while (true) {
            r.a<a> aVar2 = aVar.f28894b;
            if (i11 >= length) {
                if (c0286a != null) {
                    try {
                        aVar2.b(c0286a.a());
                    } catch (IllegalArgumentException | IllegalStateException e10) {
                        throw c1.b(e10, null);
                    }
                }
                try {
                    return aVar.a();
                } catch (IllegalArgumentException | IllegalStateException e11) {
                    throw c1.b(e11, null);
                }
            }
            String str4 = strArrSplit[i11];
            if (!"".equals(str4)) {
                Matcher matcher = f28904a.matcher(str4);
                if (!matcher.matches()) {
                    throw c1.b(null, "Malformed SDP line: " + str4);
                }
                String strGroup = matcher.group(1);
                strGroup.getClass();
                String strGroup2 = matcher.group(2);
                strGroup2.getClass();
                switch (strGroup.hashCode()) {
                    case 97:
                        if (!strGroup.equals("a")) {
                            continue;
                        } else {
                            Matcher matcher2 = f28905b.matcher(strGroup2);
                            if (!matcher2.matches()) {
                                throw c1.b(null, "Malformed Attribute line: " + str4);
                            }
                            String strGroup3 = matcher2.group(1);
                            strGroup3.getClass();
                            String strGroup4 = matcher2.group(2);
                            int i12 = p9.f.f30916a;
                            String str5 = strGroup4 != null ? strGroup4 : "";
                            if (c0286a != null) {
                                c0286a.f28826e.put(strGroup3, str5);
                            } else {
                                aVar.f28893a.put(strGroup3, str5);
                            }
                        }
                        break;
                    case 98:
                        if (!strGroup.equals("b")) {
                            continue;
                        } else {
                            String[] strArrSplit2 = strGroup2.split(":\\s?", -1);
                            d7.a.b(strArrSplit2.length == 2);
                            int i13 = Integer.parseInt(strArrSplit2[1]);
                            if (c0286a != null) {
                                c0286a.f28827f = i13 * 1000;
                            } else {
                                aVar.f28895c = i13 * 1000;
                            }
                        }
                        break;
                    case 99:
                        if (!strGroup.equals("c")) {
                            continue;
                        } else if (c0286a != null) {
                            c0286a.f28829h = strGroup2;
                        } else {
                            aVar.f28900h = strGroup2;
                        }
                        break;
                    case 100:
                    case 102:
                    case 103:
                    case 104:
                    case 106:
                    case 108:
                    case 110:
                    case 113:
                    case 119:
                    case 120:
                    case 121:
                    default:
                        continue;
                    case 101:
                        if (!strGroup.equals("e")) {
                            continue;
                        } else {
                            aVar.f28902k = strGroup2;
                        }
                        break;
                    case 105:
                        if (!strGroup.equals("i")) {
                            continue;
                        } else if (c0286a != null) {
                            c0286a.f28828g = strGroup2;
                        } else {
                            aVar.j = strGroup2;
                        }
                        break;
                    case 107:
                        if (!strGroup.equals("k")) {
                            continue;
                        } else if (c0286a != null) {
                            c0286a.f28830i = strGroup2;
                        } else {
                            aVar.f28901i = strGroup2;
                        }
                        break;
                    case 109:
                        if (!strGroup.equals("m")) {
                            continue;
                        } else {
                            if (c0286a != null) {
                                try {
                                    aVar2.b(c0286a.a());
                                } catch (IllegalArgumentException | IllegalStateException e12) {
                                    throw c1.b(e12, null);
                                }
                            }
                            Matcher matcher3 = f28906c.matcher(strGroup2);
                            if (!matcher3.matches()) {
                                throw c1.b(null, "Malformed SDP media description line: ".concat(strGroup2));
                            }
                            String strGroup5 = matcher3.group(1);
                            strGroup5.getClass();
                            String strGroup6 = matcher3.group(2);
                            strGroup6.getClass();
                            String strGroup7 = matcher3.group(3);
                            strGroup7.getClass();
                            String strGroup8 = matcher3.group(4);
                            strGroup8.getClass();
                            try {
                                c0286a = new a.C0286a(Integer.parseInt(strGroup6), strGroup5, Integer.parseInt(strGroup8), strGroup7);
                            } catch (NumberFormatException e13) {
                                throw c1.b(e13, "Malformed SDP media description line: ".concat(strGroup2));
                            }
                        }
                        break;
                    case 111:
                        if (!strGroup.equals("o")) {
                            continue;
                        } else {
                            aVar.f28897e = strGroup2;
                        }
                        break;
                    case 112:
                        if (!strGroup.equals("p")) {
                            continue;
                        } else {
                            aVar.f28903l = strGroup2;
                        }
                        break;
                    case 114:
                        str2 = AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ;
                        break;
                    case 115:
                        if (!strGroup.equals("s")) {
                            continue;
                        } else {
                            aVar.f28896d = strGroup2;
                        }
                        break;
                    case 116:
                        if (!strGroup.equals("t")) {
                            continue;
                        } else {
                            aVar.f28898f = strGroup2;
                        }
                        break;
                    case 117:
                        if (!strGroup.equals("u")) {
                            continue;
                        } else {
                            aVar.f28899g = Uri.parse(strGroup2);
                        }
                        break;
                    case 118:
                        if (!strGroup.equals("v")) {
                            continue;
                        } else {
                            if (!"0".equals(strGroup2)) {
                                throw c1.b(null, "SDP version " + strGroup2 + " is not supported.");
                            }
                        }
                        break;
                    case 122:
                        str2 = "z";
                        break;
                }
                strGroup.equals(str2);
            }
            i11++;
        }
    }
}
