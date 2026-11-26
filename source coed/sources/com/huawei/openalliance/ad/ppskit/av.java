package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.location.Address;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.ppskit.beans.metadata.BluetoothInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GeoLocation;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.WifiInfo;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.constant.ErrorCode;
import com.huawei.openalliance.ad.ppskit.constant.ci;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.du;
import java.lang.reflect.Field;
import java.net.ConnectException;
import java.net.InetAddress;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import javax.net.ssl.SSLHandshakeException;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public class av extends aq implements bc {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13988d = 7;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f13989e = 8;

    public av(Context context) {
        super(context);
    }

    private int a(Throwable th2) {
        if (th2 instanceof SSLHandshakeException) {
            return 10000;
        }
        if (th2 instanceof SocketTimeoutException) {
            return ci.f14520c;
        }
        if (th2 instanceof ConnectException) {
            return ci.f14521d;
        }
        if (th2 instanceof UnknownHostException) {
            return ci.f14522e;
        }
        if (th2 instanceof JSONException) {
            return ci.f14523f;
        }
        return -1;
    }

    private long a(String str) {
        return Math.max(de.a(str, 0L), 0L);
    }

    private String a(int i10) {
        String strA;
        try {
            strA = a(ErrorCode.class, Integer.valueOf(i10));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getVariableNameByValue:", "AnalysisReport", th2);
            strA = null;
        }
        return !TextUtils.isEmpty(strA) ? strA.replace("error_code_", "") : strA;
    }

    private String a(Class cls, Object obj) {
        Object obj2;
        for (Field field : cls.getDeclaredFields()) {
            if (((~field.getModifiers()) & 24) == 0 && (obj2 = field.get(cls)) != null && obj2.equals(obj)) {
                return field.getName().toLowerCase(Locale.ENGLISH);
            }
        }
        return null;
    }

    private static void a(Context context, final int i10, final am amVar, final String str, final ti tiVar, final boolean z10) {
        com.huawei.openalliance.ad.ppskit.utils.v.a(context, new com.huawei.openalliance.ad.ppskit.utils.v.a() { // from class: com.huawei.openalliance.ad.ppskit.av.1
            @Override // com.huawei.openalliance.ad.ppskit.utils.v.a
            public void a(List<BluetoothInfo> list, int i11) {
                if (list != null) {
                    int size = list.size();
                    int i12 = i10;
                    if (size > i12) {
                        list = list.subList(0, i12);
                    }
                }
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                    amVar.aj(bq.b(list));
                }
                amVar.g(Integer.valueOf(i11));
                if (lw.a()) {
                    lw.a("AnalysisReport", "wifi retCode: %s,  bt retCode: %s", amVar.aL(), amVar.aM());
                }
                tiVar.a(str, amVar, z10, false);
            }
        });
    }

    private void a(am amVar, HttpConnection httpConnection, String str) {
        if (httpConnection != null) {
            amVar.as(de.d(httpConnection.a()));
        }
        try {
            String host = Uri.parse(str).getHost();
            amVar.aq(de.d(host));
            amVar.ar(de.d(InetAddress.getByName(host).getHostAddress()));
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onAdResDownload parse url exception: %s", th2.getClass().getSimpleName());
        }
        if (lw.a()) {
            lw.a("AnalysisReport", "onAdResDownload analysisType: %s, cdnDomain: %s, cdnIp: %s, dlFrom: %s", amVar.a(), com.huawei.openalliance.ad.ppskit.utils.dp.a(amVar.aU()), com.huawei.openalliance.ad.ppskit.utils.dp.a(amVar.aV()), amVar.aW());
        }
    }

    private void a(am amVar, Response response) {
        if (amVar == null || response == null) {
            return;
        }
        Object objB = response.b();
        AdContentRsp adContentRsp = objB instanceof AdContentRsp ? (AdContentRsp) objB : null;
        if (adContentRsp == null || adContentRsp.v() == null) {
            return;
        }
        amVar.O(bq.b(adContentRsp.v()));
    }

    private void a(am amVar, Response response, long j) {
        long j10;
        long jP;
        if (amVar == null || response == null) {
            return;
        }
        Object objB = response.b();
        AdContentRsp adContentRsp = objB instanceof AdContentRsp ? (AdContentRsp) objB : null;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        long jA = 0;
        if (adContentRsp != null) {
            String strU = adContentRsp.u();
            amVar.ap(strU);
            if (TextUtils.isEmpty(strU)) {
                jA = adContentRsp.o();
                jP = adContentRsp.p();
            } else {
                try {
                    String[] strArrSplit = strU.split(",");
                    if (strArrSplit.length >= 8) {
                        long jA2 = a(strArrSplit[1]);
                        try {
                            jA = a(strArrSplit[7]);
                            amVar.f(a(strArrSplit[0]));
                            amVar.g(a(strArrSplit[2]));
                            amVar.h(a(strArrSplit[3]));
                            amVar.i(a(strArrSplit[4]));
                            amVar.j(a(strArrSplit[5]));
                            amVar.M(strArrSplit[6]);
                            jP = jA;
                            jA = jA2;
                        } catch (Throwable unused) {
                            jP = jA;
                            jA = jA2;
                            lw.c("AnalysisReport", "parse server cost error");
                        }
                    } else {
                        jP = 0;
                    }
                } catch (Throwable unused2) {
                    jP = 0;
                }
            }
            List<Ad30> listD = adContentRsp.d();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                for (Ad30 ad30 : listD) {
                    if (ad30 != null) {
                        arrayList.add(ad30.a());
                        List<Content> listC = ad30.c();
                        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                            for (Content content : listC) {
                                if (content != null) {
                                    arrayList2.add(content.f());
                                    arrayList3.add(Long.valueOf(content.i()));
                                }
                            }
                        }
                    }
                }
            }
            long j11 = jP;
            j10 = jA;
            jA = j11;
        } else {
            j10 = 0;
        }
        amVar.k(response.j());
        amVar.l(response.k());
        amVar.z(String.valueOf(jA));
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
            amVar.q(arrayList.toString());
            amVar.A(String.valueOf(arrayList.size()));
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
            amVar.r(arrayList2.toString());
            amVar.N(String.valueOf(arrayList2.size()));
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList3)) {
            amVar.R(arrayList3.toString());
        }
        amVar.a((j - j10) + jA);
        amVar.b(response.f());
        amVar.c(j10);
        amVar.d(response.g());
        amVar.e(jA);
    }

    private void a(am amVar, Double d10, Double d11, int i10, String str) {
        Address addressA;
        if (!com.huawei.openalliance.ad.ppskit.utils.aq.a(this.f13949b, str) || d10 == null || d11 == null || amVar == null || (addressA = com.huawei.openalliance.ad.ppskit.utils.aq.a(this.f13949b, d10, d11)) == null) {
            return;
        }
        GeoLocation geoLocation = new GeoLocation();
        geoLocation.a(d10);
        geoLocation.b(d11);
        geoLocation.b(Long.valueOf(System.currentTimeMillis()));
        geoLocation.a(i10);
        geoLocation.a(com.huawei.openalliance.ad.ppskit.utils.aq.a(addressA));
        amVar.ay(bq.b(geoLocation));
    }

    private void a(am amVar, String str) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f13949b);
        if (!klVarA.aw(str)) {
            lw.b("AnalysisReport", "clctDyncData is off");
            return;
        }
        long jAx = klVarA.ax(str);
        lw.a("AnalysisReport", "DyncData interval is %s", Long.valueOf(jAx));
        amVar.ab(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.ah.e(this.f13949b, jAx)));
        if (klVarA.h(str, 5) && !com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f13949b)) {
            amVar.af(com.huawei.openalliance.ad.ppskit.utils.ah.g(this.f13949b, jAx));
            amVar.ag(com.huawei.openalliance.ad.ppskit.utils.ah.h(this.f13949b, jAx));
            amVar.ah(com.huawei.openalliance.ad.ppskit.utils.ah.i(this.f13949b, jAx));
            amVar.ai(com.huawei.openalliance.ad.ppskit.utils.ah.j(this.f13949b, jAx));
        }
        if (klVarA.h(str, 6)) {
            amVar.d(com.huawei.openalliance.ad.ppskit.utils.ah.k(this.f13949b, jAx));
            amVar.e(com.huawei.openalliance.ad.ppskit.utils.ah.l(this.f13949b, jAx));
            amVar.a(com.huawei.openalliance.ad.ppskit.utils.ah.m(this.f13949b, jAx));
            amVar.b(com.huawei.openalliance.ad.ppskit.utils.ah.n(this.f13949b, jAx));
            amVar.c(com.huawei.openalliance.ad.ppskit.utils.ah.o(this.f13949b, jAx));
            amVar.d(com.huawei.openalliance.ad.ppskit.utils.ah.a(this.f13949b, jAx, str));
        }
    }

    private void b(am amVar, String str) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f13949b);
        if (!klVarA.av(str)) {
            lw.b("AnalysisReport", "clctStatData is off");
            return;
        }
        long jAx = klVarA.ax(str);
        lw.a("AnalysisReport", "StatData interval is %s", Long.valueOf(jAx));
        amVar.V(de.n(com.huawei.openalliance.ad.ppskit.utils.ah.c(this.f13949b, jAx)));
        amVar.W(com.huawei.openalliance.ad.ppskit.utils.ah.p(this.f13949b));
        amVar.c(com.huawei.openalliance.ad.ppskit.utils.ah.q(this.f13949b));
        amVar.X(com.huawei.openalliance.ad.ppskit.utils.ah.r(this.f13949b));
        amVar.Z(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.ah.d(this.f13949b, jAx)));
        amVar.aa(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.ah.t(this.f13949b)));
        amVar.ac(com.huawei.openalliance.ad.ppskit.utils.ah.v(this.f13949b));
        amVar.ad(com.huawei.openalliance.ad.ppskit.utils.ah.w(this.f13949b));
    }

    private boolean b(int i10) {
        return i10 >= 200 && i10 < 300 && i10 != 204;
    }

    private void c(am amVar, String str) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f13949b);
        if (!klVarA.au(str)) {
            lw.b("AnalysisReport", "clctWifi is off");
        } else if (!klVarA.h(str, 3)) {
            lw.b("AnalysisReport", "mediaColWifiSwitch is off");
        } else {
            amVar.T(de.n(com.huawei.openalliance.ad.ppskit.utils.ah.a(this.f13949b, klVarA.ax(str))));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(ContentRecord contentRecord, String str) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onDiskSpaceInsufficient, contentRecord is null");
                return;
            }
            int iA = contentRecord.a();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.aj);
            amVarF.z(str);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, iA));
            tiVar.a(contentRecord);
            tiVar.a(amVarF.m(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onDiskSpaceInsufficient:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(ja jaVar, String str, long j) {
        if (jaVar == null) {
            lw.c("AnalysisReport", "reportAdResDownloadEvent, task is null");
        }
        ContentRecord contentRecord = new ContentRecord();
        contentRecord.a(jaVar.U());
        contentRecord.e(jaVar.A());
        contentRecord.d(jaVar.Q());
        contentRecord.f(jaVar.o());
        str.getClass();
        switch (str) {
            case "2":
                a(jaVar.b(), jaVar.k(), jaVar.V(), (Long) null, jaVar.S(), j, contentRecord, "", jaVar.E());
                break;
            case "5":
                a(jaVar.b(), null, jaVar.S(), jaVar.T(), Long.valueOf(j), jaVar.R(), contentRecord, "", jaVar.g(), jaVar.E());
                break;
            case "72":
                a(jaVar.b(), (Long) null, jaVar.S(), jaVar.R(), contentRecord, (String) null, jaVar.E());
                break;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(SourceParam sourceParam, String str, long j, long j10, int i10, String str2) {
        if (sourceParam == null) {
            lw.c("AnalysisReport", "reportAdResDownloadEvent, sourceParam is null");
        }
        str.getClass();
        switch (str) {
            case "2":
                a(sourceParam.e(), i10, str2, sourceParam.g(), Long.valueOf(j), j10, sourceParam.h(), sourceParam.j(), sourceParam.k());
                break;
            case "3":
                a(sourceParam.e(), Integer.valueOf("3").intValue(), "res check failed", sourceParam.g(), Long.valueOf(j), j10, sourceParam.h(), sourceParam.j(), sourceParam.k());
                break;
            case "5":
                a(sourceParam.e(), sourceParam.g(), Long.valueOf(j), sourceParam.m(), Long.valueOf(j10), false, sourceParam.h(), sourceParam.j(), sourceParam.l(), sourceParam.k());
                break;
            case "72":
                a(sourceParam.e(), sourceParam.g(), Long.valueOf(j), false, sourceParam.h(), sourceParam.j(), sourceParam.k());
                break;
            case "73":
                a(sourceParam.h(), sourceParam.j());
                break;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, int i10, String str2, Long l10, Long l11, long j, ContentRecord contentRecord, String str3, HttpConnection httpConnection) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAdResDownloadFailed, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a("2");
            amVarF.s(str);
            amVarF.t("httpCode:" + i10 + ", reason:" + str2);
            amVarF.c(i10);
            amVarF.y(str2);
            if (!TextUtils.isEmpty(str3)) {
                amVarF.z(str3);
            }
            if (l10 != null) {
                long jLongValue = j - l10.longValue();
                lw.a("AnalysisReport", "onAdResDownloadFailed - adReqToContentDownloadDuration: %d", Long.valueOf(jLongValue));
                amVarF.v(String.valueOf(jLongValue));
            }
            if (l11 != null) {
                long jLongValue2 = j - l11.longValue();
                lw.a("AnalysisReport", "onAdResDownloadFailed - contentDownloadDuration: %d", Long.valueOf(jLongValue2));
                amVarF.w(String.valueOf(jLongValue2));
            }
            String strB = db.b(this.f13949b);
            if (!TextUtils.isEmpty(strB)) {
                amVarF.f(com.huawei.openalliance.ad.ppskit.utils.ao.f(strB).longValue());
                amVarF.g(com.huawei.openalliance.ad.ppskit.utils.ao.e(strB).longValue());
            }
            String strC = db.c(this.f13949b);
            if (!TextUtils.isEmpty(strC)) {
                amVarF.h(com.huawei.openalliance.ad.ppskit.utils.ao.f(strC).longValue());
                amVarF.i(com.huawei.openalliance.ad.ppskit.utils.ao.e(strC).longValue());
            }
            amVarF.A(contentRecord.R());
            a(amVarF, httpConnection, str);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdResDownloadFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, int i10, String str2, String str3, int i11, String str4, int i12, ContentRecord contentRecord) {
        try {
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.U);
            amVarD.a(i12);
            amVarD.u(str2);
            amVarD.c(i10);
            amVarD.B(str3);
            amVarD.z(i11 == 0 ? com.huawei.openalliance.ad.ppskit.constant.aw.hr : "exsplash");
            if (de.a(amVarD.q())) {
                amVarD.q(str4);
            }
            if (contentRecord != null) {
                amVarD.A(String.valueOf(contentRecord.ay()));
            }
            amVarD.t("errorCode:" + i10 + ", reason:" + a(i10));
            lw.a("AnalysisReport", "onSplashAdLoadFailed, reason: %s", amVarD.t());
            Context context = this.f13949b;
            new ti(context, ws.a(context, i12)).a(amVarD.m(), amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onSplashAdLoadFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, Long l10, Long l11, long j, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAdResCheckFailed, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a("3");
            amVarF.s(str);
            if (!TextUtils.isEmpty(str2)) {
                amVarF.z(str2);
            }
            if (l10 != null) {
                long jLongValue = j - l10.longValue();
                lw.a("AnalysisReport", "onAdResCheckFailed - adReqToContentDownloadDuration: %d", Long.valueOf(jLongValue));
                amVarF.v(String.valueOf(jLongValue));
            }
            if (l11 != null) {
                long jLongValue2 = j - l11.longValue();
                lw.a("AnalysisReport", "onAdResCheckFailed - contentDownloadDuration: %d", Long.valueOf(jLongValue2));
                amVarF.w(String.valueOf(jLongValue2));
            }
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdResCheckFailed:", "AnalysisReport", th2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00f4  */
    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, Long l10, Long l11, Long l12, Long l13, boolean z10, ContentRecord contentRecord, String str2, long j, HttpConnection httpConnection) {
        char c10;
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAdResDownloadSuccess, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a("5");
            amVarF.t("isCached:" + z10);
            amVarF.s(str);
            if (!TextUtils.isEmpty(str2)) {
                amVarF.z(str2);
            }
            if (l12 != null) {
                if (l10 != null) {
                    long jLongValue = l12.longValue() - l10.longValue();
                    lw.a("AnalysisReport", "onAdResDownloadSuccess - adReqToContentDownloadDuration: %d", Long.valueOf(jLongValue));
                    amVarF.v(String.valueOf(jLongValue));
                }
                if (l11 != null) {
                    long jLongValue2 = l12.longValue() - l11.longValue();
                    lw.a("AnalysisReport", "onAdResDownloadSuccess - contentDownloadDuration: %d", Long.valueOf(jLongValue2));
                    amVarF.w(String.valueOf(jLongValue2));
                    if (jLongValue2 <= 0 || j <= 0) {
                        c10 = 0;
                    } else {
                        long j10 = ((100000 * j) / jLongValue2) / 100;
                        amVarF.d(j10);
                        if (lw.a()) {
                            c10 = 0;
                            lw.a("AnalysisReport", "onAdResDownloadSuccess - total download time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s)", Long.valueOf(jLongValue2), Long.valueOf(j), Long.valueOf(j10));
                        } else {
                            c10 = 0;
                        }
                        lx lxVarA = lx.a();
                        Long lValueOf = Long.valueOf(jLongValue2);
                        Long lValueOf2 = Long.valueOf(j);
                        Long lValueOf3 = Long.valueOf(j10);
                        Integer numValueOf = Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.cf.d(this.f13949b));
                        Object[] objArr = new Object[4];
                        objArr[c10] = lValueOf;
                        objArr[1] = lValueOf2;
                        objArr[2] = lValueOf3;
                        objArr[3] = numValueOf;
                        lxVarA.a("AnalysisReport", "onAdResDownloadSuccess - total download time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s), network type: %d", objArr);
                    }
                } else {
                    c10 = 0;
                }
                if (l13 != null && !z10) {
                    long jLongValue3 = l13.longValue() - l12.longValue();
                    if (lw.a()) {
                        Object[] objArr2 = new Object[1];
                        objArr2[c10] = Long.valueOf(jLongValue3);
                        lw.a("AnalysisReport", "onAdResDownloadSuccess - fileOperateDuration: %s", objArr2);
                    }
                    amVarF.b(jLongValue3);
                }
            }
            amVarF.e(j);
            String strB = db.b(this.f13949b);
            if (!TextUtils.isEmpty(strB)) {
                amVarF.f(com.huawei.openalliance.ad.ppskit.utils.ao.f(strB).longValue());
                amVarF.g(com.huawei.openalliance.ad.ppskit.utils.ao.e(strB).longValue());
            }
            String strC = db.c(this.f13949b);
            if (!TextUtils.isEmpty(strC)) {
                amVarF.h(com.huawei.openalliance.ad.ppskit.utils.ao.f(strC).longValue());
                amVarF.i(com.huawei.openalliance.ad.ppskit.utils.ao.e(strC).longValue());
            }
            amVarF.A(contentRecord.R());
            a(amVarF, httpConnection, str);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdResDownloadSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, Long l10, Long l11, boolean z10, ContentRecord contentRecord, String str2, HttpConnection httpConnection) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAdResDownload, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.ai);
            amVarF.s(str);
            amVarF.z(str2);
            amVarF.A(contentRecord.R());
            a(amVarF, httpConnection, str);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdResDownload:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, int i10, int i11) {
        try {
            if (de.a(str2) || i10 <= 0) {
                lw.b("AnalysisReport", "no fc");
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.bJ);
            amVarC.q(str2);
            amVarC.a(i11);
            amVarC.z(String.valueOf(i10));
            new ti(this.f13949b, null).a(str, amVarC, false, true);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "fc analysis err, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, int i10, int i11, long j, boolean z10, Response response, String str3, boolean z11) {
        int iQ;
        String str4;
        if (i10 == 16) {
            return;
        }
        if (response == null) {
            iQ = 0;
        } else {
            try {
                iQ = response.q();
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("onAdRequestSuccess:", "AnalysisReport", th2);
                return;
            }
        }
        am amVarC = c(str, iQ);
        if (amVarC == null) {
            return;
        }
        if (iQ == 1) {
            str4 = am.al;
        } else if (iQ == 3 || iQ == 5) {
            str4 = am.f13887bg;
        } else {
            str4 = z10 ? am.A : "7";
        }
        amVarC.a(str4);
        if (ConfigSpHandler.a(this.f13949b).aR() || !am.A.equals(amVarC.a())) {
            amVarC.O(z11 ? "1" : "0");
            amVarC.u(str2);
            amVarC.t("retCode:" + i11);
            amVarC.a(i10);
            amVarC.ao(str3);
            a(amVarC, response, j);
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(str, amVarC, false, false);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, int i10, int i11, Integer num, boolean z10, AdTimeStatistics adTimeStatistics) {
        am amVarC;
        try {
            if (!ConfigSpHandler.a(this.f13949b).aR() || i10 == 16 || (amVarC = c(str)) == null) {
                return;
            }
            amVarC.a(am.aX);
            amVarC.u(str2);
            amVarC.a(i10);
            amVarC.b(Integer.valueOf(!z10 ? 1 : 0));
            amVarC.ao(bq.b(adTimeStatistics));
            amVarC.A(String.valueOf(i11));
            if (num != null) {
                amVarC.B(String.valueOf(num));
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdCounting:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, int i10, int i11, String str3, int i12, long j, boolean z10, Response response) {
        int iQ;
        String str4;
        if (i10 == 16) {
            return;
        }
        if (response == null) {
            iQ = 0;
        } else {
            try {
                iQ = response.q();
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("onAdRequestFail:", "AnalysisReport", th2);
                return;
            }
        }
        am amVarC = c(str, iQ);
        if (amVarC == null) {
            return;
        }
        if (iQ == 1) {
            str4 = am.am;
        } else if (iQ == 3 || iQ == 5) {
            str4 = am.f13888bh;
        } else {
            str4 = z10 ? am.B : "8";
        }
        amVarC.a(str4);
        if ("8".equals(amVarC.a())) {
            return;
        }
        if (ConfigSpHandler.a(this.f13949b).aR() || !am.B.equals(amVarC.a())) {
            amVarC.u(str2);
            amVarC.t("httpCode:" + i11 + ", reason:" + str3 + ", retCode:" + i12);
            amVarC.a(i10);
            a(amVarC, response, j);
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(str, amVarC, false, true);
        }
    }

    /* JADX WARN: Code duplicated, block: B:143:0x00ec A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x007f  */
    /* JADX WARN: Code duplicated, block: B:39:0x0083 A[Catch: all -> 0x0031, TryCatch #1 {all -> 0x0031, blocks: (B:6:0x0016, B:12:0x002d, B:25:0x004a, B:27:0x0056, B:30:0x0062, B:32:0x0072, B:39:0x0083, B:41:0x0089, B:44:0x0091, B:45:0x0094, B:49:0x00b2, B:51:0x00b7, B:52:0x00d4, B:68:0x010b, B:71:0x012a, B:72:0x012f, B:74:0x0138, B:75:0x018f, B:78:0x019e, B:80:0x01a6, B:84:0x01b4, B:87:0x01c2, B:89:0x01c8, B:101:0x01ec, B:103:0x01f2, B:106:0x0207, B:108:0x020d, B:112:0x0228, B:119:0x0247, B:121:0x0259, B:123:0x026c, B:125:0x0272, B:126:0x0277, B:128:0x027d, B:129:0x0284, B:131:0x028d, B:133:0x029f, B:134:0x02b1, B:130:0x0288, B:111:0x0224, B:99:0x01e4, B:95:0x01da, B:83:0x01b0, B:135:0x02b7, B:65:0x0104, B:19:0x003b, B:24:0x0047, B:5:0x0012, B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:141:0x0012, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:40:0x0088  */
    /* JADX WARN: Code duplicated, block: B:47:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:51:0x00b7 A[Catch: all -> 0x0031, TryCatch #1 {all -> 0x0031, blocks: (B:6:0x0016, B:12:0x002d, B:25:0x004a, B:27:0x0056, B:30:0x0062, B:32:0x0072, B:39:0x0083, B:41:0x0089, B:44:0x0091, B:45:0x0094, B:49:0x00b2, B:51:0x00b7, B:52:0x00d4, B:68:0x010b, B:71:0x012a, B:72:0x012f, B:74:0x0138, B:75:0x018f, B:78:0x019e, B:80:0x01a6, B:84:0x01b4, B:87:0x01c2, B:89:0x01c8, B:101:0x01ec, B:103:0x01f2, B:106:0x0207, B:108:0x020d, B:112:0x0228, B:119:0x0247, B:121:0x0259, B:123:0x026c, B:125:0x0272, B:126:0x0277, B:128:0x027d, B:129:0x0284, B:131:0x028d, B:133:0x029f, B:134:0x02b1, B:130:0x0288, B:111:0x0224, B:99:0x01e4, B:95:0x01da, B:83:0x01b0, B:135:0x02b7, B:65:0x0104, B:19:0x003b, B:24:0x0047, B:5:0x0012, B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:141:0x0012, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:55:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:58:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:62:0x00fc A[Catch: all -> 0x0104, TryCatch #2 {all -> 0x0104, blocks: (B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:143:0x00ec, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x0100 A[Catch: all -> 0x0104, TRY_LEAVE, TryCatch #2 {all -> 0x0104, blocks: (B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:143:0x00ec, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x0108  */
    /* JADX WARN: Code duplicated, block: B:68:0x010b A[Catch: all -> 0x0031, TryCatch #1 {all -> 0x0031, blocks: (B:6:0x0016, B:12:0x002d, B:25:0x004a, B:27:0x0056, B:30:0x0062, B:32:0x0072, B:39:0x0083, B:41:0x0089, B:44:0x0091, B:45:0x0094, B:49:0x00b2, B:51:0x00b7, B:52:0x00d4, B:68:0x010b, B:71:0x012a, B:72:0x012f, B:74:0x0138, B:75:0x018f, B:78:0x019e, B:80:0x01a6, B:84:0x01b4, B:87:0x01c2, B:89:0x01c8, B:101:0x01ec, B:103:0x01f2, B:106:0x0207, B:108:0x020d, B:112:0x0228, B:119:0x0247, B:121:0x0259, B:123:0x026c, B:125:0x0272, B:126:0x0277, B:128:0x027d, B:129:0x0284, B:131:0x028d, B:133:0x029f, B:134:0x02b1, B:130:0x0288, B:111:0x0224, B:99:0x01e4, B:95:0x01da, B:83:0x01b0, B:135:0x02b7, B:65:0x0104, B:19:0x003b, B:24:0x0047, B:5:0x0012, B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:141:0x0012, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:69:0x0126  */
    /* JADX WARN: Code duplicated, block: B:71:0x012a A[Catch: all -> 0x0031, TryCatch #1 {all -> 0x0031, blocks: (B:6:0x0016, B:12:0x002d, B:25:0x004a, B:27:0x0056, B:30:0x0062, B:32:0x0072, B:39:0x0083, B:41:0x0089, B:44:0x0091, B:45:0x0094, B:49:0x00b2, B:51:0x00b7, B:52:0x00d4, B:68:0x010b, B:71:0x012a, B:72:0x012f, B:74:0x0138, B:75:0x018f, B:78:0x019e, B:80:0x01a6, B:84:0x01b4, B:87:0x01c2, B:89:0x01c8, B:101:0x01ec, B:103:0x01f2, B:106:0x0207, B:108:0x020d, B:112:0x0228, B:119:0x0247, B:121:0x0259, B:123:0x026c, B:125:0x0272, B:126:0x0277, B:128:0x027d, B:129:0x0284, B:131:0x028d, B:133:0x029f, B:134:0x02b1, B:130:0x0288, B:111:0x0224, B:99:0x01e4, B:95:0x01da, B:83:0x01b0, B:135:0x02b7, B:65:0x0104, B:19:0x003b, B:24:0x0047, B:5:0x0012, B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:141:0x0012, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0138 A[Catch: all -> 0x0031, TryCatch #1 {all -> 0x0031, blocks: (B:6:0x0016, B:12:0x002d, B:25:0x004a, B:27:0x0056, B:30:0x0062, B:32:0x0072, B:39:0x0083, B:41:0x0089, B:44:0x0091, B:45:0x0094, B:49:0x00b2, B:51:0x00b7, B:52:0x00d4, B:68:0x010b, B:71:0x012a, B:72:0x012f, B:74:0x0138, B:75:0x018f, B:78:0x019e, B:80:0x01a6, B:84:0x01b4, B:87:0x01c2, B:89:0x01c8, B:101:0x01ec, B:103:0x01f2, B:106:0x0207, B:108:0x020d, B:112:0x0228, B:119:0x0247, B:121:0x0259, B:123:0x026c, B:125:0x0272, B:126:0x0277, B:128:0x027d, B:129:0x0284, B:131:0x028d, B:133:0x029f, B:134:0x02b1, B:130:0x0288, B:111:0x0224, B:99:0x01e4, B:95:0x01da, B:83:0x01b0, B:135:0x02b7, B:65:0x0104, B:19:0x003b, B:24:0x0047, B:5:0x0012, B:60:0x00ec, B:62:0x00fc, B:63:0x0100), top: B:141:0x0012, inners: #2 }] */
    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, int i10, long j, AdSlotParam adSlotParam, Response response, String str3, boolean z10) {
        int iQ;
        String str4;
        boolean z11;
        RequestOptions requestOptionsQ;
        String str5;
        boolean z12;
        char c10;
        ti tiVar;
        am amVar;
        av avVar = this;
        String str6 = str;
        if (response == null) {
            iQ = 0;
        } else {
            try {
                iQ = response.q();
            } catch (Throwable th2) {
                th = th2;
            }
        }
        am amVarC = avVar.c(str6, iQ);
        if (amVarC == null) {
            return;
        }
        boolean z13 = true;
        if (iQ != 1) {
            if (iQ == 3 || iQ == 5) {
                amVarC.a(am.f13886bf);
            } else {
                str4 = adSlotParam != null ? adSlotParam.k() : false ? am.f13910z : "6";
            }
            if (ConfigSpHandler.a(avVar.f13949b).aR() && am.f13910z.equals(amVarC.a())) {
                return;
            }
            amVarC.u(str2);
            amVarC.a(i10);
            if (!"6".equals(amVarC.a()) || am.f13886bf.equals(amVarC.a())) {
                z11 = true;
            } else {
                z11 = false;
            }
            Location locationA = null;
            if (adSlotParam != null) {
                requestOptionsQ = adSlotParam.q();
            } else {
                requestOptionsQ = null;
            }
            boolean zA = com.huawei.openalliance.ad.ppskit.utils.bs.a(requestOptionsQ);
            if (z11 && zA) {
                avVar.c(amVarC, str6);
            }
            avVar.a(amVarC, str6);
            avVar.b(amVarC, str6);
            amVarC.ae(com.huawei.openalliance.ad.ppskit.utils.ah.a(avVar.f13949b, str6));
            avVar.a(amVarC, response, j);
            avVar.a(amVarC, response);
            if (z10) {
                str5 = "1";
            } else {
                str5 = "0";
            }
            amVarC.Q(str5);
            if (response != null) {
                amVarC.B(String.valueOf(response.i()));
                amVarC.y(response.h());
                amVarC.P(String.valueOf(response.n() ? 1 : 0));
            }
            if ("6".equals(amVarC.a())) {
                if (16 == i10) {
                    z12 = false;
                } else {
                    z12 = true;
                }
                if (response == null) {
                    try {
                        if (avVar.b(((AdContentRsp) response.b()).b())) {
                            amVarC.c(7);
                        } else {
                            amVarC.c(8);
                        }
                    } catch (Throwable unused) {
                        amVarC.c(8);
                    }
                } else {
                    amVarC.c(8);
                }
                androidx.appcompat.widget.q.e("onAdRequest:", "AnalysisReport", th);
                return;
            }
            z12 = true;
            if (adSlotParam != null) {
                amVarC.e(adSlotParam.O());
                c10 = 7;
                lw.a("AnalysisReport", "grpIdCode: %s", Integer.valueOf(amVarC.bj()));
            } else {
                c10 = 7;
            }
            if (z11) {
                amVarC.ao(str3);
            }
            if (lw.a()) {
                Integer numValueOf = Integer.valueOf(i10);
                Long lValueOf = Long.valueOf(j);
                Long lValueOf2 = Long.valueOf(amVarC.B());
                Long lValueOf3 = Long.valueOf(amVarC.ab());
                Long lValueOf4 = Long.valueOf(amVarC.C());
                Long lValueOf5 = Long.valueOf(amVarC.ac());
                String strX = amVarC.X();
                Object[] objArr = new Object[8];
                objArr[0] = str2;
                objArr[1] = numValueOf;
                objArr[2] = lValueOf;
                objArr[3] = lValueOf2;
                objArr[4] = lValueOf3;
                objArr[5] = lValueOf4;
                objArr[6] = lValueOf5;
                objArr[c10] = strX;
                lw.a("AnalysisReport", "onAdRequest requestId: %s  adType: %s duration: %s ms netDuration1: %s ms netDuration2: %s ms dspCost: %s ms dsp1Cost: %s ms bodyGzipped: %s", objArr);
                lw.a("AnalysisReport", "local process delay: %s", Long.valueOf(j - amVarC.B()));
            }
            Context context = avVar.f13949b;
            tiVar = new ti(context, ws.a(context, i10));
            if (z11 || !zA || !du.a(avVar.f13949b, str6)) {
                tiVar.a(str6, amVarC, z12, false);
            }
            boolean zB = com.huawei.openalliance.ad.ppskit.utils.ay.b(avVar.f13949b);
            Boolean boolI = adSlotParam == null ? null : adSlotParam.i();
            if (!ConfigSpHandler.a(avVar.f13949b).l() || (boolI != null && boolI.booleanValue() && !s.a(avVar.f13949b).c())) {
                z13 = false;
            }
            Location locationP = adSlotParam == null ? null : adSlotParam.p();
            if (!zB) {
                locationA = locationP;
            } else if (z13) {
                locationA = com.huawei.openalliance.ad.ppskit.utils.bs.a(avVar.f13949b, str6, null, locationP);
            }
            int iE = locationA != null ? locationA.e() : 0;
            amVarC.S(String.valueOf(iE));
            kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(avVar.f13949b);
            if (klVarA.h(str6, 2) && locationA != null && locationA.h()) {
                Double dC = locationP.c();
                Double dB = locationP.b();
                amVarC.b(dC);
                amVarC.a(dB);
                Long lD = locationA.d();
                amVarC.m(lD == null ? 0L : lD.longValue());
                try {
                    avVar.a(amVarC, dB, dC, iE, str6);
                    avVar = avVar;
                    amVar = amVarC;
                    str6 = str6;
                } catch (Throwable th3) {
                    th = th3;
                }
            } else {
                amVar = amVarC;
            }
            amVar.n(System.currentTimeMillis());
            int iAt = klVarA.at(str6);
            if (klVarA.h(str6, 3)) {
                Pair<Integer, List<WifiInfo>> pairA = du.a(avVar.f13949b);
                Integer num = (Integer) pairA.first;
                num.intValue();
                List listSubList = (List) pairA.second;
                if (listSubList != null && listSubList.size() > iAt) {
                    listSubList = listSubList.subList(0, iAt);
                }
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listSubList)) {
                    amVar.ak(bq.b(listSubList));
                }
                amVar.f(num);
            } else {
                lw.a("AnalysisReport", "mediaColWifiSwitch is off");
            }
            amVar.a(Long.valueOf(dh.j()));
            if (klVarA.h(str6, 4)) {
                a(avVar.f13949b, iAt, amVar, str6, tiVar, z12);
                return;
            } else {
                tiVar.a(str6, amVar, z12, false);
                return;
            }
        }
        str4 = am.ak;
        amVarC.a(str4);
        if (ConfigSpHandler.a(avVar.f13949b).aR()) {
        }
        amVarC.u(str2);
        amVarC.a(i10);
        if ("6".equals(amVarC.a())) {
            z11 = true;
        } else {
            z11 = true;
        }
        Location locationA2 = null;
        if (adSlotParam != null) {
            requestOptionsQ = adSlotParam.q();
        } else {
            requestOptionsQ = null;
        }
        boolean zA2 = com.huawei.openalliance.ad.ppskit.utils.bs.a(requestOptionsQ);
        if (z11) {
            avVar.c(amVarC, str6);
        }
        avVar.a(amVarC, str6);
        avVar.b(amVarC, str6);
        amVarC.ae(com.huawei.openalliance.ad.ppskit.utils.ah.a(avVar.f13949b, str6));
        avVar.a(amVarC, response, j);
        avVar.a(amVarC, response);
        if (z10) {
            str5 = "1";
        } else {
            str5 = "0";
        }
        amVarC.Q(str5);
        if (response != null) {
            amVarC.B(String.valueOf(response.i()));
            amVarC.y(response.h());
            amVarC.P(String.valueOf(response.n() ? 1 : 0));
        }
        if ("6".equals(amVarC.a())) {
            if (16 == i10) {
                z12 = false;
            } else {
                z12 = true;
            }
            if (response == null) {
                amVarC.c(8);
            } else if (avVar.b(((AdContentRsp) response.b()).b())) {
                amVarC.c(7);
            } else {
                amVarC.c(8);
            }
            androidx.appcompat.widget.q.e("onAdRequest:", "AnalysisReport", th);
            return;
        }
        z12 = true;
        if (adSlotParam != null) {
            amVarC.e(adSlotParam.O());
            c10 = 7;
            lw.a("AnalysisReport", "grpIdCode: %s", Integer.valueOf(amVarC.bj()));
        } else {
            c10 = 7;
        }
        if (z11) {
            amVarC.ao(str3);
        }
        if (lw.a()) {
            Integer numValueOf2 = Integer.valueOf(i10);
            Long lValueOf6 = Long.valueOf(j);
            Long lValueOf7 = Long.valueOf(amVarC.B());
            Long lValueOf8 = Long.valueOf(amVarC.ab());
            Long lValueOf9 = Long.valueOf(amVarC.C());
            Long lValueOf10 = Long.valueOf(amVarC.ac());
            String strX2 = amVarC.X();
            Object[] objArr2 = new Object[8];
            objArr2[0] = str2;
            objArr2[1] = numValueOf2;
            objArr2[2] = lValueOf6;
            objArr2[3] = lValueOf7;
            objArr2[4] = lValueOf8;
            objArr2[5] = lValueOf9;
            objArr2[6] = lValueOf10;
            objArr2[c10] = strX2;
            lw.a("AnalysisReport", "onAdRequest requestId: %s  adType: %s duration: %s ms netDuration1: %s ms netDuration2: %s ms dspCost: %s ms dsp1Cost: %s ms bodyGzipped: %s", objArr2);
            lw.a("AnalysisReport", "local process delay: %s", Long.valueOf(j - amVarC.B()));
        }
        Context context2 = avVar.f13949b;
        tiVar = new ti(context2, ws.a(context2, i10));
        if (z11) {
        }
        tiVar.a(str6, amVarC, z12, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, ContentRecord contentRecord, long j) {
        try {
            if (str2 == null || contentRecord == null) {
                lw.c("AnalysisReport", "onAdExpire, contentRecord or ExceptionType is null ");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(str2);
            if (j > 0) {
                amVarD.b(j);
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a()), contentRecord).a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdInvalid:", "AnalysisReport", th2);
        }
    }

    public void a(String str, String str2, String str3, int i10, int i11, String str4, String str5) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.ar);
            amVarB.q(str3);
            amVarB.u(str2);
            amVarB.a(i10);
            amVarB.c(i11);
            amVarB.z(str4);
            amVarB.t(str5);
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(amVarB.m(), amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onInnerError:", "AnalysisReport", th2);
        }
    }

    public void a(String str, String str2, String str3, int i10, String str4) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.bI);
            amVarB.c(i10);
            amVarB.z(str2);
            amVarB.A(str3);
            amVarB.B(str4);
            new ti(this.f13949b, null).a(amVarB.m(), amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("reportDynamicLoaderExceptionEvent:", "AnalysisReport", th2);
        }
    }

    public void a(String str, String str2, String str3, long j) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.bI);
            amVarB.c(0);
            amVarB.a(j);
            amVarB.z(str2);
            amVarB.A(str3);
            new ti(this.f13949b, null).a(amVarB.m(), amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("reportDynamicLoaderSuccessEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(String str, String str2, List<String> list, int i10, Response response) {
        String simpleName;
        String message;
        int iA;
        Throwable thM;
        if (response == null || (thM = response.m()) == null) {
            simpleName = null;
            message = "unknown";
            iA = -1;
        } else {
            simpleName = thM.getClass().getSimpleName();
            message = thM.getMessage();
            iA = a(thM);
        }
        String str3 = simpleName;
        String str4 = message;
        for (String str5 : list) {
            if (!TextUtils.isEmpty(str5)) {
                a(str, str2, str5, i10, iA, str3, str4);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bc
    public void a(List<ContentResource> list) {
        try {
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                lw.c("AnalysisReport", "onContentResourceRemoved, contentRecord is null");
                return;
            }
            StringBuilder sb2 = new StringBuilder();
            int size = list.size();
            String strA = null;
            int iD = -1;
            int iG = 1;
            for (int i10 = 0; i10 < size; i10++) {
                ContentResource contentResource = list.get(i10);
                if (i10 == 0) {
                    iD = contentResource.d();
                    iG = contentResource.g();
                    strA = contentResource.a();
                } else {
                    sb2.append(",");
                }
                sb2.append(contentResource.c());
                sb2.append("#");
                sb2.append(contentResource.d());
                sb2.append("#");
                sb2.append(contentResource.h());
                sb2.append("#");
                sb2.append(contentResource.e());
                sb2.append("#");
                sb2.append(contentResource.b());
            }
            String packageName = this.f13949b.getPackageName();
            am amVarC = c(packageName);
            if (amVarC == null) {
                lw.b("AnalysisReport", "onContentResourceRemoved analysisInfo is null");
                return;
            }
            lw.a("AnalysisReport", "onContentResourceRemoved analysisInfo not null");
            amVarC.a(iD);
            amVarC.a(am.an);
            amVarC.t(sb2.toString());
            amVarC.b(Integer.valueOf(iG));
            amVarC.s(strA);
            Context context = this.f13949b;
            new ti(context, ws.a(context, -1)).a(packageName, amVarC, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onContentResourceRemoved:", "AnalysisReport", th2);
        }
    }
}
