package com.huawei.openalliance.ad.ppskit.download;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.oh;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15421a = "DownloadUtil";

    public static class a extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15422a;

        public a(String str) {
            super("Url is redirected!");
            this.f15422a = str;
        }

        public String a() {
            return this.f15422a;
        }
    }

    public static long a(f fVar) {
        int iB = fVar.b();
        lw.a(f15421a, "responseCode:%s", Integer.valueOf(iB));
        if (206 == iB) {
            return a(fVar.a("Content-Range"));
        }
        if (200 == iB) {
            return fVar.c();
        }
        if (302 != iB) {
            return 0L;
        }
        throw new a(fVar.a("Location"));
    }

    public static long a(String str) {
        String str2;
        long j = -1;
        if (de.a(str) || !str.startsWith("bytes")) {
            return -1L;
        }
        int iIndexOf = str.indexOf(47);
        if (-1 != iIndexOf) {
            try {
                j = Long.parseLong(str.substring(iIndexOf + 1));
                if (lw.a()) {
                    lw.a(f15421a, "get new filelength by Content-Range:%s", Long.valueOf(j));
                }
                return j;
            } catch (NumberFormatException unused) {
                str2 = "getEntityLegth NumberFormatException";
            }
        } else {
            str2 = "getEntityLegth failed Content-Range";
        }
        lw.d(f15421a, str2);
        return j;
    }

    private static void a(Context context, String str, String str2) throws Throwable {
        ip ipVarA = im.a(context, str2);
        if (ip.c(str)) {
            ipVarA.h(context, str);
        } else {
            ao.c(new File(str));
        }
    }

    public static boolean a(Context context, DownloadTask downloadTask) throws Throwable {
        String str;
        String str2;
        lw.b(f15421a, "isDownloadedFileValid " + dp.a(downloadTask.o()));
        String strE = downloadTask.e();
        String strP = downloadTask.P();
        if (TextUtils.isEmpty(strP)) {
            strP = aw.hr;
        }
        String strC = ip.c(strE) ? im.a(context, strP).c(context, strE) : strE;
        if (TextUtils.isEmpty(strC)) {
            str = "isDownloadedFileValid - real path is empty";
        } else {
            if (a(downloadTask, strC)) {
                a(context, strE, strP);
                return true;
            }
            str = "isDownloadedFileValid - real file is invalid";
        }
        lw.b(f15421a, str);
        lw.b(f15421a, "check tmp file");
        String strF = downloadTask.f();
        if (!TextUtils.isEmpty(strF)) {
            File file = new File(strF);
            if (!a(downloadTask, strF)) {
                str2 = (file.length() >= downloadTask.g() && downloadTask.g() > 0) ? "isDownloadedFileValid - tmp file invalid" : "isDownloadedFileValid - tmp file rename failed";
            } else if (ao.a(context, file, strE, strP)) {
                return true;
            }
            lw.b(f15421a, str2);
            ao.a(context, strF);
        }
        return false;
    }

    private static boolean a(DownloadTask downloadTask, String str) {
        String str2;
        File file = new File(str);
        if (!ao.a(file)) {
            str2 = "isFileValid - dst file not exist";
        } else {
            if (!downloadTask.L()) {
                lw.a(f15421a, "no need to check Sha256");
                return true;
            }
            lw.a(f15421a, "need to check Sha256");
            if (ao.a(downloadTask.d(), file)) {
                return true;
            }
            str2 = "isFileValid - dst file not valid";
        }
        lw.c(f15421a, str2);
        return false;
    }

    public static HttpConnection b(f fVar) {
        HttpConnection httpConnection = new HttpConnection();
        if (fVar != null) {
            httpConnection.a(fVar.a(oh.f17223e));
        }
        return httpConnection;
    }
}
