package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.huawei.openalliance.ad.ppskit.constant.fp;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ad {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18146a = "CountryConfig";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final List<String> f18147b = Arrays.asList("CN");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final List<String> f18148c = Arrays.asList("AE", "AF", "AG", "AI", "AM", "AO", "AR", "AS", "AW", "AZ", "BB", "BD", "BF", "BH", "BI", "BJ", "BL", "BM", "BN", "BO", "BR", "BS", "BT", "BW", "BY", "BZ", "CC", "CD", "CG", "CI", "CK", "CL", "CM", "CO", "CR", "CV", "CX", "DJ", "DM", "DO", "DZ", "EC", "EG", "ER", "ET", "FJ", "FM", "GA", "GD", "GE", "GF", "GH", "GM", "GN", "GP", "GQ", "GT", "GU", "GW", "GY", "HK", "HN", "HT", DTDParser.TYPE_ID, "IN", "IQ", "JM", "JO", "KE", "KG", "KH", "KI", "KM", "KN", "KW", "KY", "KZ", "LA", "LB", "LC", "LK", "LR", "LS", "LY", "MA", "MG", "MH", "ML", "MM", "MN", "MO", "MP", "MQ", "MR", "MS", "MU", "MV", "MW", "MX", "MY", "MZ", "NA", "NC", "NE", "NF", "NG", "NI", "NP", "NR", "NU", "OM", fp.f14996d, "PE", "PF", "PG", "PH", "PK", "PN", "PR", "PS", "PW", "PY", "QA", "RE", "RW", "SA", "SB", "SC", "SG", "SL", "SN", "SO", "SR", "SS", "ST", "SV", "SZ", "TC", "TD", "TG", "TH", "TJ", "TK", "TL", "TM", "TN", "TO", "TT", "TV", "TW", "TZ", "UG", "UY", "UZ", "VG", "VI", "VN", "VU", "WF", "WS", "YT", "ZA", "ZM", "ZW", "JP", "KR");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final List<String> f18149d = Arrays.asList("AD", "AL", "AT", "AU", "BA", "BE", "BG", "BQ", "CA", "CH", "CY", "CZ", "DE", "DK", "EE", "ES", "FI", "FO", "FR", "GB", "GI", "GL", "GR", "HR", "HU", "IE", "IL", "IS", "IT", "UA", "VC", "LI", "LT", "LU", "LV", "MC", "MD", "ME", "MK", "MT", "NL", "NO", "NZ", "PL", "PT", "RO", "RS", "SE", "SI", "SK", "SM", "SX", "TR");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final List<String> f18150e = Arrays.asList("RU");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final List<String> f18151f = Arrays.asList("AX", "AL", "DZ", "AS", "AD", "AI", "AG", "AR", "AM", "AW", "AU", "AT", "AZ", "BH", "BB", "BY", "BE", "BZ", "BD", "BJ", "BM", "BT", "BO", "BA", "BW", "BR", "BN", "BG", "BF", "BI", "KH", "CM", "CA", "KY", "CF", "TD", "CL", "CX", "CC", "CO", "KM", "CG", "CD", "CK", "CR", "CI", "HR", "CY", "CZ", "DK", "DJ", "DM", "EC", "EG", "SV", "GQ", "EE", "ET", "FK", "FO", "FI", "FR", "GF", "PF", "GA", "GM", "GE", "DE", "GH", "GI", "GR", "GL", "GD", "GP", "GU", "GT", "GG", "GN", "GW", "GY", "HT", "VA", "HN", "HU", "IS", "IN", DTDParser.TYPE_ID, "IE", "IM", "IL", "IT", "JM", "JP", "JE", "JO", "KZ", "KE", "KI", "KR", "YK", "KW", "KG", "LA", "LV", "LB", "LS", "LR", "LI", "LT", "LU", "MG", "MW", "MY", "MV", "ML", "MT", "MH", "MQ", "MR", "MU", "YT", "MX", "FM", "MD", "MC", "MN", "ME", "MS", "MA", "MZ", "MM", "NA", "NR", "NP", "NL", "AN", "NC", "NZ", "NI", "NE", "NG", "NU", "NF", "MP", "NO", "OM", "PK", "PW", "PS", fp.f14996d, "PG", "PY", "PE", "PH", "PN", "PL", "PT", "PR", "QA", "RO", "RU", "RW", "BL", "SH", "KN", "LC", "MF", "VC", "WS", "SM", "ST", "SA", "SN", "RS", "SC", "SL", "SG", "SX", "SK", "SI", "SB", "SO", "ZA", "SS", "ES", "LK", "SR", "SZ", "SE", "CH", "TJ", "TZ", "TH", "BS", "AE", "TL", "TG", "TK", "TO", "TT", "TN", "TR", "TM", "TC", "TV", "UG", "UA", "GB", "UY", "UZ", "VU", "VE", "VN", "VG", "VI", "WF", "YE", "ZM", "ZW", "US", "AO", "AF", "LY", "IQ", "CV", "ER", "HK", "MO", "MK", "PM", "SJ", "TW", "IC", "BQ", "RE", "EA", "FJ", "PM", "DO");

    private static String a(String[] strArr, int i10) {
        if (strArr == null) {
            return null;
        }
        if (i10 < strArr.length) {
            return strArr[i10];
        }
        lw.d(f18146a, "index is out of array, index: " + i10);
        return null;
    }

    public static boolean a(String str) {
        return f18151f.contains(de.k(str));
    }

    public static boolean a(String str, String[] strArr) {
        return a(str, strArr, 0, f18147b);
    }

    private static boolean a(String str, String[] strArr, int i10, List<String> list) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f18146a, "countryCode is empty");
            return false;
        }
        String upperCase = str.toUpperCase(Locale.ENGLISH);
        String strA = a(strArr, i10);
        if (!de.a(strA)) {
            list = Arrays.asList(strA.split(","));
        }
        return list.contains(upperCase);
    }

    public static boolean b(String str, String[] strArr) {
        return a(str, strArr, 1, f18148c);
    }

    public static boolean c(String str, String[] strArr) {
        return a(str, strArr, 2, f18149d);
    }

    public static boolean d(String str, String[] strArr) {
        return a(str, strArr, 3, f18150e);
    }
}
