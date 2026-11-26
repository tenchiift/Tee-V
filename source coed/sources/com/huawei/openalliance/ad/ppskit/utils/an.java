package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.feedback.AdditionalContext;
import com.huawei.openalliance.ad.ppskit.beans.feedback.ComplainAddInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout;
import com.huawei.openalliance.ad.ppskit.xt;

/* JADX INFO: loaded from: classes3.dex */
public class an {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18287a = "FeedbackUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static long f18288b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static long f18289c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18290d = 1500;

    public static String a(Context context, String str, String str2, String str3, int i10) {
        ContentRecord contentRecordA;
        if (i10 != 3) {
            try {
                contentRecordA = com.huawei.openalliance.ad.ppskit.r.a(context, str, str3, str2);
            } catch (Throwable th2) {
                lw.b(f18287a, "get add info err: %s", th2.getClass().getSimpleName());
                return "";
            }
        } else {
            contentRecordA = null;
        }
        ComplainAddInfo complainAddInfo = new ComplainAddInfo();
        AdditionalContext additionalContext = new AdditionalContext();
        Pair<String, Boolean> pairA = xt.a(context, str);
        complainAddInfo.a(pairA != null ? (String) pairA.first : ay.a());
        a(str3, i10, contentRecordA, additionalContext);
        additionalContext.e(da.a(bq.b(additionalContext)));
        additionalContext.c(str2);
        complainAddInfo.a(additionalContext);
        lw.b(f18287a, "add info: %s", additionalContext.toString());
        return bq.b(complainAddInfo);
    }

    private static void a(String str, int i10, ContentRecord contentRecord, AdditionalContext additionalContext) {
        additionalContext.b(str);
        if (contentRecord != null) {
            MetaData metaDataD = contentRecord.d();
            if (metaDataD != null && 3 != i10) {
                if (!de.a(metaDataD.c())) {
                    additionalContext.a(de.e(metaDataD.c()));
                }
                if (!br.a(metaDataD.K())) {
                    additionalContext.a(metaDataD.K());
                }
                if (!br.a(metaDataD.J())) {
                    additionalContext.b(metaDataD.J());
                }
            }
            if (3 == i10 || de.a(contentRecord.w())) {
                return;
            }
            additionalContext.d(contentRecord.w());
        }
    }

    public static boolean a() {
        if (Math.abs(System.currentTimeMillis() - f18288b) < 500 || Math.abs(System.currentTimeMillis() - f18289c) < ParticleRelativeLayout.f19375b) {
            return true;
        }
        f18288b = System.currentTimeMillis();
        return false;
    }

    public static void b() {
        f18289c = System.currentTimeMillis();
    }
}
