package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.bx;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ax {
    private static final String Code = "StrUtil";
    private static final int I = 100;
    private static final String V = "^[0-9\\*\\+\\-\\.]*$";

    public static boolean B(String str) {
        if (str != null) {
            return str.startsWith(bx.HTTP.toString()) || str.startsWith(bx.HTTPS.toString());
        }
        return false;
    }

    public static String C(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        return str.contains("://") ? L(str) : a(str);
    }

    public static int Code(String str, int i10) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException e10) {
            ex.I(Code, "parseIntOrDefault exception: ".concat(e10.getClass().getSimpleName()));
            return i10;
        }
    }

    public static long Code(String str, long j) {
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException e10) {
            ex.I(Code, "parseLongOrDefault exception: ".concat(e10.getClass().getSimpleName()));
            return j;
        }
    }

    public static Float Code(String str, Float f10) {
        if (Code(str)) {
            return f10;
        }
        try {
            return Float.valueOf(str);
        } catch (NumberFormatException e10) {
            ex.Z(Code, "parseFloatOrDefault NumberFormatException:".concat(e10.getClass().getSimpleName()));
            return f10;
        }
    }

    private static String Code(long j) {
        float f10 = (j * 1.0f) / 1048576.0f;
        if (f10 < 0.1f) {
            f10 = 0.1f;
        }
        return String.format(Locale.getDefault(), "%.1f", Float.valueOf(f10));
    }

    public static String Code(Context context, int i10, String str, Object... objArr) {
        Resources resources = context.getResources();
        String string = null;
        try {
            if (cl.Code(context).Code()) {
                int identifier = resources.getIdentifier(str + "_zh", "string", context.getPackageName());
                string = objArr != null ? resources.getString(identifier, objArr) : resources.getString(identifier);
            }
        } catch (RuntimeException e10) {
            e = e10;
            ex.Z(Code, "getChinaString ".concat(e.getClass().getSimpleName()));
        } catch (Exception e11) {
            e = e11;
            ex.Z(Code, "getChinaString ".concat(e.getClass().getSimpleName()));
        }
        if (string == null) {
            return (objArr == null || objArr.length <= 0) ? resources.getString(i10) : resources.getString(i10, objArr);
        }
        return string;
    }

    public static String Code(Context context, long j) {
        if (context == null) {
            return "";
        }
        return context.getString(R.string.hiad_data_size_prompt, Code(j));
    }

    public static String Code(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        return V(bundle).toString();
    }

    public static String Code(Object obj) {
        if (obj instanceof String) {
            return (String) obj;
        }
        if (obj != null) {
            return String.valueOf(obj);
        }
        return null;
    }

    public static String Code(String str, Context context) {
        BufferedReader bufferedReader;
        Object th2;
        InputStream inputStreamOpen;
        AssetManager assets = context.getAssets();
        StringBuilder sb2 = new StringBuilder();
        try {
            inputStreamOpen = assets.open(str);
            try {
                bufferedReader = new BufferedReader(new InputStreamReader(inputStreamOpen, "UTF-8"));
                while (true) {
                    try {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        sb2.append(line);
                        sb2.append("\n");
                    } catch (Throwable th3) {
                        th2 = th3;
                        try {
                            ex.I(Code, "getStringFromAsset " + th2.getClass().getSimpleName());
                        } finally {
                            aw.Code(bufferedReader);
                            aw.Code((Closeable) inputStreamOpen);
                        }
                    }
                }
            } catch (Throwable th4) {
                th2 = th4;
                bufferedReader = null;
            }
        } catch (Throwable th5) {
            bufferedReader = null;
            th2 = th5;
            inputStreamOpen = null;
        }
        return sb2.toString();
    }

    public static String Code(List<String> list, String str) {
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

    public static boolean Code(String str) {
        return str == null || str.trim().length() == 0;
    }

    public static boolean Code(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return false;
        }
        return TextUtils.equals(str, str2);
    }

    public static boolean Code(Set<String> set, String str) {
        if (!ad.Code(set) && !TextUtils.isEmpty(str)) {
            return set.contains(str);
        }
        ex.Code(Code, "ModelList or ModelName is empty");
        return true;
    }

    public static boolean D(String str) {
        return !TextUtils.isEmpty(str) && Pattern.matches(V, str) && str.length() < 100;
    }

    public static Integer F(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            return Integer.valueOf(str);
        } catch (NumberFormatException e10) {
            ex.Z(Code, "toInteger NumberFormatException:".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static Long I(String str) {
        if (Code(str)) {
            return null;
        }
        try {
            return Long.valueOf(str);
        } catch (NumberFormatException e10) {
            ex.Z(Code, "toLong NumberFormatException:".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    private static Object I(Object obj) {
        if (obj instanceof Bundle) {
            return V((Bundle) obj);
        }
        try {
            return JSONObject.wrap(obj);
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("wrap Exception:", Code, th2);
            return JSONObject.NULL;
        }
    }

    private static String L(String str) {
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
                sb2.append((CharSequence) lastPathSegment, 0, 3);
            } else if (length > 1) {
                sb2.append((CharSequence) lastPathSegment, 0, length - 1);
            }
        }
        sb2.append("******");
        return sb2.toString();
    }

    public static String S(String str) {
        if (Code(str)) {
            return str;
        }
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (UnsupportedEncodingException unused) {
            ex.Z(Code, "unsupport encoding");
            return null;
        }
    }

    public static String V(Object obj) {
        return obj == null ? "null" : "not null";
    }

    public static String V(String str) {
        String str2;
        if (Code(str)) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (UnsupportedEncodingException unused) {
            str2 = "unsupport encoding";
            ex.Z(Code, str2);
            return null;
        } catch (Exception unused2) {
            str2 = "decode error";
            ex.Z(Code, str2);
            return null;
        }
    }

    public static JSONObject V(Bundle bundle) {
        if (bundle == null) {
            return new JSONObject();
        }
        Set<String> setKeySet = bundle.keySet();
        JSONObject jSONObject = new JSONObject();
        for (String str : setKeySet) {
            try {
                jSONObject.put(str, I(bundle.get(str)));
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("converBundleToJson Exception:", Code, th2);
            }
        }
        return jSONObject;
    }

    public static String Z(String str) {
        if (str == null) {
            return null;
        }
        return str.replace("\"", "\\\"");
    }

    private static String a(String str) {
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
