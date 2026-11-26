package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.constant.ErrorCode;
import com.huawei.openalliance.ad.ppskit.constant.ci;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ap {
    public static int a(AdContentRsp adContentRsp, ContentRecord contentRecord, String str, int i10, long j, List<ContentRecord> list) {
        if (adContentRsp == null) {
            return -1;
        }
        if (!a(adContentRsp.b())) {
            return adContentRsp.b() + ErrorCode.ERROR_PPS_SERVER_FAILED;
        }
        if (contentRecord == null) {
            return a(str, i10, j, list) + 30000;
        }
        return 200;
    }

    private static int a(String str, int i10, long j, List<ContentRecord> list) {
        ContentRecord next;
        if (TextUtils.isEmpty(str)) {
            return 4;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            Iterator<ContentRecord> it = list.iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                if (next != null && str.equals(next.h())) {
                    break;
                }
            }
        } else {
            next = null;
            break;
        }
        if (next == null) {
            return 6;
        }
        int iQ = next.q();
        int iP = next.p();
        if (i10 == 0 && (next.z() == 12 || iP <= iQ)) {
            return 2;
        }
        if (i10 == 1 && next.z() != 12 && iP > iQ) {
            return 3;
        }
        if (j < next.m() || j > next.l()) {
            return 1;
        }
        return next.e() == 0 ? 5 : 6;
    }

    private static ApiStatisticsReq a(String str, String str2, int i10, int i11) {
        ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
        apiStatisticsReq.b(str);
        apiStatisticsReq.g(str2);
        apiStatisticsReq.c(i10);
        apiStatisticsReq.b(i11);
        return apiStatisticsReq;
    }

    public static void a(final Context context, final int i10, final ContentRecord contentRecord, final DelayInfo delayInfo, final String str, final String str2) {
        if (delayInfo == null || delayInfo.a() <= 0) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ap.3
            @Override // java.lang.Runnable
            public void run() {
                ao aoVar = new ao(context);
                ContentRecord contentRecord2 = contentRecord;
                if (contentRecord2 != null) {
                    delayInfo.b(contentRecord2.R());
                    delayInfo.b(Collections.singletonList(contentRecord.h()));
                    delayInfo.a(contentRecord.ay());
                    delayInfo.a(Integer.valueOf(contentRecord.z()));
                }
                int iB = ap.b(delayInfo);
                delayInfo.b(i10 != 1 ? 0 : 1);
                aoVar.a(str, com.huawei.openalliance.ad.ppskit.constant.aw.fi, "loadAd", str2, delayInfo, i10, iB);
            }
        });
    }

    public static void a(final Context context, final ContentRecord contentRecord) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ap.4
            @Override // java.lang.Runnable
            public void run() {
                new ao(context).c(contentRecord);
            }
        });
    }

    private static void a(final Context context, final String str, final String str2, final ApiStatisticsReq apiStatisticsReq) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ap.1
            @Override // java.lang.Runnable
            public void run() {
                new ao(context).a(str, str2, apiStatisticsReq);
            }
        });
    }

    public static void a(final Context context, final String str, final String str2, final String str3, final int i10, final DelayInfo delayInfo) {
        if (context == null || i10 == 1 || i10 == 18) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ap.2
            @Override // java.lang.Runnable
            public void run() {
                ao aoVar = new ao(context);
                ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
                apiStatisticsReq.b(com.huawei.openalliance.ad.ppskit.constant.n.f15171e);
                apiStatisticsReq.g(str3);
                apiStatisticsReq.c(i10);
                apiStatisticsReq.a(delayInfo);
                aoVar.a(str, str2, apiStatisticsReq);
            }
        });
    }

    public static void a(Context context, String str, String str2, String str3, String str4, int i10, long j) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (j == 0 || j >= jCurrentTimeMillis || context == null) {
            return;
        }
        ApiStatisticsReq apiStatisticsReqA = a(str3, str4, i10, 0);
        apiStatisticsReqA.b(jCurrentTimeMillis - j);
        a(context, str, str2, apiStatisticsReqA);
    }

    private static boolean a(int i10) {
        return i10 >= 200 && i10 < 300 && i10 != 204;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int b(DelayInfo delayInfo) {
        int i10;
        int iS = delayInfo.s();
        if (iS == 494) {
            Integer numX = delayInfo.x();
            iS = numX != null ? numX.intValue() : delayInfo.u() + ErrorCode.ERROR_PPS_SERVER_FAILED;
        } else if (iS == -2) {
            String strM = delayInfo.m();
            if ("1".equals(strM)) {
                i10 = ci.f14520c;
            } else if ("2".equals(strM)) {
                i10 = ci.f14521d;
            } else if ("3".equals(strM)) {
                i10 = ci.f14522e;
            } else if ("4".equals(strM)) {
                i10 = ci.f14523f;
            } else {
                i10 = "5".equals(strM) ? 10005 : 10000;
            }
            iS = i10 + delayInfo.r();
        }
        delayInfo.c(iS);
        return iS;
    }
}
