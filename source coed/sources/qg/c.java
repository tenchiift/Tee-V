package qg;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes4.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f31815a;

    public static final class a {
        /* JADX WARN: Code duplicated, block: B:27:0x0045 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:34:0x0056 A[RETURN] */
        public static String a(String str) {
            if (str == null) {
                return null;
            }
            switch (str.hashCode()) {
                case 3680:
                    return !str.equals("ss") ? aw.f3do : "ss";
                case 3711:
                    return !str.equals("ts") ? aw.f3do : "ts";
                case 103407:
                    if (str.equals("hls")) {
                        return "hls";
                    }
                    return aw.f3do;
                case 106447:
                    if (str.equals("m3u")) {
                        return "hls";
                    }
                    return aw.f3do;
                case 108321:
                    if (str.equals("mpd")) {
                        return "mpd";
                    }
                    return aw.f3do;
                case 113262:
                    return !str.equals("rtp") ? aw.f3do : "rtp";
                case 115649:
                    return !str.equals("udp") ? aw.f3do : "udp";
                case 3075986:
                    if (str.equals("dash")) {
                        return "mpd";
                    }
                    return aw.f3do;
                case 3299913:
                    if (str.equals("m3u8")) {
                        return "hls";
                    }
                    return aw.f3do;
                case 3511327:
                    return !str.equals("rtsp") ? aw.f3do : "rtsp";
                default:
                    return aw.f3do;
            }
        }
    }

    public static String a(String str) {
        return a0.a.b("SourceFormat(s=", str, ")");
    }

    public final boolean equals(Object obj) {
        if (obj instanceof c) {
            return l.a(this.f31815a, ((c) obj).f31815a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f31815a.hashCode();
    }

    public final String toString() {
        return a(this.f31815a);
    }
}
