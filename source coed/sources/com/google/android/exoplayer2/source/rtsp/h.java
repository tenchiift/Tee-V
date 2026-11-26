package com.google.android.exoplayer2.source.rtsp;

import c5.c1;
import d7.j0;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import q9.l0;
import q9.p;
import q9.r;
import q9.s;
import q9.t;
import q9.v;
import q9.v0;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f9926a = Pattern.compile("([A-Z_]+) (.*) RTSP/1\\.0");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f9927b = Pattern.compile("RTSP/1\\.0 (\\d+) (.+)");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f9928c = Pattern.compile("Content-Length:\\s?(\\d+)", 2);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f9929d = Pattern.compile("([\\w$\\-_.+]+)(?:;\\s?timeout=(\\d+))?");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f9930e = Pattern.compile("Digest realm=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\",\\s?(?:domain=\"(.+)\",\\s?)?nonce=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\"(?:,\\s?opaque=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\")?");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Pattern f9931f = Pattern.compile("Basic realm=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\"");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f9932g = new String(new byte[]{10});

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f9933h = new String(new byte[]{13, 10});

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f9934a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f9935b;

        public a(String str, String str2) {
            this.f9934a = str;
            this.f9935b = str2;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:10:0x003a  */
    public static l0 a(String str) {
        if (str == null) {
            r.b bVar = r.f31581b;
            return l0.f31543e;
        }
        r.a aVar = new r.a();
        int i10 = j0.f21513a;
        for (String str2 : str.split(",\\s?", -1)) {
            str2.getClass();
            int i11 = 11;
            switch (str2) {
                case "RECORD":
                    i11 = 8;
                    break;
                case "TEARDOWN":
                    i11 = 12;
                    break;
                case "GET_PARAMETER":
                    i11 = 3;
                    break;
                case "OPTIONS":
                    i11 = 4;
                    break;
                case "PLAY_NOTIFY":
                    i11 = 7;
                    break;
                case "PLAY":
                    i11 = 6;
                    break;
                case "REDIRECT":
                    i11 = 9;
                    break;
                case "SET_PARAMETER":
                    break;
                case "PAUSE":
                    i11 = 5;
                    break;
                case "SETUP":
                    i11 = 10;
                    break;
                case "ANNOUNCE":
                    i11 = 1;
                    break;
                case "DESCRIBE":
                    i11 = 2;
                    break;
                default:
                    throw new IllegalArgumentException();
            }
            aVar.b(Integer.valueOf(i11));
        }
        return aVar.c();
    }

    public static c b(String str) throws c1 {
        Matcher matcher = f9930e.matcher(str);
        if (!matcher.find()) {
            Matcher matcher2 = f9931f.matcher(str);
            if (!matcher2.matches()) {
                throw c1.b(null, "Invalid WWW-Authenticate header ".concat(str));
            }
            String strGroup = matcher2.group(1);
            strGroup.getClass();
            return new c(strGroup, 1, "", "");
        }
        String strGroup2 = matcher.group(1);
        strGroup2.getClass();
        String strGroup3 = matcher.group(3);
        strGroup3.getClass();
        String strGroup4 = matcher.group(4);
        int i10 = p9.f.f30916a;
        return new c(strGroup2, 2, strGroup3, strGroup4 != null ? strGroup4 : "");
    }

    public static l0 c(n6.i iVar) {
        r.a aVar = new r.a();
        Object[] objArr = {d(iVar.f28873b), iVar.f28872a, "RTSP/1.0"};
        int i10 = j0.f21513a;
        aVar.b(String.format(Locale.US, "%s %s %s", objArr));
        s<String, String> sVar = iVar.f28874c.f9875a;
        t<String, ? extends p<String>> tVar = sVar.f31595d;
        v vVarP = tVar.f31589b;
        if (vVarP == null) {
            vVarP = tVar.p();
            tVar.f31589b = vVarP;
        }
        v0 it = vVarP.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            r rVarB = sVar.b(str);
            for (int i11 = 0; i11 < rVarB.size(); i11++) {
                aVar.b(String.format(Locale.US, "%s: %s", str, rVarB.get(i11)));
            }
        }
        aVar.b("");
        aVar.b("");
        return aVar.c();
    }

    public static String d(int i10) {
        switch (i10) {
            case 1:
                return "ANNOUNCE";
            case 2:
                return "DESCRIBE";
            case 3:
                return "GET_PARAMETER";
            case 4:
                return "OPTIONS";
            case 5:
                return "PAUSE";
            case 6:
                return "PLAY";
            case 7:
                return "PLAY_NOTIFY";
            case 8:
                return "RECORD";
            case 9:
                return "REDIRECT";
            case 10:
                return "SETUP";
            case 11:
                return "SET_PARAMETER";
            case 12:
                return "TEARDOWN";
            default:
                throw new IllegalStateException();
        }
    }
}
