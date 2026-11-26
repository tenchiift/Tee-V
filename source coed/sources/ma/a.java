package ma;

import android.annotation.TargetApi;
import android.text.TextUtils;
import android.util.Log;
import android.webkit.URLUtil;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public final class a {
    @TargetApi(9)
    public static String a(String str) {
        if (TextUtils.isEmpty(str)) {
            Pattern pattern = la.a.f27663a;
            if (TextUtils.isEmpty("url is null")) {
                return str;
            }
            Log.i("UriUtil", la.a.a("url is null"));
            return str;
        }
        try {
            if (URLUtil.isNetworkUrl(str)) {
                return new URL(str.replaceAll("[\\\\#]", "/")).getHost();
            }
            la.a.b("UriUtil", "url don't starts with http or https");
            return "";
        } catch (MalformedURLException e10) {
            la.a.b("UriUtil", "getHostByURI error  MalformedURLException : " + e10.getMessage());
            return "";
        }
    }
}
