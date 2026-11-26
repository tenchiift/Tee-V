package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.LruCache;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.SplashAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ek extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15599c = "CmdReqSplashAd";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15600d = 33;

    public static class a implements vl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15624a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f15625b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f15626c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Context f15627d;

        public a(Context context, String str, int i10, boolean z10) {
            this.f15624a = str;
            this.f15625b = i10;
            this.f15626c = z10;
            this.f15627d = context.getApplicationContext();
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
            List<ContentRecord> listA = ts.a(str, this.f15624a, adContentRsp, i10);
            if (adContentRsp != null && i10 != 16) {
                ek.b(this.f15627d, listA, this.f15625b, 1, adContentRsp.n(), this.f15626c);
            }
            return listA;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
            return ts.b(str, this.f15624a, adContentRsp, i10);
        }
    }

    public static class b implements vl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f15628a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f15629b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f15630c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f15631d;

        public b(Context context, String str, int i10, int i11) {
            this.f15628a = context.getApplicationContext();
            this.f15629b = str;
            this.f15630c = i10;
            this.f15631d = i11;
        }

        private List<ContentRecord> a(String str, AdContentRsp adContentRsp, Content content, Content content2, String str2, String str3, int i10) {
            ic.a(str, null);
            if (content != null) {
                content.a(adContentRsp.k(), i10);
                ic.b(str, tr.a(str, this.f15629b, str2, content, i10, str3));
            } else {
                ic.b(str, null);
            }
            if (content2 != null) {
                return ek.c(this.f15628a, adContentRsp, str2, content2, str, this.f15629b, str3, i10);
            }
            return null;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
            String str2;
            ContentRecord contentRecordA;
            ArrayList arrayList = new ArrayList();
            if (adContentRsp != null) {
                List<Ad30> listD = adContentRsp.d();
                adContentRsp.n();
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                    String str3 = "";
                    String str4 = "";
                    Content content = null;
                    int i11 = 0;
                    boolean z10 = false;
                    Content content2 = null;
                    Content content3 = null;
                    boolean z11 = false;
                    boolean z12 = false;
                    boolean z13 = false;
                    while (true) {
                        boolean z14 = z11;
                        if (i11 >= listD.size() || z10) {
                            break;
                        }
                        Ad30 ad30 = listD.get(i11);
                        String strA = ad30.a();
                        int iB = ad30.b();
                        String strG = ad30.g();
                        if (200 != iB) {
                            lw.b(ek.f15599c, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                        }
                        List<Content> listC = ad30.c();
                        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                            z11 = z14;
                            for (Content content4 : listC) {
                                if ((z12 && z13) || (z11 && z12)) {
                                    z10 = true;
                                    break;
                                }
                                if (!z11 && content4.e() == 12) {
                                    content2 = content4;
                                    z11 = true;
                                } else if (!z12 && content4.e() != 12 && content4.I() == 0) {
                                    content3 = content4;
                                    z12 = true;
                                } else if (!z13 && content4.e() != 12 && content4.I() != 0) {
                                    content = content4;
                                    z13 = true;
                                }
                            }
                            i11++;
                            str3 = strA;
                            str4 = strG;
                        }
                    }
                    lw.b(ek.f15599c, "linkedSupportMode:%s, firstNormal: %s, firstLink:%s, firstSpare: %s", Integer.valueOf(this.f15630c), content3, content2, content);
                    String str5 = str3;
                    Content content5 = content3;
                    String str6 = str4;
                    Content content6 = content2;
                    ek.b(this.f15628a, content6, content5, content, adContentRsp, str5, this.f15631d, str, this.f15629b, false, str6, i10);
                    Content content7 = content;
                    String str7 = str5;
                    if (this.f15630c == 1 && content6 != null) {
                        if (content5 != null) {
                            content5.a(adContentRsp.k(), i10);
                            str2 = str;
                            contentRecordA = tr.a(str2, this.f15629b, str7, content5, i10, str6);
                            str7 = str7;
                        } else {
                            str2 = str;
                            contentRecordA = null;
                        }
                        ic.a(str2, contentRecordA);
                        return ek.c(this.f15628a, adContentRsp, str7, content6, str, this.f15629b, str6, i10);
                    }
                    return a(str, adContentRsp, content7, content5, str7, str6, i10);
                }
            }
            return arrayList;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
            return ts.b(str, this.f15629b, adContentRsp, i10);
        }
    }

    public static class c implements vl {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15632a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Context f15633b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f15634c;

        public c(String str, Context context, int i10) {
            this.f15632a = str;
            this.f15633b = context;
            this.f15634c = i10;
        }

        private List<ContentRecord> a(String str, AdContentRsp adContentRsp, Content content, Content content2, String str2, String str3, int i10) {
            ic.a(str, null);
            if (content != null) {
                content.a(adContentRsp.k(), i10);
                ic.b(str, tr.a(str, this.f15632a, str2, content, i10, str3));
            } else {
                ic.b(str, null);
            }
            if (content2 != null) {
                return ek.c(this.f15633b, adContentRsp, str2, content2, str, this.f15632a, str3, i10);
            }
            return null;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> a(String str, AdContentRsp adContentRsp, int i10) {
            ContentRecord contentRecordA;
            ArrayList arrayList = new ArrayList();
            if (adContentRsp != null) {
                List<Ad30> listD = adContentRsp.d();
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                    String str2 = "";
                    String str3 = "";
                    int i11 = 0;
                    boolean z10 = false;
                    Content content = null;
                    Content content2 = null;
                    Content content3 = null;
                    boolean z11 = false;
                    boolean z12 = false;
                    boolean z13 = false;
                    while (true) {
                        boolean z14 = z11;
                        if (i11 >= listD.size() || z10) {
                            break;
                        }
                        Ad30 ad30 = listD.get(i11);
                        String strA = ad30.a();
                        String strG = ad30.g();
                        int iB = ad30.b();
                        if (200 != iB) {
                            lw.b(ek.f15599c, "ad failed, retcode30: %s, slotId: %s.", Integer.valueOf(iB), strA);
                        }
                        List<Content> listC = ad30.c();
                        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                            z11 = z14;
                            for (Content content4 : listC) {
                                if ((z11 && z12) || (z12 && z13)) {
                                    z10 = true;
                                    break;
                                }
                                ArrayList arrayList2 = arrayList;
                                if (!z11 && content4.e() == 12) {
                                    content = content4;
                                    z11 = true;
                                } else if (!z12 && content4.e() != 12 && content4.I() == 0) {
                                    content2 = content4;
                                    z12 = true;
                                } else if (!z13 && content4.e() != 12 && content4.I() != 0) {
                                    content3 = content4;
                                    z13 = true;
                                }
                                arrayList = arrayList2;
                            }
                            i11++;
                            str2 = strA;
                            str3 = strG;
                            arrayList = arrayList;
                        }
                    }
                    Content content5 = content;
                    Content content6 = content3;
                    String str4 = str3;
                    String str5 = str2;
                    Content content7 = content2;
                    ek.b(this.f15633b, content5, content7, content6, adContentRsp, str5, this.f15634c, str, this.f15632a, true, str4, i10);
                    boolean zAe = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f15633b).ae(str);
                    Integer numQ = ConfigSpHandler.a(this.f15633b).Q();
                    int iIntValue = numQ.intValue();
                    lw.b(ek.f15599c, "exPloymerSupport: %s, isLinkedEnable:%s, firstNormal: %s, firstLink:%s", numQ, Boolean.valueOf(zAe), content7, content5);
                    if (iIntValue != 1 || !zAe) {
                        return a(str, adContentRsp, content6, content7, str5, str4, i10);
                    }
                    if (content5 == null) {
                        return a(str, adContentRsp, content6, content7, str5, str4, i10);
                    }
                    if (content7 != null) {
                        content7.a(adContentRsp.k(), i10);
                        contentRecordA = tr.a(str, this.f15632a, str5, content7, i10, str4);
                    } else {
                        contentRecordA = null;
                    }
                    ic.a(str, contentRecordA);
                    return ek.c(this.f15633b, adContentRsp, str5, content5, str, this.f15632a, str4, i10);
                }
            }
            return arrayList;
        }

        @Override // com.huawei.openalliance.ad.ppskit.vl
        public List<ContentRecord> b(String str, AdContentRsp adContentRsp, int i10) {
            return ts.b(str, this.f15632a, adContentRsp, i10);
        }
    }

    public ek() {
        super("reqSplashAd");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, final Content content, final Content content2, final Content content3, final AdContentRsp adContentRsp, final String str, final int i10, final String str2, final String str3, final boolean z10, final String str4, final int i11) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ek.2
            @Override // java.lang.Runnable
            public void run() {
                ArrayList arrayList = new ArrayList();
                arrayList.add(ek.d(context, adContentRsp, str, content, str2, str3, str4, i11));
                arrayList.add(ek.d(context, adContentRsp, str, content2, str2, str3, str4, i11));
                arrayList.add(ek.d(context, adContentRsp, str, content3, str2, str3, str4, i11));
                ek.b(context, arrayList, i10, 2, adContentRsp.n(), z10);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, final List<ContentRecord> list, final int i10, final int i11, final String str, final boolean z10) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ek.3
            @Override // java.lang.Runnable
            public void run() {
                if (list != null) {
                    ao aoVar = new ao(context);
                    for (ContentRecord contentRecord : list) {
                        if (contentRecord != null) {
                            if (contentRecord.N() != null) {
                                if ((i10 == 0 && contentRecord.N().f() >= contentRecord.N().e()) || (i10 == 1 && contentRecord.N().f() < contentRecord.N().e())) {
                                    aoVar.a(contentRecord, i10, i11, str, z10);
                                }
                            } else if (contentRecord.O() != null && ek.b(contentRecord, contentRecord.O().n(), i10)) {
                                aoVar.a(contentRecord, i10, i11, str, z10);
                            }
                        }
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(ContentRecord contentRecord, Float f10, int i10) {
        if (f10 == null) {
            return i10 == 0;
        }
        if (i10 == 0 && f10.floatValue() < 1.0f) {
            return true;
        }
        if (contentRecord.z() == 12) {
            return i10 == 0;
        }
        return i10 == 1 && f10.floatValue() > 1.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<ContentRecord> c(Context context, AdContentRsp adContentRsp, String str, Content content, String str2, String str3, String str4, int i10) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(d(context, adContentRsp, str, content, str2, str3, str4, i10));
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ContentRecord d(Context context, AdContentRsp adContentRsp, String str, Content content, String str2, String str3, String str4, int i10) {
        if (content == null) {
            return null;
        }
        content.a(adContentRsp.k(), i10);
        ContentRecord contentRecordA = tr.a(str2, str3, str, content, i10, str4);
        if (contentRecordA != null) {
            contentRecordA.H(adContentRsp.s());
            contentRecordA.I(adContentRsp.t());
            contentRecordA.C(adContentRsp.n());
        }
        return contentRecordA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp, com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(final Context context, final String str, String str2, String str3, final d dVar) throws JSONException {
        long jA;
        long jCurrentTimeMillis = System.currentTimeMillis();
        com.huawei.openalliance.ad.ppskit.handlers.a.a(context).a(str);
        lw.b(f15599c, "doAdRequest " + jCurrentTimeMillis);
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("adSlotParam");
        String string2 = jSONObject.getString("content");
        SplashAdReqParam splashAdReqParam = (SplashAdReqParam) bq.b(string2, SplashAdReqParam.class, new Class[0]);
        if (splashAdReqParam != null) {
            string2 = splashAdReqParam.b();
            jA = splashAdReqParam.a();
        } else {
            jA = 0;
        }
        long j = jA;
        AdSlotParam adSlotParam = (AdSlotParam) bq.a(string, AdSlotParam.class, new Class[0]);
        String strValueOf = adSlotParam.y() != null ? String.valueOf(adSlotParam.y()) : null;
        if (adSlotParam.n() != 1 && adSlotParam.n() != 18) {
            adSlotParam.e(1);
        }
        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).j(str, strValueOf);
        LruCache<String, AdSlotParam> lruCache = eh.f15586c;
        lruCache.put(str, adSlotParam.U());
        Pair<String, Boolean> pairA = xt.a(context, str);
        if (pairA != null) {
            adSlotParam.b((String) pairA.first);
            adSlotParam.b(((Boolean) pairA.second).booleanValue());
        }
        int iC = dh.c(str2);
        if (iC == 0) {
            lw.d(f15599c, "doAdRequest, callerSdkVersion is wrong, please check it!");
            return;
        }
        if (iC < 33) {
            adSlotParam.a(1);
        }
        if (lw.a()) {
            lw.a(f15599c, "doAdRequest, orientation %s", Integer.valueOf(adSlotParam.b()));
        }
        vl aVar = TextUtils.equals(String.valueOf(1), string2) ? new a(context, str2, adSlotParam.b(), false) : new b(context, str2, adSlotParam.B() != null ? adSlotParam.B().intValue() : 0, adSlotParam.b());
        sx sxVar = new sx(context);
        final DelayInfo delayInfoA = sxVar.a();
        a(delayInfoA, j, jSONObject.optLong("sdk_kit_ipc_start_ts"), jCurrentTimeMillis);
        sxVar.a(str2);
        ic.a(str, null);
        ic.b(str, null);
        final String str4 = string2;
        sxVar.a(str, sxVar.a(str, adSlotParam, adSlotParam.n()), adSlotParam, aVar, new ux() { // from class: com.huawei.openalliance.ad.ppskit.ek.1
            @Override // com.huawei.openalliance.ad.ppskit.ux
            public void a(ContentRecord contentRecord) {
                String strB;
                int iIntValue;
                StringBuilder sb2 = new StringBuilder("onDownloaded content is null ? ");
                sb2.append(contentRecord == null);
                lw.b(ek.f15599c, sb2.toString());
                String str5 = "";
                if (contentRecord != null) {
                    AdContentData adContentDataA = AdContentData.a(context, contentRecord);
                    if (adContentDataA != null) {
                        delayInfoA.v().l(System.currentTimeMillis());
                        adContentDataA.a(delayInfoA);
                    }
                    strB = bq.b(adContentDataA);
                } else {
                    strB = "";
                }
                hq hqVar = new hq(context);
                if ((TextUtils.equals(String.valueOf(2), str4) || TextUtils.equals(String.valueOf(3), str4)) && hqVar.a(str)) {
                    lw.c(ek.f15599c, "isTriggerDisturb, ignore");
                    if (contentRecord != null) {
                        delayInfoA.b((Integer) 496);
                    }
                } else {
                    str5 = strB;
                }
                Integer numX = delayInfoA.x();
                if (TextUtils.isEmpty(str5)) {
                    iIntValue = numX == null ? -1 : numX.intValue();
                } else {
                    iIntValue = 200;
                }
                bk.a(dVar, ek.this.f14037a, iIntValue, str5);
            }
        }, jCurrentTimeMillis, false, 0);
        AdSlotParam adSlotParamU = adSlotParam.U();
        adSlotParamU.c(true);
        lruCache.put(str, adSlotParamU);
        eh.a(context, str, str2);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp, com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int b() {
        return 7;
    }
}
