package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class th {
    public static AdEventReport a(ContentRecord contentRecord) {
        AdEventReport adEventReport = new AdEventReport();
        if (contentRecord != null) {
            adEventReport.a(contentRecord.a());
            adEventReport.a(contentRecord.h());
            adEventReport.d(contentRecord.f());
            adEventReport.e(contentRecord.ac());
            adEventReport.f(contentRecord.aj());
            adEventReport.g(contentRecord.ak());
            adEventReport.a(contentRecord.aR());
            adEventReport.m(contentRecord.aU());
            adEventReport.n(contentRecord.g());
            adEventReport.f(contentRecord.aV());
            adEventReport.c(true);
            if (!TextUtils.isEmpty(contentRecord.aa()) && de.p(contentRecord.aa())) {
                adEventReport.e(Integer.parseInt(contentRecord.aa()));
            }
        }
        return adEventReport;
    }

    public static void a(Context context, ContentRecord contentRecord) {
        a(context, "reportShowStartEvent", a(contentRecord));
    }

    public static void a(Context context, ContentRecord contentRecord, int i10, int i11, List<String> list, Boolean bool) {
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(i10);
        adEventReportA.c(i11);
        if (list != null) {
            adEventReportA.a(list);
        }
        adEventReportA.b(bool);
        a(context, "rptCloseEvt", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, int i10, long j) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "onWebClose, ad data is null");
            return;
        }
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.d(i10);
        adEventReportA.a(Long.valueOf(j));
        a(context, "reportWebClose", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, long j, long j10, int i10, int i11) {
        a(context, contentRecord, bj.f14427w, j, j10, i10, i11);
    }

    public static void a(Context context, ContentRecord contentRecord, Integer num) {
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(num);
        a(context, "rptAppOpenEvt", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, Long l10, Integer num) {
        a(context, contentRecord, true, l10, num, null, null, null);
    }

    public static void a(Context context, ContentRecord contentRecord, Long l10, Integer num, tg tgVar) {
        a(context, contentRecord, true, l10, num, null, null, tgVar);
    }

    public static void a(Context context, ContentRecord contentRecord, Long l10, Integer num, Integer num2, String str, String str2) {
        tg tgVar;
        if (de.a(str2)) {
            tgVar = null;
        } else {
            tgVar = new tg();
            tgVar.b(str2);
        }
        a(context, contentRecord, false, l10, num, num2, str, tgVar);
    }

    public static void a(Context context, ContentRecord contentRecord, String str) {
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.h(str);
        a(context, "rptVastProgress", adEventReportA);
    }

    private static void a(Context context, ContentRecord contentRecord, String str, long j, long j10, int i10, int i11) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "reportVideoPlayState, ad data is null");
            return;
        }
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(str);
        adEventReportA.c(Integer.valueOf(i10));
        adEventReportA.b(Long.valueOf(j));
        adEventReportA.c(Long.valueOf(j10));
        adEventReportA.d(Integer.valueOf(i11));
        a(context, "rptVideoStateEvent", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, String str, Integer num, Integer num2) {
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(str);
        adEventReportA.e(num);
        adEventReportA.f(num2);
        a(context, "rptIntentOpenEvt", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, String str, String str2, boolean z10) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "onLandingEventReport, ad data is null");
            return;
        }
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(str);
        adEventReportA.h(str2);
        adEventReportA.a(Boolean.valueOf(z10));
        a(context, "rptLandingEvent", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, boolean z10) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "reportSoundButtonClick, ad data is null");
            return;
        }
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(z10);
        a(context, "rptSoundBtnEvent", adEventReportA);
    }

    private static void a(Context context, ContentRecord contentRecord, boolean z10, Long l10, Integer num, Integer num2, String str, tg tgVar) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "on ad show, ad data is null");
            return;
        }
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.a(z10);
        adEventReportA.a(l10);
        adEventReportA.a(num);
        if (num2 != null) {
            adEventReportA.b(num2);
        }
        if (tgVar != null) {
            if (tgVar.e() != null) {
                adEventReportA.l(tgVar.e());
                adEventReportA.m(tgVar.d());
            }
            if (!de.a(tgVar.f())) {
                adEventReportA.o(tgVar.f());
            }
        }
        adEventReportA.j(str);
        a(context, "reportShowEvent", adEventReportA);
    }

    public static void a(Context context, ContentRecord contentRecord, int[] iArr, ul ulVar) {
        AdEventReport adEventReportA = a(contentRecord);
        adEventReportA.b(ulVar.b());
        adEventReportA.c(ulVar.c());
        adEventReportA.c(ulVar.d());
        adEventReportA.b(ulVar.e());
        adEventReportA.j((com.huawei.openalliance.ad.ppskit.constant.aw.f14280fb.equals(ulVar.g()) || com.huawei.openalliance.ad.ppskit.constant.aw.f14281fc.equals(ulVar.g())) ? "" : ulVar.g());
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(iArr) && iArr.length > 1) {
            adEventReportA.i(Integer.valueOf(iArr[0]));
            adEventReportA.j(Integer.valueOf(iArr[1]));
            adEventReportA.k(Integer.valueOf(dh.J(context)));
        }
        if (ulVar.f() != null) {
            if (ulVar.f().e() != null) {
                adEventReportA.g(ulVar.f().e());
            }
            if (ulVar.f().f() != null) {
                adEventReportA.h(ulVar.f().f());
            }
            if (ulVar.f().g() != null) {
                adEventReportA.l(ulVar.f().g());
            }
            if (ulVar.f().d() != null) {
                adEventReportA.a(ulVar.f().d());
            }
            if (ulVar.f().a() != null) {
                adEventReportA.n(ulVar.f().a());
            }
            if (ulVar.f().b() != null) {
                adEventReportA.o(ulVar.f().b());
            }
            if (ulVar.f().c() != null) {
                adEventReportA.p(ulVar.f().c());
            }
        }
        a(context, "rptClickEvent", adEventReportA);
    }

    private static void a(Context context, String str, AdEventReport adEventReport) {
        le.b(context).a(str, bq.b(adEventReport), null, null);
    }

    public static void b(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "onAdClickPlay, ad data is null");
        } else {
            a(context, "reportClickPlayEvent", a(contentRecord));
        }
    }

    public static void b(Context context, ContentRecord contentRecord, long j, long j10, int i10, int i11) {
        a(context, contentRecord, "playPause", j, j10, i10, i11);
    }

    public static void c(Context context, ContentRecord contentRecord) {
        a(context, contentRecord, bj.f14424s, -111111L, -111111L, -111111, -111111);
    }

    public static void c(Context context, ContentRecord contentRecord, long j, long j10, int i10, int i11) {
        a(context, contentRecord, "playEnd", j, j10, i10, i11);
    }

    public static void d(Context context, ContentRecord contentRecord) {
        a(context, contentRecord, "playStart", -111111L, -111111L, -111111, -111111);
    }

    public static void e(Context context, ContentRecord contentRecord) {
        a(context, contentRecord, bj.f14426v, -111111L, -111111L, -111111, -111111);
    }

    public static void f(Context context, ContentRecord contentRecord) {
        a(context, contentRecord, bj.f14428x, -111111L, -111111L, -111111, -111111);
    }

    public static void g(Context context, ContentRecord contentRecord) {
        a(context, contentRecord, "playResume", -111111L, -111111L, -111111, -111111);
    }

    public static void h(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "onWebOpen, ad data is null");
        } else {
            a(context, "reportWebOpen", a(contentRecord));
        }
    }

    public static void i(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            lw.c(com.huawei.openalliance.ad.ppskit.constant.fv.j, "onWebLoadFinish, ad data is null");
        } else {
            a(context, "reportWebLoadFinish", a(contentRecord));
        }
    }
}
