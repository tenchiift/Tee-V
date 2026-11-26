package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultReq;
import com.huawei.openalliance.ad.ppskit.beans.metadata.TouchPoint;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Date;

/* JADX INFO: loaded from: classes3.dex */
public class aw extends aq implements bd {
    public aw(Context context) {
        super(context);
    }

    private void a(String str, String str2, ContentRecord contentRecord, String str3) {
        try {
            lw.b("AnalysisReport", "report dialog action:" + str2);
            if (contentRecord == null) {
                lw.c("AnalysisReport", "reportDialogActionEvent, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(str2);
            if (!TextUtils.isEmpty(str3)) {
                amVarD.t(str3);
            }
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("reportDialogActionEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(int i10, int i11, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onDownloadClick, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.f13898m);
            amVarF.t(bq.b(new TouchPoint(i10, i11, contentRecord.i())));
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onDownloadClick:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(ContentRecord contentRecord) {
        a(contentRecord.ac(), am.f13902q, contentRecord, (String) null);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(ContentRecord contentRecord, String str) {
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            int iHashCode = str.hashCode();
            if (iHashCode != 48718) {
                switch (iHashCode) {
                    case 48694:
                        if (str.equals(am.bk)) {
                            amVarF.a(am.bk);
                        }
                        break;
                    case 48695:
                        if (str.equals(am.bl)) {
                            amVarF.a(am.bl);
                        }
                        break;
                    case 48696:
                        if (str.equals(am.bm)) {
                            amVarF.a(am.bm);
                        }
                        break;
                }
            } else if (str.equals(am.bn)) {
                amVarF.a(am.bn);
            }
            lw.b("AnalysisReport", "adType is " + amVarF.v());
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onRewardAdPopUpReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(ContentRecord contentRecord, boolean z10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandPageOpen, contentRecord is null");
                return;
            }
            am amVarC = c(contentRecord.ac());
            amVarC.a(am.aT);
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.a(contentRecord.a());
            amVarC.L(contentRecord.i());
            amVarC.a(Integer.valueOf(contentRecord.z()));
            amVarC.u(contentRecord.ak());
            amVarC.O(z10 ? "1" : "0");
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandPageOpen:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(ha.z zVar) {
        try {
            if (zVar == null) {
                lw.c("AnalysisReport", "onPrivacyStatementOpen, privacyInfo is null");
                return;
            }
            am amVarC = c(this.f13949b.getPackageName());
            if (amVarC == null) {
                return;
            }
            if (lw.a()) {
                lw.a("AnalysisReport", "onPrivacyStatementOpen, type: %s", zVar.f23934a);
            }
            amVarC.a(am.f13884bd);
            amVarC.at(zVar.f23934a);
            amVarC.au(zVar.f23935b);
            amVarC.q(zVar.f23936c);
            amVarC.r(zVar.f23937d);
            amVarC.av(zVar.f23938e);
            amVarC.aw(zVar.f23939f);
            Context context = this.f13949b;
            new ti(context, new wn(context)).a(amVarC.m(), amVarC, true, true, true);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onPrivacyStatementOpen：%s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str) {
        try {
            am amVarC = c("");
            if (amVarC == null) {
                return;
            }
            amVarC.a("69");
            amVarC.t(str);
            new ti(this.f13949b, null).a(amVarC.m(), amVarC, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onActiveAppFromBackBtn:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAppointFailed, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.aD);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.z(contentRecord.aa());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAppointSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, ContentRecord contentRecord, int i10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAppointFailed, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.aE);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.c(i10);
            amVarC.z(contentRecord.aa());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAppointSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, ContentRecord contentRecord, String str2) {
        a(str, am.f13873ab, contentRecord, str2);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0098 A[Catch: all -> 0x008b, TryCatch #0 {all -> 0x008b, blocks: (B:2:0x0000, B:3:0x000d, B:5:0x0013, B:8:0x0021, B:10:0x0073, B:12:0x0083, B:13:0x0087, B:17:0x0092, B:19:0x0098, B:20:0x009f, B:16:0x008d, B:21:0x00ba), top: B:25:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x009f A[SYNTHETIC] */
    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, String str2, ConfirmResultReq confirmResultReq, vn vnVar) {
        String strI;
        try {
            ArrayList arrayList = new ArrayList();
            for (ApiStatisticsReq apiStatisticsReq : confirmResultReq.a()) {
                am amVarA = a(str, false);
                if (amVarA == null) {
                    return;
                }
                amVarA.a(am.f13875ad);
                amVarA.b(com.huawei.openalliance.ad.ppskit.utils.ay.a("yyyy-MM-dd HH:mm:ss.SSSZ").format(new Date(apiStatisticsReq.e())));
                amVarA.t(de.d(apiStatisticsReq.g()));
                amVarA.I(str2);
                amVarA.C(apiStatisticsReq.a());
                amVarA.D(apiStatisticsReq.b());
                amVarA.b(apiStatisticsReq.c());
                amVarA.c(apiStatisticsReq.d());
                amVarA.F(apiStatisticsReq.j());
                if (apiStatisticsReq.i() == null) {
                    com.huawei.openalliance.ad.ppskit.utils.be beVarA = xs.a();
                    Context context = this.f13949b;
                    Pair<String, Boolean> pairA = beVarA.a(context, context.getPackageName());
                    if (pairA != null) {
                        strI = (String) pairA.first;
                    }
                    if (apiStatisticsReq.h() != null) {
                        amVarA.K(apiStatisticsReq.h());
                    }
                    amVarA.J(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
                    amVarA.E(com.huawei.openalliance.ad.ppskit.handlers.ao.a(this.f13949b).a());
                    arrayList.add(amVarA);
                } else {
                    strI = apiStatisticsReq.i();
                }
                amVarA.G(strI);
                if (apiStatisticsReq.h() != null) {
                    amVarA.K(apiStatisticsReq.h());
                }
                amVarA.J(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
                amVarA.E(com.huawei.openalliance.ad.ppskit.handlers.ao.a(this.f13949b).a());
                arrayList.add(amVarA);
            }
            Context context2 = this.f13949b;
            new ti(context2, ws.a(context2, -1)).a(str, arrayList, vnVar);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onApiStatisticsReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, String str2, ContentRecord contentRecord) {
        a(str2, str, contentRecord, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void a(String str, String str2, String str3, String str4, String str5) {
        try {
            am amVarA = a(str, true);
            if (amVarA == null) {
                return;
            }
            amVarA.a(1);
            amVarA.a(str2);
            amVarA.z(str3);
            amVarA.A(str4);
            amVarA.B(str5);
            Context context = this.f13949b;
            new ti(context, new wn(context)).a(str, amVarA, false, true);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onDbSizeReport ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void b(ContentRecord contentRecord) {
        a(contentRecord.ac(), am.f13901p, contentRecord, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void b(ContentRecord contentRecord, String str) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandingOpenAppDialogCancel, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(str);
            amVarF.z("1");
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandPagePopUpReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void b(String str, ContentRecord contentRecord, int i10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onCancelAppointmentSuccess, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.aF);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.c(i10);
            amVarC.z(contentRecord.aa());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onCancelAppointmentSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void b(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAppNotificationOperateAction, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a("70");
            if (!TextUtils.isEmpty(str2)) {
                amVarD.t(str2);
            }
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAppNotificationOperateAction:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void c(ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandingOpenAppDialogAccept, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.Z);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandingOpenAppDialogAcceptError:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void c(ContentRecord contentRecord, String str) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "reportInstallPopUpEvent, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(str);
            amVarF.L(contentRecord.i());
            amVarF.r(contentRecord.h());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("reportInstallPopUpEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void c(String str, ContentRecord contentRecord, int i10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onCancelAppointmentFailed, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.aG);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.c(i10);
            amVarC.z(contentRecord.aa());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onCancelAppointmentFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void c(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onFeedbackAction, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            if (lw.a()) {
                lw.a("AnalysisReport", "onFeedbackAction, extraStr1: %s", str2);
            }
            amVarC.a(am.bF);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.z(str2);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onFeedbackAction:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bd
    public void d(ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandingOpenAppDialogCancel, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.f13872aa);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandingOpenAppDialogCancelError:", "AnalysisReport", th2);
        }
    }
}
