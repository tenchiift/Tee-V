package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.df;
import com.huawei.openalliance.ad.ppskit.utils.h;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ta implements va {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17729b = "AwardAdProcessor";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected jx f17730a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17731c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f17732d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AdContentRsp f17733e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private iz f17734f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private vd f17735g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ay f17736h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f17737i;
    private long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f17738k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f17739l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f17740m;

    public interface a {
        void a(int i10);

        void a(Map<String, List<AdContentData>> map);
    }

    public ta(Context context, a aVar) {
        a(context, aVar, false);
    }

    public ta(Context context, a aVar, boolean z10) {
        a(context, aVar, z10);
    }

    private Pair<Long, Long> a(Content content) {
        Pair<Long, Long> pair = null;
        if (!TextUtils.isEmpty(content.S())) {
            try {
                JSONObject jSONObject = new JSONObject(content.S()).getJSONObject("adPeriod");
                if (jSONObject != null) {
                    long j = jSONObject.getLong("stime");
                    String string = jSONObject.getString("pd");
                    if (j >= 0 && !TextUtils.isEmpty(string)) {
                        long j10 = 0;
                        long j11 = 0;
                        for (int i10 = 0; i10 < string.length(); i10++) {
                            Integer numA = df.a(string, i10);
                            if (j10 != 0) {
                                if (numA == null || numA.intValue() != 1) {
                                    break;
                                }
                                j11 = i10 + 1;
                            } else if (numA != null && numA.intValue() == 1) {
                                j10 = i10 + 1;
                                j11 = j10;
                            }
                        }
                        long j12 = j * 1000;
                        long j13 = ((j10 - 1) * 1800000) + j12;
                        long j14 = (1800000 * j11) + j12;
                        if (j10 == 0 && j11 == 0) {
                            lw.a(f17729b, "pd is all zero");
                            j14 = j12;
                        } else {
                            j12 = j13;
                        }
                        Pair<Long, Long> pair2 = new Pair<>(Long.valueOf(j12), Long.valueOf(j14));
                        try {
                            lw.a(f17729b, "dsp vaildStartTime : %s , vaildendTime : %s ", Long.valueOf(j12), Long.valueOf(j14));
                            return pair2;
                        } catch (Throwable unused) {
                            pair = pair2;
                            lw.a(f17729b, "get DspExt error");
                            return pair;
                        }
                    }
                }
            } catch (Throwable unused2) {
            }
        }
        return pair;
    }

    private List<AdContentData> a(ArrayList<ContentRecord> arrayList, String str, Ad30 ad30, byte[] bArr, boolean z10, boolean z11) {
        if (ad30 == null || TextUtils.isEmpty(ad30.a())) {
            return null;
        }
        String strA = ad30.a();
        List<Content> listC = ad30.c();
        String strG = ad30.g();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            lw.c(f17729b, "content is null" + strA);
            return null;
        }
        ArrayList arrayList2 = new ArrayList(4);
        boolean z12 = true;
        for (Content content : listC) {
            if (content != null) {
                AdContentRsp adContentRsp = this.f17733e;
                if (adContentRsp != null) {
                    content.a(adContentRsp.k(), 7);
                }
                MetaData metaDataC = content.c();
                content.b(bq.b(metaDataC));
                if (metaDataC == null || !b(content)) {
                    lw.d(f17729b, "content is invalid:" + content.f());
                } else {
                    String str2 = strA;
                    ContentRecord contentRecordA = tr.a(str, this.f17737i, str2, content, 7, strG);
                    strA = str2;
                    if (contentRecordA != null) {
                        contentRecordA.a(bArr);
                        contentRecordA.C(this.f17733e.n());
                        contentRecordA.F(this.f17733e.q());
                        contentRecordA.H(this.f17733e.s());
                        contentRecordA.I(this.f17733e.t());
                        contentRecordA.q(this.f17733e.x());
                        contentRecordA.d(tf.h(contentRecordA.T()));
                        if (z10) {
                            contentRecordA.e(this.j);
                            Pair<Long, Long> pairA = a(content);
                            if (pairA != null) {
                                long jLongValue = ((Long) pairA.first).longValue();
                                long jLongValue2 = ((Long) pairA.second).longValue();
                                long jM = contentRecordA.m();
                                long jL = contentRecordA.l();
                                if (jM > jLongValue) {
                                    jLongValue = jM;
                                }
                                contentRecordA.c(jLongValue);
                                if (jLongValue2 > 0) {
                                    if (jL < jLongValue2) {
                                        jLongValue2 = jL;
                                    }
                                    contentRecordA.b(jLongValue2);
                                }
                            }
                        }
                        if (content.C() != null) {
                            contentRecordA.D(content.C().a());
                            contentRecordA.m(content.C().b());
                        }
                    }
                    AdContentData adContentDataA = AdContentData.a(this.f17731c, contentRecordA);
                    if (z10 && z12 && !z11) {
                        arrayList2.add(adContentDataA);
                        lw.a(f17729b, "retrun first rewardAd content: %s", adContentDataA.i());
                    } else if (!z10) {
                        arrayList2.add(adContentDataA);
                    }
                    arrayList.add(contentRecordA);
                    a(metaDataC.b(), content.f(), strA, content.H(), z10);
                    a(metaDataC);
                    z12 = false;
                }
            }
        }
        return arrayList2;
    }

    private void a(Context context, a aVar, boolean z10) {
        this.f17731c = context;
        this.f17732d = aVar;
        this.f17734f = iz.a(context);
        this.f17735g = new te(context);
        this.f17730a = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17736h = new ao(context);
        this.f17738k = z10;
        this.f17739l = s.a(context).c();
    }

    private void a(MetaData metaData) {
        if (metaData == null || metaData.I() == null) {
            return;
        }
        h.a(this.f17731c, metaData.I());
    }

    private void a(final VideoInfo videoInfo, final String str, final String str2, final Integer num, final boolean z10) {
        if (z10) {
            com.huawei.openalliance.ad.ppskit.utils.r.k(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ta.1
                @Override // java.lang.Runnable
                public void run() {
                    ta.this.b(videoInfo, str, str2, num, z10);
                }
            });
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ta.2
                @Override // java.lang.Runnable
                public void run() {
                    ta.this.b(videoInfo, str, str2, num, z10);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(VideoInfo videoInfo, String str, String str2, Integer num, boolean z10) {
        lw.a(f17729b, "download reward video:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(videoInfo.a()));
        ix ixVar = new ix(videoInfo.a(), videoInfo.d(), videoInfo.j() == 0, videoInfo.h(), null, !z10 && videoInfo.m() == 1, 1, str, str2, 7, false);
        ixVar.a(num);
        ixVar.a(com.huawei.openalliance.ad.ppskit.constant.aw.hs);
        this.f17734f.a(ixVar);
    }

    private boolean b(Content content) {
        MetaData metaDataC;
        ParamFromServer paramFromServerM;
        if (content != null && !TextUtils.isEmpty(content.f()) && content.j() > 0 && (metaDataC = content.c()) != null && (paramFromServerM = content.m()) != null && (!TextUtils.isEmpty(paramFromServerM.b()) || !TextUtils.isEmpty(paramFromServerM.c()))) {
            VideoInfo videoInfoB = metaDataC.b();
            String strH = metaDataC.H();
            if (videoInfoB == null && !TextUtils.isEmpty(strH)) {
                lw.b(f17729b, "use vastInfo");
                ub.a(metaDataC, ub.a(metaDataC, 7, content.e()), 7, false);
                content.b(bq.b(metaDataC));
                videoInfoB = metaDataC.b();
            }
            if (videoInfoB != null && videoInfoB.c() > 0 && videoInfoB.d() < com.huawei.openalliance.ad.ppskit.constant.aw.jF) {
                return true;
            }
        }
        return false;
    }

    public void a(String str) {
        this.f17737i = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.va
    public void a(String str, AdContentRsp adContentRsp) {
        a(str, adContentRsp, null, false);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002e  */
    /* JADX WARN: Code duplicated, block: B:20:0x0052  */
    /* JADX WARN: Code duplicated, block: B:22:0x0074  */
    /* JADX WARN: Code duplicated, block: B:25:0x007f  */
    /* JADX WARN: Code duplicated, block: B:27:0x0093  */
    /* JADX WARN: Code duplicated, block: B:33:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:36:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:40:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:45:0x010a A[PHI: r15
      0x010a: PHI (r15v4 com.huawei.openalliance.ad.ppskit.ta) = 
      (r15v0 com.huawei.openalliance.ad.ppskit.ta)
      (r15v0 com.huawei.openalliance.ad.ppskit.ta)
      (r15v5 com.huawei.openalliance.ad.ppskit.ta)
      (r15v5 com.huawei.openalliance.ad.ppskit.ta)
     binds: [B:58:0x015f, B:56:0x015b, B:47:0x010f, B:43:0x0107] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:50:0x0117  */
    /* JADX WARN: Code duplicated, block: B:52:0x0139  */
    /* JADX WARN: Code duplicated, block: B:54:0x0150  */
    /* JADX WARN: Code duplicated, block: B:62:0x0172  */
    /* JADX WARN: Code duplicated, block: B:64:0x017d  */
    /* JADX WARN: Code duplicated, block: B:68:0x00e8 A[SYNTHETIC] */
    public void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, boolean z10) {
        String str2;
        String strN;
        String str3;
        List<Ad30> listD;
        HashMap map;
        ArrayList<ContentRecord> arrayList;
        byte[] bArrC;
        ta taVar;
        a aVar;
        ay ayVar;
        String str4;
        boolean z11;
        boolean z12;
        int i10;
        int i11;
        ArrayList<ContentRecord> arrayList2;
        String strA;
        int iB;
        boolean z13;
        List<AdContentData> listA;
        a aVar2;
        ta taVar2 = this;
        lw.b(f17729b, "parser");
        taVar2.j = System.currentTimeMillis();
        if (adSlotParam == null || TextUtils.isEmpty(adSlotParam.J())) {
            if (adContentRsp != null) {
                strN = adContentRsp.n();
            } else {
                str2 = null;
            }
            if (adContentRsp == null) {
                if ((taVar2.f17738k || !z10) && (aVar2 = taVar2.f17732d) != null) {
                    aVar2.a(499);
                    taVar2.f17736h.a(str, str2, 7, taVar2.f17740m, 0, taVar2.f17738k, false);
                }
                lw.c(f17729b, "response is null");
                return;
            }
            str3 = str2;
            taVar2.f17733e = adContentRsp;
            listD = adContentRsp.d();
            map = new HashMap(4);
            arrayList = new ArrayList<>();
            bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(taVar2.f17731c);
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                taVar = taVar2;
                lw.b(f17729b, "response ads is isEmpty");
                if ((taVar.f17738k || !z10) && (aVar = taVar.f17732d) != null) {
                    aVar.a(204);
                    ayVar = taVar.f17736h;
                    str4 = taVar.f17740m;
                    z11 = taVar.f17738k;
                    z12 = false;
                    i10 = 7;
                    i11 = 0;
                    ayVar.a(str, str3, i10, str4, i11, z11, z12);
                } else {
                    str = str;
                }
            } else {
                for (Ad30 ad30 : listD) {
                    strA = ad30.a();
                    iB = ad30.b();
                    if (200 != iB) {
                        lw.b(f17729b, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                    }
                    com.huawei.openalliance.ad.ppskit.handlers.af.a(taVar2.f17731c).o(str, ad30.g());
                    if (com.huawei.openalliance.ad.ppskit.handlers.af.a(taVar2.f17731c).aH(str) || taVar2.f17739l) {
                        z13 = false;
                    } else {
                        z13 = true;
                    }
                    taVar2.f17738k = z13;
                    lw.b(f17729b, "isNeedCacheAds: %s ", Boolean.valueOf(z13));
                    ArrayList<ContentRecord> arrayList3 = arrayList;
                    listA = taVar2.a(arrayList3, str, ad30, bArrC, taVar2.f17738k, z10);
                    ta taVar3 = taVar2;
                    if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                        map.put(strA, listA);
                    }
                    arrayList = arrayList3;
                    taVar2 = taVar3;
                }
                taVar = taVar2;
                arrayList2 = arrayList;
                taVar.f17730a.a(arrayList2, (List<String>) null);
                if (taVar.f17738k) {
                    taVar.f17735g.a(arrayList2, com.huawei.openalliance.ad.ppskit.constant.aw.hs, taVar.j);
                }
                if ((taVar.f17738k || !z10) && taVar.f17732d != null) {
                    if (bv.a(map)) {
                        lw.b(f17729b, "onAdFailed: %s", 204);
                        taVar.f17732d.a(204);
                        ayVar = taVar.f17736h;
                        str4 = taVar.f17740m;
                        z11 = taVar.f17738k;
                        z12 = false;
                        i10 = 7;
                        i11 = 0;
                        str3 = str3;
                    } else {
                        lw.b(f17729b, "onAdsLoaded");
                        taVar.f17732d.a(map);
                        ayVar = taVar.f17736h;
                        str4 = taVar.f17740m;
                        z11 = taVar.f17738k;
                        z12 = false;
                        i10 = 7;
                        i11 = 1;
                    }
                    ayVar.a(str, str3, i10, str4, i11, z11, z12);
                } else {
                    str = str;
                }
            }
            if (taVar.f17738k) {
                com.huawei.openalliance.ad.ppskit.utils.bo.a(taVar.f17731c, 7, adContentRsp.e(), str, System.currentTimeMillis());
            } else {
                com.huawei.openalliance.ad.ppskit.utils.bo.a(taVar.f17731c, 7, adContentRsp.e(), str);
            }
        }
        strN = adSlotParam.J();
        str2 = strN;
        if (adContentRsp == null) {
            if (taVar2.f17738k) {
                aVar2.a(499);
                taVar2.f17736h.a(str, str2, 7, taVar2.f17740m, 0, taVar2.f17738k, false);
            } else {
                aVar2.a(499);
                taVar2.f17736h.a(str, str2, 7, taVar2.f17740m, 0, taVar2.f17738k, false);
            }
            lw.c(f17729b, "response is null");
            return;
        }
        str3 = str2;
        taVar2.f17733e = adContentRsp;
        listD = adContentRsp.d();
        map = new HashMap(4);
        arrayList = new ArrayList<>();
        bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(taVar2.f17731c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            while (r13.hasNext()) {
                strA = ad30.a();
                iB = ad30.b();
                if (200 != iB) {
                    lw.b(f17729b, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                }
                com.huawei.openalliance.ad.ppskit.handlers.af.a(taVar2.f17731c).o(str, ad30.g());
                if (com.huawei.openalliance.ad.ppskit.handlers.af.a(taVar2.f17731c).aH(str)) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                taVar2.f17738k = z13;
                lw.b(f17729b, "isNeedCacheAds: %s ", Boolean.valueOf(z13));
                ArrayList<ContentRecord> arrayList4 = arrayList;
                listA = taVar2.a(arrayList4, str, ad30, bArrC, taVar2.f17738k, z10);
                ta taVar4 = taVar2;
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                    map.put(strA, listA);
                }
                arrayList = arrayList4;
                taVar2 = taVar4;
            }
            taVar = taVar2;
            arrayList2 = arrayList;
            taVar.f17730a.a(arrayList2, (List<String>) null);
            if (taVar.f17738k) {
                taVar.f17735g.a(arrayList2, com.huawei.openalliance.ad.ppskit.constant.aw.hs, taVar.j);
            }
            if (taVar.f17738k) {
                if (bv.a(map)) {
                    lw.b(f17729b, "onAdFailed: %s", 204);
                    taVar.f17732d.a(204);
                    ayVar = taVar.f17736h;
                    str4 = taVar.f17740m;
                    z11 = taVar.f17738k;
                    z12 = false;
                    i10 = 7;
                    i11 = 0;
                    str3 = str3;
                } else {
                    lw.b(f17729b, "onAdsLoaded");
                    taVar.f17732d.a(map);
                    ayVar = taVar.f17736h;
                    str4 = taVar.f17740m;
                    z11 = taVar.f17738k;
                    z12 = false;
                    i10 = 7;
                    i11 = 1;
                }
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            } else {
                if (bv.a(map)) {
                    lw.b(f17729b, "onAdFailed: %s", 204);
                    taVar.f17732d.a(204);
                    ayVar = taVar.f17736h;
                    str4 = taVar.f17740m;
                    z11 = taVar.f17738k;
                    z12 = false;
                    i10 = 7;
                    i11 = 0;
                    str3 = str3;
                } else {
                    lw.b(f17729b, "onAdsLoaded");
                    taVar.f17732d.a(map);
                    ayVar = taVar.f17736h;
                    str4 = taVar.f17740m;
                    z11 = taVar.f17738k;
                    z12 = false;
                    i10 = 7;
                    i11 = 1;
                }
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            }
        } else {
            taVar = taVar2;
            lw.b(f17729b, "response ads is isEmpty");
            if (taVar.f17738k) {
                aVar.a(204);
                ayVar = taVar.f17736h;
                str4 = taVar.f17740m;
                z11 = taVar.f17738k;
                z12 = false;
                i10 = 7;
                i11 = 0;
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            } else {
                aVar.a(204);
                ayVar = taVar.f17736h;
                str4 = taVar.f17740m;
                z11 = taVar.f17738k;
                z12 = false;
                i10 = 7;
                i11 = 0;
                ayVar.a(str, str3, i10, str4, i11, z11, z12);
            }
            str = str;
        }
        if (taVar.f17738k) {
            com.huawei.openalliance.ad.ppskit.utils.bo.a(taVar.f17731c, 7, adContentRsp.e(), str);
        } else {
            com.huawei.openalliance.ad.ppskit.utils.bo.a(taVar.f17731c, 7, adContentRsp.e(), str, System.currentTimeMillis());
        }
    }

    public boolean a(boolean z10, String str, List<String> list, int i10, long j) {
        List<String> list2;
        String str2;
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            list2 = list;
        } else {
            list2 = list;
            this.f17740m = list2.get(0);
        }
        if (!z10) {
            str2 = "Do not Need cache ad";
        } else {
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
                HashMap map = new HashMap(4);
                String strX = null;
                for (String str3 : list2) {
                    ContentRecord contentRecordA = this.f17735g.a(str, i10, str3, j);
                    if (contentRecordA != null) {
                        lw.a(f17729b, "return Cached Content is %s ", contentRecordA.h());
                        AdContentData adContentDataA = AdContentData.a(this.f17731c, contentRecordA);
                        ArrayList arrayList = new ArrayList(4);
                        strX = adContentDataA.X();
                        arrayList.add(adContentDataA);
                        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
                            map.put(str3, arrayList);
                        }
                    }
                }
                if (this.f17732d == null || map.isEmpty()) {
                    return false;
                }
                this.f17732d.a(map);
                this.f17736h.a(str, strX, i10, this.f17740m, 1, z10, true);
                return true;
            }
            str2 = "adIds is null";
        }
        lw.b(f17729b, str2);
        return false;
    }
}
