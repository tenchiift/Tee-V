package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.webkit.WebSettings;
import android.webkit.WebView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dt {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final Pattern f18656a = Pattern.compile("\\S*[?]\\S*");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final ArrayList<String> f18657b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Map<String, String> f18658c;

    static {
        ArrayList<String> arrayList = new ArrayList<>();
        f18657b = arrayList;
        HashMap map = new HashMap();
        f18658c = map;
        arrayList.add("html");
        arrayList.add("js");
        arrayList.add("png");
        arrayList.add("jpg");
        arrayList.add("svg");
        arrayList.add("gif");
        arrayList.add("css");
        map.put("html", "text/html");
        map.put("js", "application/x-javascript");
        map.put("png", "image/png");
        map.put("jpg", "application/octet-stream");
        map.put("svg", "image/svg+xml");
        map.put("gif", "image/gif");
        map.put("css", "text/css");
    }

    @SuppressLint({"SetJavaScriptEnabled"})
    public static void a(WebView webView) {
        WebSettings settings = webView.getSettings();
        settings.setLoadsImagesAutomatically(true);
        settings.setUseWideViewPort(true);
        settings.setLoadWithOverviewMode(true);
        settings.setJavaScriptEnabled(true);
        settings.setJavaScriptCanOpenWindowsAutomatically(true);
        settings.setAllowFileAccess(false);
        settings.setCacheMode(-1);
        settings.setSupportZoom(true);
        settings.setBuiltInZoomControls(true);
        settings.setDisplayZoomControls(false);
        settings.setGeolocationEnabled(false);
        settings.setAllowContentAccess(false);
    }

    public static boolean a(String str) {
        return f18657b.contains(c(str).toLowerCase(Locale.ENGLISH));
    }

    public static String b(String str) {
        return f18658c.get(c(str).toLowerCase(Locale.ENGLISH));
    }

    private static String c(String str) {
        Matcher matcher = f18656a.matcher(str);
        String[] strArrSplit = str.split("/");
        String str2 = strArrSplit[strArrSplit.length - 1];
        if (matcher.find()) {
            str2 = str2.split("\\?")[0];
        }
        String[] strArrSplit2 = str2.split("\\.");
        return strArrSplit2.length == 1 ? "" : strArrSplit2[strArrSplit2.length - 1];
    }
}
