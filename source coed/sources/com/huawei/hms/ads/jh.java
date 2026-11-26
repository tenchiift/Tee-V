package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class jh {
    public static AdEventReport Code(AdContentData adContentData) {
        AdEventReport adEventReport = new AdEventReport();
        if (adContentData != null) {
            adEventReport.Code(adContentData.Z());
            adEventReport.V(adContentData.L());
            adEventReport.B(adContentData.F());
            adEventReport.C(adContentData.K());
            adEventReport.L(adContentData.al());
            adEventReport.Z(adContentData.ao());
            adEventReport.Code(adContentData.aA());
            adEventReport.Z(adContentData.aE());
            adEventReport.b(adContentData.aD());
            adEventReport.c(adContentData.D());
            adEventReport.B(adContentData.aM());
            adEventReport.Code(adContentData.I());
        }
        return adEventReport;
    }

    public static void Code(Context context, AdContentData adContentData) {
        Code(context, "reportShowStartEvent", Code(adContentData));
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str) {
        Code(context, adContentData, i10, i11, (List<String>) null, str);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, int i12, MaterialClickInfo materialClickInfo, String str2, int[] iArr) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        if (!com.huawei.openalliance.ad.utils.ad.Code(iArr) && iArr.length > 1) {
            adEventReportCode.D(Integer.valueOf(iArr[0]));
            adEventReportCode.L(Integer.valueOf(iArr[1]));
            adEventReportCode.a(Integer.valueOf(com.huawei.openalliance.ad.utils.bb.L(context)));
        }
        adEventReportCode.Z(str);
        adEventReportCode.V(Integer.valueOf(i12));
        adEventReportCode.D(str2);
        if (materialClickInfo != null) {
            adEventReportCode.S(materialClickInfo.Code());
            adEventReportCode.F(materialClickInfo.V());
            adEventReportCode.a(materialClickInfo.I());
            adEventReportCode.b(materialClickInfo.Z());
            adEventReportCode.Code(materialClickInfo.S());
            adEventReportCode.c(materialClickInfo.B());
            adEventReportCode.d(materialClickInfo.C());
        }
        adEventReportCode.Z(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        Code(context, "rptClickEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, int i12, String str2) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        adEventReportCode.Z(str);
        adEventReportCode.V(Integer.valueOf(i12));
        adEventReportCode.D(str2);
        adEventReportCode.Z(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        Code(context, "rptClickEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, int i12, String str2, int[] iArr) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        adEventReportCode.Z(str);
        adEventReportCode.V(Integer.valueOf(i12));
        adEventReportCode.D(str2);
        if (!com.huawei.openalliance.ad.utils.ad.Code(iArr) && iArr.length > 1) {
            adEventReportCode.D(Integer.valueOf(iArr[0]));
            adEventReportCode.L(Integer.valueOf(iArr[1]));
            adEventReportCode.a(Integer.valueOf(com.huawei.openalliance.ad.utils.bb.L(context)));
        }
        adEventReportCode.Z(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        Code(context, "rptClickEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, MaterialClickInfo materialClickInfo, String str2, int[] iArr) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        if (!com.huawei.openalliance.ad.utils.ad.Code(iArr) && iArr.length > 1) {
            adEventReportCode.D(Integer.valueOf(iArr[0]));
            adEventReportCode.L(Integer.valueOf(iArr[1]));
            adEventReportCode.a(Integer.valueOf(com.huawei.openalliance.ad.utils.bb.L(context)));
        }
        adEventReportCode.Z(str);
        adEventReportCode.D(str2);
        if (materialClickInfo != null) {
            adEventReportCode.S(materialClickInfo.Code());
            adEventReportCode.F(materialClickInfo.V());
            adEventReportCode.a(materialClickInfo.I());
            adEventReportCode.b(materialClickInfo.Z());
            adEventReportCode.Code(materialClickInfo.S());
            adEventReportCode.c(materialClickInfo.B());
            adEventReportCode.d(materialClickInfo.C());
        }
        adEventReportCode.Z(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        Code(context, "rptClickEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, String str2) {
        Code(context, adContentData, i10, i11, str, (MaterialClickInfo) null, str2, new int[0]);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, String str, String str2, int[] iArr) {
        Code(context, adContentData, i10, i11, str, (MaterialClickInfo) null, str2, iArr);
    }

    public static void Code(Context context, AdContentData adContentData, int i10, int i11, List<String> list) {
        Code(context, adContentData, i10, i11, list, (String) null);
    }

    private static void Code(Context context, AdContentData adContentData, int i10, int i11, List<String> list, String str) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        adEventReportCode.Code(list);
        if (!com.huawei.openalliance.ad.utils.ax.Code(str)) {
            adEventReportCode.I(str);
        }
        Code(context, "rptCloseEvt", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, long j, int i10) {
        jg.a aVar = new jg.a();
        aVar.Code(Long.valueOf(j)).Code(Integer.valueOf(i10));
        Code(context, adContentData, true, aVar.Code());
    }

    public static void Code(Context context, AdContentData adContentData, jg jgVar) {
        Code(context, adContentData, false, jgVar);
    }

    public static void Code(Context context, AdContentData adContentData, jg jgVar, String str) {
        Code(context, adContentData, false, jgVar, str);
    }

    public static void Code(Context context, AdContentData adContentData, Integer num) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(num);
        Code(context, "rptAppOpenEvt", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, Integer num, String str) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(num);
        adEventReportCode.S(str);
        Code(context, "rptAppInstallEvt", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, Long l10, Integer num, Integer num2, Long l11, Boolean bool) {
        jg.a aVar = new jg.a();
        aVar.Code(l10).Code(num).V(num2).V(l11).Code(bool);
        Code(context, adContentData, false, aVar.Code());
    }

    public static void Code(Context context, AdContentData adContentData, Long l10, Integer num, Integer num2, String str) {
        jg.a aVar = new jg.a();
        aVar.Code(l10);
        aVar.Code(num);
        aVar.V(num2);
        aVar.Code(str);
        Code(context, adContentData, false, aVar.Code());
    }

    public static void Code(Context context, AdContentData adContentData, String str) {
        Code(context, adContentData, str, (Long) null, (Boolean) null);
    }

    public static void Code(Context context, AdContentData adContentData, String str, int i10, int i11, String str2, int i12, String str3, MaterialClickInfo materialClickInfo) {
        Code(context, adContentData, str, i10, i11, str2, i12, str3, null, null, materialClickInfo);
    }

    public static void Code(Context context, AdContentData adContentData, String str, int i10, int i11, String str2, int i12, String str3, Long l10, Boolean bool, MaterialClickInfo materialClickInfo) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(i10);
        adEventReportCode.I(i11);
        adEventReportCode.Z(str2);
        adEventReportCode.V(Integer.valueOf(i12));
        adEventReportCode.S(str);
        adEventReportCode.D(str3);
        adEventReportCode.Z(l10);
        adEventReportCode.Code(bool);
        if (materialClickInfo != null) {
            adEventReportCode.S(materialClickInfo.Code());
            adEventReportCode.F(materialClickInfo.V());
            adEventReportCode.a(materialClickInfo.I());
            adEventReportCode.b(materialClickInfo.Z());
            adEventReportCode.Code(materialClickInfo.S());
            adEventReportCode.c(materialClickInfo.B());
            adEventReportCode.d(materialClickInfo.C());
        }
        Code(context, "rptClickEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, String str, Integer num, Integer num2) {
        Code(context, adContentData, str, num, num2, (Long) null, (Boolean) null);
    }

    public static void Code(Context context, AdContentData adContentData, String str, Integer num, Integer num2, Long l10, Boolean bool) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.I(str);
        adEventReportCode.B(num);
        adEventReportCode.C(num2);
        adEventReportCode.Z(l10);
        adEventReportCode.Code(bool);
        Code(context, "rptIntentOpenEvt", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, String str, Long l10, Boolean bool) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.S(str);
        Code(context, "reportShowStartEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, String str, Long l10, Integer num, Integer num2, String str2) {
        jg.a aVar = new jg.a();
        aVar.V(str).Code(l10).Code(num).V(num2).Code(str2);
        Code(context, adContentData, false, aVar.Code());
    }

    public static void Code(Context context, AdContentData adContentData, String str, Long l10, Long l11, Integer num, Integer num2) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.I(str);
        adEventReportCode.V(l10);
        adEventReportCode.I(l11);
        adEventReportCode.I(num);
        adEventReportCode.Z(num2);
        Code(context, "rptVideoStateEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, String str, Long l10, Long l11, Integer num, Integer num2, String str2) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.I(str);
        adEventReportCode.V(l10);
        adEventReportCode.I(l11);
        adEventReportCode.I(num);
        adEventReportCode.Z(num2);
        adEventReportCode.S(str2);
        Code(context, "rptVideoStateEvent", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, String str, String str2, String str3) {
        AdEventReport adEventReportCode = Code(adContentData);
        if (str != null) {
            adEventReportCode.S(str);
        } else {
            ex.I(com.huawei.openalliance.ad.ppskit.constant.fv.j, "on ad rewarded, customData is null");
        }
        if (str2 != null) {
            adEventReportCode.F(str2);
        } else {
            ex.I(com.huawei.openalliance.ad.ppskit.constant.fv.j, "on ad rewarded, userId is null");
        }
        adEventReportCode.D(str3);
        Code(context, "adOnRewarded", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, List<FeedbackInfo> list, int i10) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.S(String.valueOf(i10));
        adEventReportCode.V(list);
        Code(context, "rptFeedbackEvt", adEventReportCode);
    }

    public static void Code(Context context, AdContentData adContentData, boolean z10) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.I(z10);
        Code(context, "rptSoundBtnEvent", adEventReportCode);
    }

    private static void Code(Context context, AdContentData adContentData, boolean z10, jg jgVar) {
        Code(context, adContentData, z10, jgVar, (String) null);
    }

    private static void Code(Context context, AdContentData adContentData, boolean z10, jg jgVar, String str) {
        if (adContentData == null) {
            ex.I("EvtProcessor", "on ad show, ad data is null");
            return;
        }
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.V(z10);
        if (jgVar != null) {
            if (jgVar.S() != null) {
                adEventReportCode.S(jgVar.S());
            }
            if (jgVar.Code() != null) {
                adEventReportCode.Code(jgVar.Code());
            }
            if (jgVar.V() != null) {
                adEventReportCode.Code(jgVar.V());
            }
            if (jgVar.I() != null) {
                adEventReportCode.V(jgVar.I());
            }
            if (jgVar.Z() != null) {
                adEventReportCode.D(jgVar.Z());
            }
            if (jgVar.B() != null) {
                adEventReportCode.Z(jgVar.B());
            }
            if (jgVar.C() != null) {
                adEventReportCode.Code(jgVar.C());
            }
            if (jgVar.F() != null) {
                adEventReportCode.d(jgVar.F());
            }
        }
        if (!com.huawei.openalliance.ad.utils.ax.Code(str)) {
            adEventReportCode.I(str);
        }
        Code(context, "reportShowEvent", adEventReportCode);
    }

    private static void Code(Context context, String str, AdEventReport adEventReport) {
        if (context == null) {
            return;
        }
        com.huawei.openalliance.ad.ipc.h.Code(context, adEventReport.u()).Code(str, com.huawei.openalliance.ad.utils.aa.V(adEventReport), null, null);
    }

    public static void V(Context context, AdContentData adContentData) {
        Code(context, "rptAdServe", Code(adContentData));
    }

    public static void V(Context context, AdContentData adContentData, String str) {
        AdEventReport adEventReportCode = Code(adContentData);
        adEventReportCode.S(str);
        Code(context, "rptVastProgress", adEventReportCode);
    }
}
