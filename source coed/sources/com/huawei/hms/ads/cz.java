package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.beans.inner.ApiStatisticsReq;
import com.huawei.openalliance.ad.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.c;
import com.huawei.openalliance.ad.inter.data.d;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class cz {
    public static void Code(Context context) {
        V(context, "rptSplashAdTagClick", null, null, null);
    }

    public static <T extends d> void Code(final Context context, final int i10, final String str, final int i11, final Map<String, List<T>> map, final long j, final long j10, final long j11) {
        if (j <= 0 || j > j10) {
            return;
        }
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.3
            @Override // java.lang.Runnable
            public void run() {
                ArrayList arrayList;
                ArrayList arrayList2;
                DelayInfo delayInfo;
                if (com.huawei.openalliance.ad.utils.ai.Code(map)) {
                    arrayList = null;
                    arrayList2 = null;
                    delayInfo = null;
                } else {
                    arrayList = new ArrayList();
                    arrayList2 = new ArrayList();
                    delayInfo = null;
                    for (Map.Entry entry : map.entrySet()) {
                        arrayList.add(entry.getKey());
                        List<d> list = (List) entry.getValue();
                        if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
                            for (d dVar : list) {
                                if (dVar != null) {
                                    if (dVar instanceof c) {
                                        c cVar = (c) dVar;
                                        if (cVar.k_() != null) {
                                            delayInfo = cVar.k_();
                                        }
                                    }
                                    arrayList2.add(dVar.L());
                                }
                            }
                        }
                    }
                }
                if (delayInfo == null) {
                    delayInfo = new DelayInfo();
                }
                DelayInfo delayInfo2 = delayInfo;
                delayInfo2.Code(arrayList);
                delayInfo2.V(arrayList2);
                delayInfo2.j().Code(j);
                delayInfo2.j().V(j10);
                delayInfo2.j().c(j11);
                cz.V(context, "apistatistics", com.huawei.openalliance.ad.utils.aa.V(cz.V(j10 - j, "loadAd", str, i11, i10, delayInfo2)), null, null);
            }
        });
    }

    public static <T extends d> void Code(final Context context, final int i10, final String str, final int i11, final Map<String, List<T>> map, final long j, final DelayInfo delayInfo) {
        if (ex.Code()) {
            ex.Code("AnalysisReport", "reportE2ECostTime,  duration = %s delayInfo: %s", Long.valueOf(j), Boolean.valueOf(delayInfo != null));
        }
        if (context == null || delayInfo == null || j <= 0) {
            return;
        }
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.4
            @Override // java.lang.Runnable
            public void run() {
                ArrayList arrayList;
                ArrayList arrayList2;
                DelayInfo delayInfoK_;
                if (com.huawei.openalliance.ad.utils.ai.Code(map)) {
                    arrayList = null;
                    arrayList2 = null;
                } else {
                    arrayList = new ArrayList();
                    arrayList2 = new ArrayList();
                    for (Map.Entry entry : map.entrySet()) {
                        arrayList.add(entry.getKey());
                        List<d> list = (List) entry.getValue();
                        if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
                            for (d dVar : list) {
                                if (dVar != null) {
                                    arrayList2.add(dVar.L());
                                    if (dVar instanceof c) {
                                        c cVar = (c) dVar;
                                        if (cVar.k_() != null && (delayInfoK_ = cVar.k_()) != null && delayInfoK_.p() > 0) {
                                            delayInfo.a(delayInfoK_.p());
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                delayInfo.Code(arrayList);
                delayInfo.V(arrayList2);
                cz.V(context, "apistatistics", com.huawei.openalliance.ad.utils.aa.V(cz.V(j, "loadAd", str, i11, i10, delayInfo)), null, null);
            }
        });
    }

    public static void Code(Context context, int i10, String str, AdContentData adContentData) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.Code(adContentData);
        analysisEventReport.Code(i10);
        analysisEventReport.I(str);
        analysisEventReport.C(adContentData.L());
        analysisEventReport.S(adContentData.aD());
        analysisEventReport.F(adContentData.D());
        analysisEventReport.I(adContentData.aE());
        V(context, "rptImageLoadFailedEvent", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    public static void Code(Context context, int i10, String str, String str2, String str3) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.V(i10);
        analysisEventReport.I(str);
        analysisEventReport.Z(str2);
        analysisEventReport.B(str3);
        V(context, "reqAgPendingIntent".equals(str3) ? "rptReqAgPendingIntent" : "rptAgApiCalledEvt", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    public static void Code(Context context, AdContentData adContentData, long j, long j10) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.V(j);
        analysisEventReport.I(j10);
        if (adContentData != null) {
            analysisEventReport.C(adContentData.L());
            analysisEventReport.S(adContentData.aD());
            analysisEventReport.F(adContentData.D());
            analysisEventReport.I(adContentData.aE());
        } else {
            analysisEventReport.C("");
        }
        V(context, "rptVideoStartCostTime", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    public static void Code(Context context, AdContentData adContentData, String str) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.Code(adContentData);
        analysisEventReport.I(str);
        if (adContentData != null) {
            analysisEventReport.C(adContentData.L());
            analysisEventReport.S(adContentData.aD());
            analysisEventReport.F(adContentData.D());
            analysisEventReport.I(adContentData.aE());
        }
        V(context, "rptFeedbackAction", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    public static void Code(final Context context, final String str, final int i10, final AdContentData adContentData, final DelayInfo delayInfo) {
        if (delayInfo == null || delayInfo.Code() == null) {
            return;
        }
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.2
            @Override // java.lang.Runnable
            public void run() {
                AdContentData adContentData2 = adContentData;
                if (adContentData2 != null) {
                    delayInfo.V(adContentData2.aj());
                    delayInfo.V(Collections.singletonList(adContentData.L()));
                    delayInfo.Code(adContentData.ap());
                    delayInfo.Code(Integer.valueOf(adContentData.k()));
                    DelayInfo delayInfoAm = adContentData.am();
                    if (delayInfoAm != null) {
                        delayInfo.C(delayInfoAm.c());
                        delayInfo.Code(delayInfoAm.V());
                        delayInfo.I(delayInfoAm.Z());
                        delayInfo.B(delayInfoAm.C());
                        delayInfo.V(delayInfoAm.I());
                        delayInfo.F(delayInfoAm.g().longValue());
                        delayInfo.I(delayInfoAm.m());
                        AdTimeStatistics adTimeStatisticsJ = delayInfoAm.j();
                        if (adTimeStatisticsJ != null) {
                            AdTimeStatistics adTimeStatisticsJ2 = delayInfo.j();
                            adTimeStatisticsJ.Code(adTimeStatisticsJ2.Code());
                            adTimeStatisticsJ.V(adTimeStatisticsJ2.V());
                            adTimeStatisticsJ.c(adTimeStatisticsJ2.c());
                            adTimeStatisticsJ.d(adTimeStatisticsJ2.d());
                            adTimeStatisticsJ.e(adTimeStatisticsJ2.e());
                            delayInfo.Code(adTimeStatisticsJ);
                        }
                    }
                }
                cz.V(context, "apistatistics", com.huawei.openalliance.ad.utils.aa.V(cz.V(delayInfo.Code().longValue(), "loadAd", str, i10, cz.V(delayInfo), delayInfo)), null, null);
            }
        });
    }

    public static void Code(Context context, String str, AdContentData adContentData, String str2) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.C(str);
        analysisEventReport.I(str2);
        if (adContentData != null) {
            analysisEventReport.S(adContentData.aD());
            analysisEventReport.F(adContentData.D());
            analysisEventReport.I(adContentData.aE());
        }
        V(context, "rptArLandingPageResult", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    public static void Code(final Context context, final String str, final String str2, final int i10, final int i11, final String str3) {
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.1
            @Override // java.lang.Runnable
            public void run() {
                AnalysisEventReport analysisEventReport = new AnalysisEventReport();
                analysisEventReport.Code(i11);
                analysisEventReport.V(i10);
                analysisEventReport.I(str);
                analysisEventReport.Z(str2);
                analysisEventReport.B(str3);
                cz.V(context, "rptInnerErrorEvent", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
            }
        });
    }

    public static void Code(final Context context, final String str, final String str2, final int i10, final String str3) {
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.6
            @Override // java.lang.Runnable
            public void run() {
                AnalysisEventReport analysisEventReport = new AnalysisEventReport();
                analysisEventReport.I(str);
                analysisEventReport.Z(str2);
                analysisEventReport.Code(i10);
                analysisEventReport.B(str3);
                cz.V(context, "rptDynamicLoaderResult", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
            }
        });
    }

    public static void Code(final Context context, final String str, final String str2, final long j) {
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cz.5
            @Override // java.lang.Runnable
            public void run() {
                AnalysisEventReport analysisEventReport = new AnalysisEventReport();
                analysisEventReport.I(str);
                analysisEventReport.Z(str2);
                analysisEventReport.V(j);
                analysisEventReport.Code(0);
                cz.V(context, "rptDynamicLoaderResult", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
            }
        });
    }

    public static void Code(Context context, String str, String str2, long j, AdContentData adContentData, String str3) {
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.Code(adContentData);
        analysisEventReport.C(str2);
        analysisEventReport.I(str);
        analysisEventReport.I(j);
        analysisEventReport.V(str3);
        if (adContentData != null) {
            analysisEventReport.S(adContentData.aD());
            analysisEventReport.F(adContentData.D());
            analysisEventReport.I(adContentData.aE());
        }
        I(context, "rptExLinkedEvent", com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    private static <T> void I(Context context, String str, String str2, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        com.huawei.openalliance.ad.ipc.d.Code(context).Code(str, str2, remoteCallResultCallback, cls);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int V(DelayInfo delayInfo) {
        Integer numL;
        int iF = delayInfo.f();
        if (iF == -2) {
            Integer numF = com.huawei.openalliance.ad.utils.ax.F(delayInfo.b());
            iF = delayInfo.i() + (numF != null ? 10000 + numF.intValue() : 10000);
        } else if (iF == 494 && (numL = delayInfo.l()) != null) {
            iF = numL.intValue();
        }
        delayInfo.I(iF);
        return iF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ApiStatisticsReq V(long j, String str, String str2, int i10, int i11, DelayInfo delayInfo) {
        ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
        apiStatisticsReq.V(j);
        apiStatisticsReq.V(str);
        apiStatisticsReq.S(str2);
        apiStatisticsReq.I(i10);
        apiStatisticsReq.V(i11);
        apiStatisticsReq.Code(delayInfo);
        return apiStatisticsReq;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static <T> void V(Context context, String str, String str2, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        com.huawei.openalliance.ad.ipc.g.V(context).Code(str, str2, remoteCallResultCallback, cls);
    }
}
