package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.res.Resources;
import android.net.Uri;
import android.text.TextUtils;
import android.webkit.URLUtil;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class de {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18606b = "StringUtils";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18607c = "156";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18608d = 1024;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18609e = 1048576;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static Pattern f18610f = Pattern.compile("[0-9]*");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f18605a = Pattern.compile("(\\\\u(\\p{XDigit}{4}))");

    public static float a(String str, float f10) {
        if (TextUtils.isEmpty(str)) {
            return f10;
        }
        try {
            return Float.parseFloat(str);
        } catch (NumberFormatException e10) {
            lw.c(f18606b, "parseFloatOrDefault exception: ".concat(e10.getClass().getSimpleName()));
            return f10;
        }
    }

    public static long a(String str, long j) {
        if (TextUtils.isEmpty(str)) {
            return j;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException e10) {
            lw.c(f18606b, "parseIntOrDefault exception: ".concat(e10.getClass().getSimpleName()));
            return j;
        }
    }

    public static String a(Context context) {
        return (context != null && ag.a(context).b()) ? com.huawei.openalliance.ad.ppskit.constant.aw.gP : "";
    }

    public static String a(Context context, int i10, String str, Object... objArr) {
        Resources resources = context.getResources();
        String string = null;
        try {
            if (com.huawei.openalliance.ad.ppskit.s.a(context).a()) {
                int identifier = resources.getIdentifier(str + "_zh", "string", context.getPackageName());
                string = objArr != null ? resources.getString(identifier, objArr) : resources.getString(identifier);
            }
        } catch (RuntimeException e10) {
            e = e10;
            lw.d(f18606b, "getChinaString ".concat(e.getClass().getSimpleName()));
        } catch (Exception e11) {
            e = e11;
            lw.d(f18606b, "getChinaString ".concat(e.getClass().getSimpleName()));
        }
        if (string == null) {
            return (objArr == null || objArr.length <= 0) ? resources.getString(i10) : resources.getString(i10, objArr);
        }
        return string;
    }

    public static String a(Context context, long j) {
        return context == null ? "" : context.getString(R.string.hiad_data_size_prompt, ao.a(j));
    }

    public static String a(Context context, String str) {
        if (!TextUtils.isEmpty(str) && context != null) {
            Resources resources = context.getResources();
            try {
                return resources.getString(resources.getIdentifier(str, "string", context.getPackageName()));
            } catch (Throwable th2) {
                lw.d(f18606b, "getStringResource exception %s ", th2.getClass().getSimpleName());
            }
        }
        return "";
    }

    public static String a(Object obj) {
        if (obj instanceof String) {
            return (String) obj;
        }
        if (obj != null) {
            return String.valueOf(obj);
        }
        return null;
    }

    public static String a(String str, int i10) {
        if (!a(str) && str.length() > i10) {
            int length = str.length();
            for (int i11 = 0; i11 < i10; i11++) {
                int i12 = length - 1;
                str = str.substring(i12) + str.substring(0, i12);
            }
        }
        return str;
    }

    public static String a(String str, Context context) throws IOException {
        InputStream inputStreamOpen = context.getAssets().open(str);
        StringBuilder sb2 = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStreamOpen, "UTF-8"));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb2.append(line + "\n");
            }
        } catch (IOException e10) {
            lw.d(f18606b, "getStringFromAsset, " + e10.getClass().getSimpleName());
        } finally {
            inputStreamOpen.close();
        }
        return sb2.toString();
    }

    public static String a(List<String> list, String str) {
        StringBuilder sb2 = new StringBuilder();
        if (list != null && !list.isEmpty()) {
            boolean z10 = true;
            for (String str2 : list) {
                if (!z10) {
                    sb2.append(str);
                }
                sb2.append(str2);
                z10 = false;
            }
        }
        return sb2.toString();
    }

    public static String a(List<String> list, String str, String str2) {
        StringBuilder sb2 = new StringBuilder();
        if (list != null && !list.isEmpty()) {
            boolean z10 = true;
            for (String str3 : list) {
                if (!z10) {
                    sb2.append(str);
                }
                sb2.append(str2);
                sb2.append(str3);
                sb2.append(str2);
                z10 = false;
            }
        }
        return sb2.toString();
    }

    public static String a(byte[] bArr) throws Throwable {
        ByteArrayInputStream byteArrayInputStream;
        ByteArrayOutputStream byteArrayOutputStream;
        ByteArrayOutputStream byteArrayOutputStream2 = null;
        if (bArr == null) {
            return null;
        }
        try {
            if (bArr.length == 0) {
                dd.a((Closeable) null);
                dd.a((Closeable) null);
                return null;
            }
            byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                byteArrayInputStream = new ByteArrayInputStream(bArr);
                try {
                    try {
                        GZIPInputStream gZIPInputStream = new GZIPInputStream(byteArrayInputStream);
                        byte[] bArr2 = new byte[256];
                        while (true) {
                            int i10 = gZIPInputStream.read(bArr2);
                            if (i10 < 0) {
                                String string = byteArrayOutputStream.toString("UTF-8");
                                dd.a(byteArrayOutputStream);
                                dd.a((Closeable) byteArrayInputStream);
                                return string;
                            }
                            byteArrayOutputStream.write(bArr2, 0, i10);
                            th = th;
                            byteArrayOutputStream2 = byteArrayOutputStream;
                            dd.a(byteArrayOutputStream2);
                            dd.a((Closeable) byteArrayInputStream);
                            throw th;
                        }
                    } catch (IOException e10) {
                        e = e10;
                        lw.d("gzip compress error.", e.getMessage());
                        dd.a(byteArrayOutputStream);
                        dd.a((Closeable) byteArrayInputStream);
                        return null;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (IOException e11) {
                e = e11;
                byteArrayInputStream = null;
            } catch (Throwable th3) {
                th = th3;
                byteArrayInputStream = null;
            }
        } catch (IOException e12) {
            e = e12;
            byteArrayOutputStream = null;
            byteArrayInputStream = null;
        } catch (Throwable th4) {
            th = th4;
            byteArrayInputStream = null;
        }
        lw.d("gzip compress error.", e.getMessage());
        dd.a(byteArrayOutputStream);
        dd.a((Closeable) byteArrayInputStream);
        return null;
    }

    public static List<String> a(String str, String str2) {
        return TextUtils.isEmpty(str) ? Collections.EMPTY_LIST : new ArrayList(Arrays.asList(str.split(str2)));
    }

    public static void a(StringBuilder sb2, char c10) {
        if (sb2 != null && sb2.lastIndexOf(String.valueOf(c10)) == sb2.length() - 1) {
            sb2.deleteCharAt(sb2.length() - 1);
        }
    }

    public static boolean a(String str) {
        return str == null || str.trim().length() == 0;
    }

    public static int b(String str, int i10) {
        try {
            Integer numF = f(str);
            return numF == null ? i10 : numF.intValue();
        } catch (Throwable th2) {
            a9.b.f("toInteger ex:", f18606b, th2);
            return i10;
        }
    }

    public static Integer b(Object obj) {
        if (obj == null) {
            return null;
        }
        return obj instanceof Integer ? (Integer) obj : f(obj.toString());
    }

    public static String b(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        return str.contains("://") ? r(str) : s(str);
    }

    public static String b(String str, String str2) {
        return (TextUtils.isEmpty(str) || str2 == null || str.lastIndexOf(str2) != str.length() - 1) ? str : androidx.appcompat.widget.z.d(1, 0, str);
    }

    public static int c(String str, int i10) {
        if (TextUtils.isEmpty(str)) {
            return i10;
        }
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException e10) {
            lw.c(f18606b, "parseIntOrDefault exception: ".concat(e10.getClass().getSimpleName()));
            return i10;
        }
    }

    public static String c(Object obj) {
        return obj == null ? "null" : "not null";
    }

    public static String c(String str) {
        if (str == null) {
            return null;
        }
        return str.replace("\"", "\\\"");
    }

    public static boolean c(String str, String str2) {
        if (!TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str) && (str.startsWith(et.f14871a) || str.startsWith(et.f14872b))) {
            String[] strArrSplit = str2.split(",");
            String strJ = j(str);
            lw.b(f18606b, "host:" + strJ);
            if (!TextUtils.isEmpty(strJ)) {
                return Arrays.asList(strArrSplit).contains(strJ);
            }
        }
        return false;
    }

    public static String d(String str) {
        if (a(str)) {
            return str;
        }
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Throwable th2) {
            lw.d(f18606b, "unsupport encoding, err: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static boolean d(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return false;
        }
        return TextUtils.equals(str, str2);
    }

    public static String e(String str) {
        if (a(str)) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (Throwable th2) {
            lw.d(f18606b, "unsupport decoding, err: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static Integer f(String str) {
        if (a(str)) {
            return null;
        }
        try {
            return Integer.valueOf(str);
        } catch (NumberFormatException e10) {
            lw.d(f18606b, "toInteger NumberFormatException:".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static Integer g(String str) {
        try {
            return Integer.valueOf((int) Double.parseDouble(str));
        } catch (Exception e10) {
            lw.d(f18606b, "parseStringToInt ex:".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static Long h(String str) {
        if (a(str)) {
            return null;
        }
        try {
            return Long.valueOf(str);
        } catch (NumberFormatException e10) {
            lw.d(f18606b, "toLong NumberFormatException:".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static boolean i(String str) {
        if (str != null) {
            return str.startsWith(et.f14871a) || str.startsWith(et.f14872b);
        }
        return false;
    }

    public static String j(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            if (!URLUtil.isNetworkUrl(str)) {
                lw.c(f18606b, "url don't starts with http or https");
                return null;
            }
            if (str.contains("{")) {
                str = str.replaceAll("\\{", "");
            }
            if (str.contains("}")) {
                str = str.replaceAll("\\}", "");
            }
            return new URI(str).getHost();
        } catch (URISyntaxException e10) {
            lw.d(f18606b, "getHostByURI error : ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static String k(String str) {
        return TextUtils.isEmpty(str) ? str : str.toUpperCase(Locale.ENGLISH);
    }

    public static String l(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        int length = str.length();
        if (length <= 3) {
            if (length > 1) {
                str = str.substring(0, length - 1);
            }
            sb2.append(str);
            sb2.append("******");
        } else {
            int i10 = (length / 5) + 1;
            String strSubstring = str.substring(0, Math.min(3, i10));
            String strSubstring2 = str.substring(length - Math.min(3, i10));
            sb2.append(strSubstring);
            sb2.append("******");
            sb2.append(strSubstring2);
        }
        return sb2.toString();
    }

    public static String m(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            return t.a(str.getBytes("UTF-8"));
        } catch (Throwable th2) {
            lw.c(f18606b, "base64Encode Exception: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static String n(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        try {
            if (str.length() > 100) {
                str = str.substring(0, 100);
            }
            return t.a(str.getBytes("UTF-8"));
        } catch (Throwable th2) {
            lw.c(f18606b, "formatInput Exception: %s", th2.getClass().getSimpleName());
            return "";
        }
    }

    public static String o(String str) {
        String str2;
        if (a(str)) {
            return null;
        }
        String[] strArrSplit = str.split("\\.");
        if (strArrSplit.length <= 1) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(strArrSplit[0]);
        for (int i10 = 1; i10 < strArrSplit.length; i10++) {
            if (i10 >= 3 || strArrSplit[i10].length() != 1) {
                str2 = strArrSplit[i10];
            } else {
                sb2.append("0");
                str2 = strArrSplit[i10];
            }
            sb2.append(str2);
        }
        return sb2.toString();
    }

    public static boolean p(String str) {
        return f18610f.matcher(str).matches();
    }

    public static String q(String str) {
        Matcher matcher = f18605a.matcher(str);
        while (matcher.find()) {
            char c10 = (char) Integer.parseInt(matcher.group(2), 16);
            str = str.replace(matcher.group(1), c10 + "");
        }
        return str;
    }

    private static String r(String str) {
        String strSubstring;
        StringBuilder sb2 = new StringBuilder();
        Uri uri = Uri.parse(str);
        String scheme = uri.getScheme();
        if (scheme != null) {
            sb2.append(scheme);
            sb2.append("://");
        }
        String lastPathSegment = uri.getLastPathSegment();
        if (lastPathSegment == null) {
            lastPathSegment = uri.getHost();
        } else {
            sb2.append("******/");
        }
        if (lastPathSegment != null) {
            int length = lastPathSegment.length();
            if (length > 3) {
                strSubstring = lastPathSegment.substring(0, 3);
            } else if (length > 1) {
                strSubstring = lastPathSegment.substring(0, length - 1);
            }
            sb2.append(strSubstring);
        }
        sb2.append("******");
        return sb2.toString();
    }

    private static String s(String str) {
        int i10;
        int iLastIndexOf = str.lastIndexOf("/");
        if (iLastIndexOf >= 0 && (i10 = iLastIndexOf + 1) < str.length()) {
            str = str.substring(i10);
        }
        int length = str.length();
        if (length > 3) {
            return str.substring(0, 3) + "******";
        }
        if (length <= 1) {
            return "******";
        }
        return str.substring(0, length - 1) + "******";
    }
}
