package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.handlers.a;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bp extends bk {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f14043c = "CmdBaseAdRequest";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected long f14044b;

    public bp(String str) {
        super(str);
    }

    public static void a(Map<String, List<AdContentData>> map, DelayInfo delayInfo) {
        AdContentData adContentData;
        if (delayInfo == null || bv.a(map)) {
            return;
        }
        Iterator<Map.Entry<String, List<AdContentData>>> it = map.entrySet().iterator();
        while (it.hasNext()) {
            List<AdContentData> value = it.next().getValue();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(value) && (adContentData = value.get(0)) != null) {
                adContentData.a(delayInfo);
                return;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(final Context context, final String str, final String str2, final String str3, final d dVar) {
        this.f14044b = System.currentTimeMillis();
        a.a(context).a(str);
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.bp.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    bp.this.b(context, str, str2, str3, dVar);
                } catch (Throwable th2) {
                    lw.a(5, bp.f14043c, "executeInNetworkThread exception", th2);
                    bk.a(dVar, bp.this.f14037a, -1, th2.getClass().getSimpleName() + ":" + th2.getMessage());
                }
            }
        });
    }

    public void a(d dVar, AdContentRsp adContentRsp) {
        if (adContentRsp != null) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("adPreloadIntv", adContentRsp.m());
                bk.a(dVar, this.f14037a, 201, jSONObject.toString());
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("responseAdConfig ", f14043c, th2);
            }
        }
    }

    public void a(DelayInfo delayInfo, long j, long j10, long j11) {
        if (delayInfo == null) {
            return;
        }
        AdTimeStatistics adTimeStatisticsV = delayInfo.v();
        adTimeStatisticsV.a(j);
        adTimeStatisticsV.j(j10);
        adTimeStatisticsV.k(j11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int b() {
        return 12;
    }

    public void b(Context context, String str, String str2, String str3, d dVar) {
    }
}
