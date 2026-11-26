package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEvent;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.NegativeFb;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Precontent;
import com.huawei.openalliance.ad.ppskit.beans.metadata.RewardItem;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Skip;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Template;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public abstract class tr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17939a = "tr";

    private static AdEvent a(EventRecord eventRecord, Context context) {
        if (eventRecord == null) {
            return null;
        }
        AdEvent adEvent = new AdEvent();
        adEvent.c(eventRecord.i());
        adEvent.a(eventRecord.j());
        adEvent.a(eventRecord.n());
        adEvent.b(eventRecord.o());
        adEvent.c(eventRecord.p());
        adEvent.d(eventRecord.h());
        adEvent.b(eventRecord.k());
        adEvent.a(eventRecord.r());
        adEvent.b(eventRecord.s());
        adEvent.b(eventRecord.v());
        adEvent.f(eventRecord.t());
        adEvent.g(eventRecord.u());
        adEvent.d(de.f(eventRecord.w()));
        adEvent.c(eventRecord.x());
        adEvent.e(de.f(eventRecord.y()));
        adEvent.f(de.f(eventRecord.z()));
        adEvent.g(de.f(eventRecord.B()));
        adEvent.h(de.f(eventRecord.C()));
        adEvent.q(eventRecord.W());
        adEvent.r(eventRecord.X());
        adEvent.i(de.f(eventRecord.D()));
        adEvent.j(de.f(eventRecord.E()));
        adEvent.h(eventRecord.F());
        adEvent.k(de.f(eventRecord.J()));
        adEvent.d(de.h(eventRecord.I()));
        adEvent.l(de.f(eventRecord.K()));
        adEvent.m(de.f(eventRecord.H()));
        adEvent.i(eventRecord.L());
        adEvent.j(eventRecord.M());
        adEvent.k(eventRecord.N());
        adEvent.l(eventRecord.O());
        adEvent.m(eventRecord.P());
        adEvent.n(eventRecord.Q());
        adEvent.o(eventRecord.R());
        adEvent.n(Integer.valueOf(eventRecord.S()));
        adEvent.o(eventRecord.T());
        adEvent.s(eventRecord.aa());
        adEvent.t(eventRecord.ab());
        adEvent.d(eventRecord.ad());
        adEvent.v(eventRecord.al());
        if (-111111 != eventRecord.Y()) {
            adEvent.p(Integer.valueOf(eventRecord.Y()));
        }
        if (-111111 != eventRecord.Z()) {
            adEvent.q(Integer.valueOf(eventRecord.Z()));
        }
        if (-111111 != eventRecord.g()) {
            adEvent.a(Integer.valueOf(eventRecord.g()));
        }
        if (-111111 != eventRecord.a()) {
            adEvent.a(Long.valueOf(eventRecord.a()));
        }
        adEvent.a(eventRecord.b());
        if (-111111 != eventRecord.c()) {
            adEvent.b(Long.valueOf(eventRecord.c()));
        }
        if (-111111 != eventRecord.d()) {
            adEvent.c(Long.valueOf(eventRecord.d()));
        }
        if (-111111 != eventRecord.e()) {
            adEvent.b(Integer.valueOf(eventRecord.e()));
        }
        if (-111111 != eventRecord.f()) {
            adEvent.c(Integer.valueOf(eventRecord.f()));
        }
        if (-111111 != eventRecord.ac() && eventRecord.ac() > 0) {
            adEvent.e(Long.valueOf(eventRecord.ac()));
        }
        if (-111111 != eventRecord.ae()) {
            adEvent.r(Integer.valueOf(eventRecord.ae()));
        }
        if (-111111 != eventRecord.af()) {
            adEvent.s(Integer.valueOf(eventRecord.af()));
        }
        adEvent.u(eventRecord.ag());
        EncryptionField<String> encryptionFieldM = eventRecord.m();
        if (encryptionFieldM != null) {
            byte[] bArrBm = eventRecord.bm();
            String strA = bArrBm != null ? encryptionFieldM.a(bArrBm) : encryptionFieldM.a(context);
            if (!de.a(strA)) {
                adEvent.a((ParamFromServer) bq.b(strA, ParamFromServer.class, new Class[0]));
            }
        }
        EncryptionField<String> encryptionFieldQ = eventRecord.q();
        if (encryptionFieldQ != null) {
            byte[] bArrBm2 = eventRecord.bm();
            String strA2 = bArrBm2 != null ? encryptionFieldQ.a(bArrBm2) : encryptionFieldQ.a(context);
            if (!de.a(strA2)) {
                adEvent.e(strA2);
            }
        }
        return adEvent;
    }

    private static ContentRecord a(String str, Content content, int i10, String str2, boolean z10) {
        int iF;
        if (content == null || (!z10 && de.a(str))) {
            return null;
        }
        ContentRecord contentRecord = new ContentRecord();
        contentRecord.g(0);
        contentRecord.h(com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd"));
        contentRecord.h(content.k());
        contentRecord.j(content.e());
        contentRecord.e(content.f());
        contentRecord.f(content.g());
        contentRecord.d(str);
        contentRecord.b(content.i());
        contentRecord.c(content.j());
        contentRecord.c(content.h());
        contentRecord.i(0);
        contentRecord.e(com.huawei.openalliance.ad.ppskit.utils.ay.d());
        contentRecord.d(content.I() != 0);
        contentRecord.f(content.L());
        contentRecord.L(content.N());
        contentRecord.g(content.z());
        List<String> listN = content.n();
        if (listN != null && listN.size() > 0) {
            ArrayList arrayList = new ArrayList();
            Iterator<String> it = listN.iterator();
            while (it.hasNext()) {
                arrayList.add(de.e(it.next()));
            }
            contentRecord.a(arrayList);
        }
        List<String> listO = content.o();
        if (listO != null && listO.size() > 0) {
            ArrayList arrayList2 = new ArrayList();
            Iterator<String> it2 = listO.iterator();
            while (it2.hasNext()) {
                arrayList2.add(de.e(it2.next()));
            }
            contentRecord.b(arrayList2);
        }
        contentRecord.s(content.A());
        ParamFromServer paramFromServerM = content.m();
        if (paramFromServerM != null) {
            contentRecord.k(bq.b(paramFromServerM));
        }
        RewardItem rewardItemC = content.C();
        if (rewardItemC != null) {
            contentRecord.D(rewardItemC.a());
            contentRecord.m(rewardItemC.b());
        }
        contentRecord.a(i10);
        contentRecord.a(content.b());
        contentRecord.m(content.s());
        Skip skipG = content.G();
        if (skipG != null) {
            if (!TextUtils.isEmpty(skipG.a())) {
                contentRecord.m(skipG.a());
            }
            if (skipG.b() > 0) {
                contentRecord.o(skipG.b());
            }
            if (skipG.c() > 0) {
                contentRecord.n(skipG.c());
            }
        }
        contentRecord.b(content.d());
        MetaData metaDataC = content.c();
        if (metaDataC != null) {
            contentRecord.l(metaDataC.l());
            contentRecord.j(metaDataC.f());
            contentRecord.u(metaDataC.F());
            contentRecord.f(metaDataC.t());
            VideoInfo videoInfoB = metaDataC.b();
            if (videoInfoB != null) {
                Float fN = videoInfoB.n();
                if (fN != null) {
                    iF = (int) ((720 * 1.0f) / fN.floatValue());
                    contentRecord.e(720);
                    contentRecord.f(iF);
                }
            } else {
                List<ImageInfo> listM = metaDataC.m();
                if (listM != null && listM.size() > 0) {
                    ImageInfo imageInfo = listM.get(0);
                    contentRecord.i(imageInfo.c());
                    contentRecord.e(imageInfo.e());
                    iF = imageInfo.f();
                    contentRecord.f(iF);
                }
            }
            contentRecord.v(metaDataC.z());
            contentRecord.w(metaDataC.B());
            contentRecord.h(metaDataC.C());
        }
        contentRecord.d(content.p());
        contentRecord.c(content.a());
        contentRecord.n(de.e(content.q()));
        contentRecord.o(content.t());
        contentRecord.k(content.r());
        contentRecord.e(content.u());
        contentRecord.q(content.v());
        contentRecord.r(content.w());
        contentRecord.u(content.B());
        contentRecord.M(content.O());
        contentRecord.y(content.D());
        contentRecord.z(content.E());
        contentRecord.A(content.F());
        contentRecord.E(content.H() != null ? String.valueOf(content.H()) : null);
        contentRecord.r(content.M());
        contentRecord.l(content.x());
        if (content.K() != null) {
            contentRecord.t(content.K().intValue());
        }
        if (content.J() != null) {
            contentRecord.s(content.J().intValue());
        }
        contentRecord.i(content.P());
        contentRecord.j(content.Q());
        contentRecord.N(content.R());
        contentRecord.O(str2);
        contentRecord.a(content.T());
        List<NegativeFb> listU = content.U();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listU)) {
            ArrayList arrayList3 = new ArrayList();
            for (NegativeFb negativeFb : listU) {
                if (negativeFb != null) {
                    FeedbackInfo feedbackInfo = new FeedbackInfo();
                    feedbackInfo.a(negativeFb.a());
                    feedbackInfo.a(de.e(negativeFb.b()));
                    feedbackInfo.a(negativeFb.c());
                    arrayList3.add(feedbackInfo);
                }
            }
            contentRecord.k(arrayList3);
        }
        if (content.X() != null) {
            contentRecord.P(content.X().a());
            contentRecord.a(content.X().b());
            contentRecord.W(content.X().c());
        }
        contentRecord.l(content.W());
        contentRecord.v(content.V() == null ? -1 : content.V().intValue());
        contentRecord.R(content.Y());
        contentRecord.S(de.e(content.Z()));
        contentRecord.m(content.aa());
        contentRecord.a(content.ab());
        contentRecord.t(UUID.randomUUID().toString());
        contentRecord.w(content.ac());
        contentRecord.V(content.ae());
        contentRecord.h(content.ah().booleanValue());
        contentRecord.X(content.ag());
        ub.a(contentRecord);
        return contentRecord;
    }

    public static ContentRecord a(String str, String str2, String str3, Content content, int i10, String str4) {
        ContentRecord contentRecordA = a(str3, content, i10, str4, false);
        if (contentRecordA != null) {
            contentRecordA.x(str);
            contentRecordA.B(str2);
            contentRecordA.b(1);
        }
        return contentRecordA;
    }

    public static ContentRecord a(String str, String str2, String str3, Precontent precontent, int i10) {
        ContentRecord contentRecordA = a(str3, new Content(precontent), i10, (String) null, true);
        if (contentRecordA != null) {
            contentRecordA.x(str);
            contentRecordA.B(str2);
            contentRecordA.b(0);
        }
        return contentRecordA;
    }

    public static TemplateRecord a(Template template) {
        if (!template.a()) {
            return null;
        }
        TemplateRecord templateRecord = new TemplateRecord();
        templateRecord.b(template.b());
        templateRecord.c(template.c());
        return templateRecord;
    }

    public static List<AdEvent> a(Collection<EventRecord> collection, Context context) {
        ArrayList arrayList = new ArrayList();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(collection)) {
            return arrayList;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(context);
        if (com.huawei.openalliance.ad.ppskit.utils.ay.l(context)) {
            a(arrayList, collection, bArrC, context);
            return arrayList;
        }
        b(arrayList, collection, bArrC, context);
        return arrayList;
    }

    private static void a(Context context, List<AdEvent> list, Map<String, List<AdEvent>> map) {
        for (Map.Entry<String, List<AdEvent>> entry : map.entrySet()) {
            String key = entry.getKey();
            List<AdEvent> value = entry.getValue();
            String strB = "";
            int i10 = 1;
            for (AdEvent adEvent : value) {
                if (a(adEvent)) {
                    if (TextUtils.isEmpty(strB) && i10 >= 0) {
                        strB = wl.b(context, key);
                        i10--;
                    }
                    adEvent.p(strB);
                }
            }
            list.addAll(value);
        }
    }

    private static void a(List<AdEvent> list, Collection<EventRecord> collection, byte[] bArr, Context context) {
        HashMap map = new HashMap();
        for (EventRecord eventRecord : collection) {
            String strG = eventRecord.G();
            eventRecord.a(bArr);
            AdEvent adEventA = a(eventRecord, context);
            if (adEventA != null) {
                if (!map.containsKey(strG)) {
                    map.put(strG, new ArrayList());
                }
                ((List) map.get(strG)).add(adEventA);
            }
        }
        a(context, list, map);
    }

    private static boolean a(AdEvent adEvent) {
        String strI = adEvent.i();
        return "click".equals(strI) || "imp".equals(strI) || "install".equals(strI) || "download".equals(strI);
    }

    private static void b(List<AdEvent> list, Collection<EventRecord> collection, byte[] bArr, Context context) {
        for (EventRecord eventRecord : collection) {
            eventRecord.a(bArr);
            AdEvent adEventA = a(eventRecord, context);
            if (adEventA != null) {
                list.add(adEventA);
            }
        }
    }
}
