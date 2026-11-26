package com.huawei.openalliance.ad.ppskit.sourcefetch;

import android.annotation.SuppressLint;
import android.content.Context;
import android.text.TextUtils;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.handlers.o;
import com.huawei.openalliance.ad.ppskit.io;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.da;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.r;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17606a = "SourceFetcherUtil";

    public static ContentResource a(SourceParam sourceParam) {
        String strA;
        Integer numF;
        int iIntValue;
        if (lw.a()) {
            lw.a(f17606a, "generateContentResource: %s", sourceParam.e());
        }
        try {
            ContentRecord contentRecordH = sourceParam.h();
            if (contentRecordH == null || TextUtils.isEmpty(contentRecordH.h())) {
                return null;
            }
            ContentResource contentResource = new ContentResource(contentRecordH);
            if (sourceParam.o()) {
                strA = a(sourceParam.e()) + ao.i(sourceParam.e());
            } else {
                strA = a(sourceParam.e());
            }
            contentResource.a(strA);
            Integer numF2 = de.f(contentRecordH.ar());
            if (numF2 == null) {
                numF2 = Integer.valueOf(io.a(contentRecordH.a()));
            }
            contentResource.b(numF2.intValue());
            contentResource.c(contentRecordH.e());
            String strR = contentRecordH.R();
            Integer numU = sourceParam.u();
            lw.a(f17606a, "content down method: %s, download source: %s", strR, numU);
            if (numU == null) {
                if (!de.a(strR) && (numF = de.f(strR)) != null) {
                    iIntValue = numF.intValue();
                }
                contentResource.d(sourceParam.j());
                contentResource.e(0);
                contentResource.e(sourceParam.n());
                contentResource.a(System.currentTimeMillis());
                return contentResource;
            }
            iIntValue = numU.intValue();
            contentResource.f(iIntValue);
            contentResource.d(sourceParam.j());
            contentResource.e(0);
            contentResource.e(sourceParam.n());
            contentResource.a(System.currentTimeMillis());
            return contentResource;
        } catch (Throwable th2) {
            q.e("generateContentResource ", f17606a, th2);
            return null;
        }
    }

    @SuppressLint({"NewApi"})
    public static String a(String str) {
        if (str == null) {
            return null;
        }
        String strA = da.a(str);
        return TextUtils.isEmpty(strA) ? String.valueOf(str.hashCode()) : strA;
    }

    public static void a(final Context context, String str, ip ipVar, final SourceParam sourceParam, final String str2) {
        if (ipVar == null || sourceParam == null) {
            return;
        }
        ipVar.h(context, str);
        ContentRecord contentRecordH = sourceParam.h();
        if (contentRecordH == null) {
            lw.b(f17606a, "updateOnCacheUri, contentRecord is null");
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sourcefetch.c.1
            @Override // java.lang.Runnable
            public void run() {
                o.a(context).a(c.a(sourceParam), str2);
            }
        }, 10, false);
        Integer numF = de.f(contentRecordH.ar());
        if (numF == null) {
            numF = Integer.valueOf(io.a(contentRecordH.a()));
        }
        ipVar.a(context, str, numF.intValue());
    }
}
