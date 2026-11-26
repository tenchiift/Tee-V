package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.provider.a;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class tu extends tb {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f17950e = "PlacementAdProcessor";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AdContentRsp f17951f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f17952g;

    public tu(Context context, vm vmVar) {
        super(context, vmVar);
    }

    private List<AdContentData> a(ArrayList<ContentRecord> arrayList, String str, Ad30 ad30, byte[] bArr, Map<String, List<AdContentData>> map) {
        if (ad30 == null || TextUtils.isEmpty(ad30.a())) {
            return null;
        }
        List<Content> listC = ad30.c();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            lw.c(f17950e, "content is null" + ad30.a());
            return null;
        }
        ArrayList arrayList2 = new ArrayList(listC);
        Collections.sort(arrayList2, new tb.a());
        ArrayList arrayList3 = new ArrayList(4);
        String strA = ad30.a();
        String strG = ad30.g();
        int size = arrayList2.size();
        int i10 = 0;
        while (i10 < size) {
            int i11 = i10 + 1;
            Content content = (Content) arrayList2.get(i10);
            if (content != null) {
                AdContentRsp adContentRsp = this.f17951f;
                if (adContentRsp != null) {
                    content.a(adContentRsp.k(), 60);
                }
                MetaData metaDataC = content.c();
                if (metaDataC == null || metaDataC.w() <= 0 || !a(str, content)) {
                    lw.d(f17950e, "content is invalid:" + content.f());
                } else {
                    ContentRecord contentRecordA = tr.a(str, this.f17756d, strA, content, 60, strG);
                    if (contentRecordA != null) {
                        contentRecordA.a(bArr);
                        contentRecordA.C(this.f17951f.n());
                        contentRecordA.F(this.f17951f.q());
                        contentRecordA.H(this.f17951f.s());
                        contentRecordA.I(this.f17951f.t());
                    }
                    if (!com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecordA.ax())) {
                        com.huawei.openalliance.ad.ppskit.utils.f.b(this.f17754b, contentRecordA.ax());
                    }
                    arrayList.add(contentRecordA);
                    AdContentData adContentDataA = a(contentRecordA);
                    if (!a(adContentDataA) && map != null) {
                        List<AdContentData> arrayList4 = map.get(strA);
                        if (arrayList4 == null) {
                            arrayList4 = new ArrayList<>();
                            map.put(strA, arrayList4);
                        }
                        arrayList4.add(adContentDataA);
                    }
                    if (a(adContentDataA, contentRecordA)) {
                        arrayList3.add(adContentDataA);
                    }
                }
            }
            i10 = i11;
        }
        return arrayList3;
    }

    private void a(final Context context, final String str, final Map<String, List<AdContentData>> map) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tu.1
            @Override // java.lang.Runnable
            public void run() {
                List<ContentRecord> listA = ts.a(context, str, map);
                byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(context);
                for (ContentRecord contentRecord : listA) {
                    if (contentRecord != null) {
                        contentRecord.a(bArrC);
                        Context context2 = context;
                        ti tiVar = new ti(context2, ws.a(context2, contentRecord.a()));
                        tiVar.a(contentRecord);
                        tiVar.n();
                    }
                }
            }
        });
    }

    private boolean a(AdContentData adContentData) {
        MediaFile mediaFileS;
        MetaData metaDataE = adContentData.e();
        if (metaDataE == null || (mediaFileS = metaDataE.s()) == null) {
            return false;
        }
        return !TextUtils.isEmpty(im.a(this.f17754b, com.huawei.openalliance.ad.ppskit.constant.aw.hr).d(this.f17754b, mediaFileS.e()));
    }

    private boolean a(AdContentData adContentData, ContentRecord contentRecord) {
        MediaFile mediaFileS;
        MetaData metaDataE = adContentData.e();
        if (metaDataE == null || (mediaFileS = metaDataE.s()) == null) {
            return false;
        }
        String strD = im.a(this.f17754b, com.huawei.openalliance.ad.ppskit.constant.aw.hr).d(this.f17754b, mediaFileS.e());
        boolean zIsEmpty = TextUtils.isEmpty(strD);
        boolean z10 = !zIsEmpty;
        if (!zIsEmpty) {
            mediaFileS.b(a.b.a(this.f17754b, strD));
            metaDataE.a(mediaFileS);
            adContentData.c(bq.b(metaDataE));
            adContentData.j(strD);
            contentRecord.i(strD);
            this.f17753a.a(contentRecord);
        }
        if (2 == mediaFileS.i()) {
            return true;
        }
        return z10;
    }

    private boolean a(String str, Content content) {
        MetaData metaDataC;
        ParamFromServer paramFromServerM;
        if (content != null && !TextUtils.isEmpty(content.f()) && content.j() > 0 && (metaDataC = content.c()) != null && (paramFromServerM = content.m()) != null && (!TextUtils.isEmpty(paramFromServerM.b()) || !TextUtils.isEmpty(paramFromServerM.c()))) {
            MediaFile mediaFileS = metaDataC.s();
            String strH = metaDataC.H();
            if (mediaFileS == null && !TextUtils.isEmpty(strH)) {
                lw.b(f17950e, "use vastInfo");
                return true;
            }
            if (mediaFileS != null && (mediaFileS.k() || mediaFileS.j())) {
                if (mediaFileS.d() < (mediaFileS.k() ? com.huawei.openalliance.ad.ppskit.constant.aw.jF : com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17754b).c(str, mediaFileS.l()) * 1024)) {
                    return true;
                }
            }
        }
        return false;
    }

    private void b(String str) {
        lw.b(f17950e, "parser");
        if (this.f17951f == null) {
            this.f17755c.a(499);
            lw.c(f17950e, "response is null");
            return;
        }
        ArrayList<ContentRecord> arrayList = new ArrayList<>();
        Map<String, List<AdContentData>> mapB = b(str, this.f17951f.h());
        List<Ad30> listD = this.f17951f.d();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            this.f17755c.a(null, mapB);
            lw.c(f17950e, "multi ad is null");
            return;
        }
        HashMap map = new HashMap(4);
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17754b);
        for (Ad30 ad30 : listD) {
            String strA = ad30.a();
            int iB = ad30.b();
            if (200 != iB) {
                lw.b(f17950e, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
            }
            String str2 = str;
            List<AdContentData> listA = a(arrayList, str2, ad30, bArrC, mapB);
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                List list = (List) map.get(strA);
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                    map.put(strA, listA);
                } else {
                    list.addAll(listA);
                }
            }
            str = str2;
        }
        this.f17753a.c(arrayList);
        vm vmVar = this.f17755c;
        if (vmVar != null) {
            vmVar.a(map, mapB);
            a(this.f17754b, this.f17952g, map);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.tb
    public void b(String str, AdContentRsp adContentRsp) {
        this.f17951f = adContentRsp;
        this.f17952g = str;
        b(str);
    }
}
