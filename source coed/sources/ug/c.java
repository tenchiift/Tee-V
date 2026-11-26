package ug;

import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.HashSet;
import java.util.Locale;
import jh.j;
import kg.g3;
import ng.e;
import og.m;
import pg.p;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class c {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:100:0x0140  */
    /* JADX WARN: Code duplicated, block: B:103:0x0144  */
    /* JADX WARN: Code duplicated, block: B:106:0x014d  */
    /* JADX WARN: Code duplicated, block: B:108:0x0150  */
    /* JADX WARN: Code duplicated, block: B:110:0x0154 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x0060  */
    /* JADX WARN: Code duplicated, block: B:38:0x006b  */
    /* JADX WARN: Code duplicated, block: B:41:0x0072  */
    /* JADX WARN: Code duplicated, block: B:44:0x0082  */
    /* JADX WARN: Code duplicated, block: B:50:0x0096  */
    /* JADX WARN: Code duplicated, block: B:52:0x009e  */
    /* JADX WARN: Code duplicated, block: B:65:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:68:0x00d4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:72:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:75:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:79:0x0101  */
    /* JADX WARN: Code duplicated, block: B:82:0x0108  */
    /* JADX WARN: Code duplicated, block: B:86:0x0113  */
    /* JADX WARN: Code duplicated, block: B:87:0x0118  */
    /* JADX WARN: Code duplicated, block: B:91:0x0120  */
    /* JADX WARN: Code duplicated, block: B:94:0x0127  */
    /* JADX WARN: Code duplicated, block: B:96:0x0134  */
    /* JADX WARN: Code duplicated, block: B:97:0x013a  */
    /* JADX WARN: Code duplicated, block: B:99:0x013d  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Instruction removed from duplicated block: B:36:0x0060, please report this as an issue */
    public static String a(Uri uri, m mVar, e eVar, j jVar) {
        String strA;
        String path;
        String lastPathSegment;
        String strC;
        String strA2;
        qg.c cVar;
        String str;
        String str2;
        String strE0;
        if (eVar == null || (strA = eVar.a("sfl")) == null) {
            strA = jVar != null ? jVar.a("sfl") : null;
        }
        String strA3 = qg.c.a.a(strA);
        if (strA3 != null) {
            return strA3;
        }
        String scheme = uri.getScheme();
        if (scheme == null) {
            path = uri.getPath();
            if (path != null) {
                if (path.length() != 0) {
                    path = path.toLowerCase(Locale.getDefault());
                }
                if (!l.q(path, ".mpd", false) && !l.q(path, ".mpd/manifest", false)) {
                    if (!l.q(path, ".m3u8", false)) {
                        if (!l.q(path, ".ism", false) || l.q(path, ".isml", false) || l.q(path, ".ism/manifest", false) || l.q(path, ".isml/manifest", false)) {
                            if (!n.y(path, "format=mpd-time-csf", false)) {
                                if (n.y(path, "format=m3u8-csf", false)) {
                                    return "ss";
                                }
                            }
                        } else if (!l.w(path, "/ace/getstream", false)) {
                        }
                    }
                    return "hls";
                }
                return "mpd";
            }
            lastPathSegment = uri.getLastPathSegment();
            if (lastPathSegment != null) {
                if (lastPathSegment.length() != 0) {
                    lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                }
                strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                    if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                        if (!lastPathSegment.equals("mpegts")) {
                        }
                    }
                    return "mpd";
                }
            }
            if (mVar != null) {
                strC = mVar.C(eVar);
            } else {
                strC = null;
            }
            if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                    strA2 = qg.c.a.a(g3.f26787z3.y(true));
                    if (strA2 != null) {
                        cVar = new qg.c(strA2);
                    } else {
                        cVar = null;
                    }
                    if (cVar != null) {
                        str = cVar.f31815a;
                    } else {
                        str = null;
                    }
                    if (str != null ? str.equals(aw.f3do) : false) {
                        cVar = null;
                    }
                    str2 = cVar != null ? cVar.f31815a : null;
                    if (str2 != null) {
                        return str2;
                    }
                }
            }
            return "hls";
        }
        if (scheme.length() != 0) {
            scheme = scheme.toLowerCase(Locale.getDefault());
        }
        switch (scheme.hashCode()) {
            case 113262:
                if (scheme.equals("rtp")) {
                    return "rtp";
                }
                path = uri.getPath();
                if (path != null) {
                    if (path.length() != 0) {
                        path = path.toLowerCase(Locale.getDefault());
                    }
                    if (!l.q(path, ".mpd", false)) {
                        if (!l.q(path, ".m3u8", false)) {
                            if (l.q(path, ".ism", false)) {
                            }
                            if (!n.y(path, "format=mpd-time-csf", false)) {
                                if (n.y(path, "format=m3u8-csf", false)) {
                                    return "ss";
                                }
                            }
                            break;
                        }
                        return "hls";
                    }
                    return "mpd";
                }
                lastPathSegment = uri.getLastPathSegment();
                if (lastPathSegment != null) {
                    if (lastPathSegment.length() != 0) {
                        lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                    }
                    strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                    if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                        if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                            if (!lastPathSegment.equals("mpegts")) {
                            }
                        }
                        return "mpd";
                    }
                }
                if (mVar != null) {
                    strC = mVar.C(eVar);
                } else {
                    strC = null;
                }
                if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                    if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                        strA2 = qg.c.a.a(g3.f26787z3.y(true));
                        if (strA2 != null) {
                            cVar = new qg.c(strA2);
                        } else {
                            cVar = null;
                        }
                        if (cVar != null) {
                            str = cVar.f31815a;
                        } else {
                            str = null;
                        }
                        if (str != null ? str.equals(aw.f3do) : false) {
                            cVar = null;
                        }
                        if (cVar != null) {
                        }
                        if (str2 != null) {
                            return str2;
                        }
                    }
                }
                return "hls";
            case 115649:
                if (scheme.equals("udp")) {
                    return "udp";
                }
                path = uri.getPath();
                if (path != null) {
                    if (path.length() != 0) {
                        path = path.toLowerCase(Locale.getDefault());
                    }
                    if (!l.q(path, ".mpd", false)) {
                        if (!l.q(path, ".m3u8", false)) {
                            if (l.q(path, ".ism", false)) {
                            }
                            if (!n.y(path, "format=mpd-time-csf", false)) {
                                if (n.y(path, "format=m3u8-csf", false)) {
                                    return "ss";
                                }
                            }
                            break;
                        }
                        return "hls";
                    }
                    return "mpd";
                }
                lastPathSegment = uri.getLastPathSegment();
                if (lastPathSegment != null) {
                    if (lastPathSegment.length() != 0) {
                        lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                    }
                    strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                    if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                        if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                            if (!lastPathSegment.equals("mpegts")) {
                            }
                        }
                        return "mpd";
                    }
                }
                if (mVar != null) {
                    strC = mVar.C(eVar);
                } else {
                    strC = null;
                }
                if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                    if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                        strA2 = qg.c.a.a(g3.f26787z3.y(true));
                        if (strA2 != null) {
                            cVar = new qg.c(strA2);
                        } else {
                            cVar = null;
                        }
                        if (cVar != null) {
                            str = cVar.f31815a;
                        } else {
                            str = null;
                        }
                        if (str != null ? str.equals(aw.f3do) : false) {
                            cVar = null;
                        }
                        if (cVar != null) {
                        }
                        if (str2 != null) {
                            return str2;
                        }
                    }
                }
                return "hls";
            case 3511141:
                if (!scheme.equals("rtmp")) {
                    path = uri.getPath();
                    if (path != null) {
                        if (path.length() != 0) {
                            path = path.toLowerCase(Locale.getDefault());
                        }
                        if (!l.q(path, ".mpd", false)) {
                            if (!l.q(path, ".m3u8", false)) {
                                if (l.q(path, ".ism", false)) {
                                }
                                if (!n.y(path, "format=mpd-time-csf", false)) {
                                    if (n.y(path, "format=m3u8-csf", false)) {
                                        return "ss";
                                    }
                                }
                                break;
                            }
                            return "hls";
                        }
                        return "mpd";
                    }
                    lastPathSegment = uri.getLastPathSegment();
                    if (lastPathSegment != null) {
                        if (lastPathSegment.length() != 0) {
                            lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                        }
                        strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                        if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                            if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                                if (!lastPathSegment.equals("mpegts")) {
                                }
                            }
                            return "mpd";
                        }
                    }
                    if (mVar != null) {
                        strC = mVar.C(eVar);
                    } else {
                        strC = null;
                    }
                    if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                        if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                            strA2 = qg.c.a.a(g3.f26787z3.y(true));
                            if (strA2 != null) {
                                cVar = new qg.c(strA2);
                            } else {
                                cVar = null;
                            }
                            if (cVar != null) {
                                str = cVar.f31815a;
                            } else {
                                str = null;
                            }
                            if (str != null ? str.equals(aw.f3do) : false) {
                                cVar = null;
                            }
                            if (cVar != null) {
                            }
                            if (str2 != null) {
                                return str2;
                            }
                        }
                    }
                    return "hls";
                }
                break;
            case 3511327:
                if (scheme.equals("rtsp")) {
                    return "rtsp";
                }
                path = uri.getPath();
                if (path != null) {
                    if (path.length() != 0) {
                        path = path.toLowerCase(Locale.getDefault());
                    }
                    if (!l.q(path, ".mpd", false)) {
                        if (!l.q(path, ".m3u8", false)) {
                            if (l.q(path, ".ism", false)) {
                            }
                            if (!n.y(path, "format=mpd-time-csf", false)) {
                                if (n.y(path, "format=m3u8-csf", false)) {
                                    return "ss";
                                }
                            }
                            break;
                        }
                        return "hls";
                    }
                    return "mpd";
                }
                lastPathSegment = uri.getLastPathSegment();
                if (lastPathSegment != null) {
                    if (lastPathSegment.length() != 0) {
                        lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                    }
                    strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                    if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                        if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                            if (!lastPathSegment.equals("mpegts")) {
                            }
                        }
                        return "mpd";
                    }
                }
                if (mVar != null) {
                    strC = mVar.C(eVar);
                } else {
                    strC = null;
                }
                if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                    if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                        strA2 = qg.c.a.a(g3.f26787z3.y(true));
                        if (strA2 != null) {
                            cVar = new qg.c(strA2);
                        } else {
                            cVar = null;
                        }
                        if (cVar != null) {
                            str = cVar.f31815a;
                        } else {
                            str = null;
                        }
                        if (str != null ? str.equals(aw.f3do) : false) {
                            cVar = null;
                        }
                        if (cVar != null) {
                        }
                        if (str2 != null) {
                            return str2;
                        }
                    }
                }
                return "hls";
            default:
                path = uri.getPath();
                if (path != null) {
                    if (path.length() != 0) {
                        path = path.toLowerCase(Locale.getDefault());
                    }
                    if (!l.q(path, ".mpd", false)) {
                        if (!l.q(path, ".m3u8", false)) {
                            if (l.q(path, ".ism", false)) {
                            }
                            if (!n.y(path, "format=mpd-time-csf", false)) {
                                if (n.y(path, "format=m3u8-csf", false)) {
                                    return "ss";
                                }
                            }
                            break;
                        }
                        return "hls";
                    }
                    return "mpd";
                }
                lastPathSegment = uri.getLastPathSegment();
                if (lastPathSegment != null) {
                    if (lastPathSegment.length() != 0) {
                        lastPathSegment = lastPathSegment.toLowerCase(Locale.getDefault());
                    }
                    strE0 = n.e0('.', lastPathSegment, lastPathSegment);
                    if (!((HashSet) p.f31065b.getValue()).contains(strE0)) {
                        if (!kotlin.jvm.internal.l.a(strE0, "mpd")) {
                            if (!lastPathSegment.equals("mpegts")) {
                            }
                        }
                        return "mpd";
                    }
                }
                if (mVar != null) {
                    strC = mVar.C(eVar);
                } else {
                    strC = null;
                }
                if (!kotlin.jvm.internal.l.a(strC, "hls")) {
                    if (!kotlin.jvm.internal.l.a(strC, "ts")) {
                        strA2 = qg.c.a.a(g3.f26787z3.y(true));
                        if (strA2 != null) {
                            cVar = new qg.c(strA2);
                        } else {
                            cVar = null;
                        }
                        if (cVar != null) {
                            str = cVar.f31815a;
                        } else {
                            str = null;
                        }
                        if (str != null ? str.equals(aw.f3do) : false) {
                            cVar = null;
                        }
                        if (cVar != null) {
                        }
                        if (str2 != null) {
                            return str2;
                        }
                    }
                }
                return "hls";
        }
        return "ts";
    }
}
