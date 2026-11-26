package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class tp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17904a = "MonitorUrlFomatter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17905b = "__HWPPSREQUESTID__";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17906c = "__TS__";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f17907d = 7;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17908e = "_";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f17909f = "-";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private kl f17910g;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f17911a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f17912b;

        public String a() {
            return this.f17911a;
        }

        public void a(String str) {
            this.f17911a = str;
        }

        public String b() {
            return this.f17912b;
        }

        public void b(String str) {
            this.f17912b = str;
        }
    }

    private tp(Context context) {
        this.f17910g = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
    }

    public static tp a(Context context) {
        return new tp(context);
    }

    private String a(String str) {
        String strI = this.f17910g.i(str);
        if (!TextUtils.isEmpty(strI)) {
            return strI;
        }
        String strReplaceAll = com.huawei.openalliance.ad.ppskit.utils.ay.a().replaceAll("-", "");
        this.f17910g.c(str, strReplaceAll);
        return strReplaceAll;
    }

    private String a(String str, int i10) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(a(str));
        stringBuffer.append(f17908e);
        stringBuffer.append(com.huawei.openalliance.ad.ppskit.utils.ax.a(com.huawei.openalliance.ad.ppskit.utils.cw.a(7)));
        stringBuffer.append(f17908e);
        stringBuffer.append(i10);
        return stringBuffer.toString();
    }

    private String a(String str, String str2) {
        String str3;
        String str4;
        if (TextUtils.isEmpty(str2)) {
            return a(str, 1);
        }
        try {
            int iLastIndexOf = str2.lastIndexOf(f17908e);
            if (iLastIndexOf <= 0 || iLastIndexOf >= str2.length() - 1) {
                str4 = "requestId format is illegal.";
            } else {
                int i10 = iLastIndexOf + 1;
                String strSubstring = str2.substring(i10);
                if (!TextUtils.isEmpty(strSubstring)) {
                    int i11 = Integer.parseInt(strSubstring) + 1;
                    StringBuffer stringBuffer = new StringBuffer();
                    stringBuffer.append((CharSequence) str2, 0, i10);
                    stringBuffer.append(i11);
                    return stringBuffer.toString();
                }
                str4 = "requestId format is illegal. seq is empty";
            }
            lw.b(f17904a, str4);
        } catch (NumberFormatException unused) {
            str3 = "seq has format exception:";
            lw.c(f17904a, str3);
        } catch (Exception unused2) {
            str3 = "increaseRequestIdSeqNum has exception";
            lw.c(f17904a, str3);
        }
        return a(str, 1);
    }

    private boolean a(long j) {
        return j != -111111 && j > 0;
    }

    public a a(String str, String str2, long j) {
        if (TextUtils.isEmpty(str2)) {
            lw.b(f17904a, " url is empty");
            return null;
        }
        a aVar = new a();
        aVar.f17911a = str2;
        String strA = a(str, 1);
        aVar.f17912b = strA;
        if (str2.indexOf(f17905b) > 0) {
            aVar.f17911a = str2.replace(f17905b, strA);
        }
        if (str2.indexOf(f17906c) > 0 && a(j)) {
            aVar.f17911a = str2.replace(f17906c, de.a(Long.valueOf(j)));
        }
        return aVar;
    }

    public a a(String str, String str2, String str3, long j) {
        if (TextUtils.isEmpty(str2)) {
            lw.b(f17904a, " url is empty");
            return null;
        }
        a aVar = new a();
        aVar.f17911a = str2;
        String strA = TextUtils.isEmpty(str3) ? a(str, 1) : a(str, str3);
        aVar.f17912b = strA;
        if (str2.indexOf(f17905b) > 0) {
            aVar.f17911a = str2.replace(f17905b, strA);
        }
        if (str2.indexOf(f17906c) > 0 && a(j)) {
            aVar.f17911a = str2.replace(f17906c, de.a(Long.valueOf(j)));
        }
        return aVar;
    }
}
