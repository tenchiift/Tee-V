package com.huawei.openalliance.ad.ppskit;

import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URLDecoder;
import java.util.HashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public class mr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16973a = "HttpGetRequest";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Pattern f16974b = Pattern.compile("GET /(.*) HTTP");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Pattern f16975c = Pattern.compile("Range: (.*)");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Pattern f16976d = Pattern.compile("bytes=(\\d+)");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f16977e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16978f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f16979g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f16980h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f16981i;

    private mr(String str) {
        lw.a(f16973a, "Media Player request header: %s", str);
        this.f16979g = d(str);
        String strC = c(str);
        if (de.a(strC)) {
            lw.d(f16973a, "parse uri failed, source is empty");
            return;
        }
        int iIndexOf = strC.indexOf(com.huawei.openalliance.ad.ppskit.constant.aw.f3do);
        try {
            this.f16978f = URLDecoder.decode(strC.substring(0, iIndexOf == -1 ? strC.length() : iIndexOf), "UTF-8");
        } catch (Throwable th2) {
            lw.d(f16973a, "decode failed error: %s", th2.getClass().getSimpleName());
        }
        if (iIndexOf != -1) {
            b(strC.substring(iIndexOf + 1));
            lw.a(f16973a, "url: %s, nonsense: %s", this.f16978f, this.f16980h);
        }
    }

    public static mr a(InputStream inputStream) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
        StringBuilder sb2 = new StringBuilder();
        while (true) {
            String line = bufferedReader.readLine();
            if (de.a(line)) {
                return new mr(sb2.toString());
            }
            sb2.append(line);
            sb2.append('\n');
        }
    }

    private void b(String str) {
        HashMap map = new HashMap();
        for (String str2 : str.split("&")) {
            String[] strArrSplit = str2.split(ContainerUtils.KEY_VALUE_DELIMITER);
            if (strArrSplit.length >= 2) {
                String str3 = strArrSplit[0];
                String str4 = strArrSplit[1];
                try {
                    map.put(str3, URLDecoder.decode(str4, "UTF-8"));
                } catch (Throwable th2) {
                    lw.d(f16973a, "decode failed error: %s for key = %s ,rawValue = %s", th2.getClass().getSimpleName(), str3, str4);
                }
            }
        }
        this.f16980h = (String) map.get(mm.f16941a);
        this.f16981i = (String) map.get("sha256");
    }

    private String c(String str) {
        Matcher matcher = f16974b.matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        throw new IllegalArgumentException("Invalid request, url not found");
    }

    private String d(String str) {
        Matcher matcher = f16975c.matcher(str);
        if (!matcher.find()) {
            lw.b(f16973a, "request header not have range");
            return "";
        }
        lw.b(f16973a, "request Range:" + matcher.group(1));
        return matcher.group(1);
    }

    public String a() {
        return this.f16979g;
    }

    public void a(String str) {
        this.f16981i = str;
    }

    public String b() {
        return this.f16978f;
    }

    public String c() {
        return this.f16980h;
    }

    public Long d() {
        Matcher matcher = f16976d.matcher(a());
        if (!matcher.find()) {
            return 0L;
        }
        lw.b(f16973a, "request Range bytes:" + matcher.group(1));
        return Long.valueOf(matcher.group(1));
    }

    public String e() {
        return this.f16981i;
    }
}
