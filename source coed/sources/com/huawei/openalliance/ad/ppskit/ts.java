package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Precontent;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ts {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17940a = "NetElementGetter";

    public static List<ContentRecord> a(Context context, String str, Map<String, List<AdContentData>> map) {
        ArrayList arrayList = new ArrayList();
        if (map != null && !map.isEmpty() && context != null && !TextUtils.isEmpty(str)) {
            Iterator<List<AdContentData>> it = map.values().iterator();
            while (it.hasNext()) {
                for (AdContentData adContentData : it.next()) {
                    arrayList.add(com.huawei.openalliance.ad.ppskit.handlers.m.a(context).a(str, adContentData.i(), adContentData.h()));
                }
            }
        }
        return arrayList;
    }

    public static List<ContentRecord> a(String str, String str2, AdContentRsp adContentRsp, int i10) {
        List<Ad30> listD = adContentRsp.d();
        ArrayList arrayList = new ArrayList();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            for (Ad30 ad30 : listD) {
                String strA = ad30.a();
                int iB = ad30.b();
                String strG = ad30.g();
                int i11 = 0;
                if (200 != iB) {
                    lw.b(f17940a, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                }
                ArrayList arrayList2 = new ArrayList();
                if (ad30.c() != null) {
                    arrayList2.addAll(ad30.c());
                }
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
                    int size = arrayList2.size();
                    while (i11 < size) {
                        int i12 = i11 + 1;
                        Content content = (Content) arrayList2.get(i11);
                        content.a(adContentRsp.k(), i10);
                        String str3 = str;
                        String str4 = str2;
                        int i13 = i10;
                        ContentRecord contentRecordA = tr.a(str3, str4, strA, content, i13, strG);
                        if (contentRecordA != null) {
                            contentRecordA.C(adContentRsp.n());
                            contentRecordA.H(adContentRsp.s());
                            contentRecordA.I(adContentRsp.t());
                            contentRecordA.q(adContentRsp.x());
                            arrayList.add(contentRecordA);
                        }
                        str = str3;
                        str2 = str4;
                        i10 = i13;
                        i11 = i12;
                    }
                }
            }
        }
        return arrayList;
    }

    public static List<ContentRecord> b(String str, String str2, AdContentRsp adContentRsp, int i10) {
        ArrayList arrayList = new ArrayList();
        if (adContentRsp != null) {
            List<Precontent> listH = adContentRsp.h();
            String strN = adContentRsp.n();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listH)) {
                for (Precontent precontent : listH) {
                    precontent.a(adContentRsp.k(), i10);
                    ContentRecord contentRecordA = tr.a(str, str2, precontent.a(), precontent, i10);
                    if (contentRecordA != null) {
                        contentRecordA.C(strN);
                        contentRecordA.H(adContentRsp.s());
                        contentRecordA.I(adContentRsp.t());
                        contentRecordA.h(precontent.j());
                        arrayList.add(contentRecordA);
                    }
                }
            }
        }
        return arrayList;
    }
}
