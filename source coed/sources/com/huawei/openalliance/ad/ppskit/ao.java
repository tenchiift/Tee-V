package com.huawei.openalliance.ad.ppskit;

import a9.b;
import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.DownloadTask;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dm;
import java.net.URL;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ao extends aq implements ay {
    public ao(Context context) {
        super(context);
    }

    private void a(am amVar, DelayInfo delayInfo) {
        if (amVar == null || delayInfo == null) {
            return;
        }
        amVar.z(delayInfo.m());
        amVar.A(delayInfo.l());
        amVar.a(delayInfo.a());
        amVar.b(delayInfo.k());
        amVar.c(delayInfo.d());
        amVar.d(delayInfo.b());
        amVar.e(delayInfo.c());
        amVar.f(delayInfo.f());
        amVar.g(delayInfo.e());
        amVar.h(delayInfo.n());
        amVar.i(delayInfo.o());
        amVar.j(delayInfo.p());
        amVar.k(delayInfo.z());
        amVar.m(delayInfo.A());
        List<String> listH = delayInfo.h();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listH)) {
            amVar.q(listH.toString());
            amVar.B(String.valueOf(listH.size()));
        }
        List<String> listI = delayInfo.i();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listI)) {
            amVar.r(listI.toString());
            amVar.M(String.valueOf(listI.size()));
        }
        amVar.N(String.valueOf(delayInfo.j()));
        amVar.O(String.valueOf(delayInfo.q()));
        amVar.Q(String.valueOf(delayInfo.t()));
        amVar.R(String.valueOf(delayInfo.u()));
        Integer numX = delayInfo.x();
        if (numX != null) {
            amVar.S(String.valueOf(numX));
        }
        amVar.ao(bq.b(delayInfo.v()));
        amVar.a(delayInfo.w());
        amVar.ap(delayInfo.y());
        if (delayInfo.B() != null) {
            amVar.d(delayInfo.B().intValue());
        }
    }

    private am f(String str, ContentRecord contentRecord, String str2) {
        am amVarC = c(str);
        if (amVarC == null) {
            return null;
        }
        amVarC.a(contentRecord.a());
        amVarC.q(contentRecord.g());
        amVarC.r(contentRecord.h());
        amVarC.L(contentRecord.i());
        amVarC.t(str2);
        return amVarC;
    }

    public String a(JSONObject jSONObject, Integer num) {
        if (jSONObject != null && jSONObject.length() > 0) {
            jSONObject.remove("contentId");
            jSONObject.remove("slotId");
            jSONObject.remove(LocalChannelInfo.KEY_REPORT_COUNT);
            jSONObject.remove("adType");
            jSONObject.remove(LocalChannelInfo.KEY_DELETE_UNINSTALL);
            jSONObject.remove(LocalChannelInfo.KEY_CHANNEL_INFO);
            jSONObject.remove(LocalChannelInfo.KEY_CLICK_TIMESTAMP);
            jSONObject.remove(LocalChannelInfo.KEY_INSTALL_TIMESTAMP);
            if (num != null) {
                try {
                    jSONObject.put(com.huawei.openalliance.ad.ppskit.constant.aw.bP, num);
                } catch (Throwable th2) {
                    b.f("set access type error,", "AnalysisReport", th2);
                }
            }
            if (jSONObject.length() > 0) {
                return jSONObject.toString();
            }
        }
        return "";
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(int i10, long j, long j10) {
        try {
            am amVarB = b(true, com.huawei.openalliance.ad.ppskit.constant.aw.gw);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.f13883bc);
            amVarB.a(16);
            amVarB.c(i10);
            amVarB.b(j);
            amVarB.c(j10);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 16)).a(com.huawei.openalliance.ad.ppskit.constant.aw.gw, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onNoAdOfInterval:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(int i10, String str, ContentRecord contentRecord, boolean z10, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onImageLoadFailedEvent, contentRecord is null.");
                return;
            }
            am amVarD = d(contentRecord.ac(), contentRecord);
            aq.a(this.f13949b, amVarD);
            aq.b(this.f13949b, amVarD);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.aO);
            amVarD.s(contentRecord.v());
            amVarD.c(i10);
            amVarD.z(str);
            amVarD.A(z10 ? "exsplash" : com.huawei.openalliance.ad.ppskit.constant.aw.hr);
            amVarD.B(str2);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarD, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onImageLoadFailedEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(long j, int i10, String str, int i11, String str2, int i12) {
        try {
            am amVarB = b(true, com.huawei.openalliance.ad.ppskit.constant.aw.gw);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.aV);
            amVarB.a(16);
            amVarB.q(str);
            amVarB.b(j);
            amVarB.z(String.valueOf(i10));
            amVarB.A(String.valueOf(i11));
            amVarB.B(str2);
            amVarB.c(i12);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 16)).a(com.huawei.openalliance.ad.ppskit.constant.aw.gw, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onStartTvAdFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(long j, long j10, int i10) {
        try {
            am amVarB = b(true, com.huawei.openalliance.ad.ppskit.constant.aw.gw);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.aU);
            amVarB.a(16);
            amVarB.b(j);
            amVarB.c(j10);
            amVarB.c(i10);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 16)).a(com.huawei.openalliance.ad.ppskit.constant.aw.gw, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onReceiveTvAdStartEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandingPageBlocked, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.G);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandingPageBlocked: ", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord, int i10) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.bO);
            amVarF.z(String.valueOf(i10));
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, false);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "OnlinePlayInCacheMode ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord, int i10, int i11, String str, boolean z10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onContentOrentationError, contentRecord is null");
                return;
            }
            int iA = contentRecord.a();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.aS);
            amVarF.u(str);
            amVarF.z(String.valueOf(i10));
            amVarF.A(String.valueOf(contentRecord.ay()));
            amVarF.B(String.valueOf(i11));
            amVarF.M(z10 ? "exsplash" : com.huawei.openalliance.ad.ppskit.constant.aw.hr);
            if ((contentRecord.O() != null && contentRecord.O().n() == null) || (contentRecord.N() != null && (contentRecord.N().e() == 0 || contentRecord.N().f() == 0))) {
                amVarF.c(1);
            }
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, iA));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarF, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onContentOrrentationError:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord, long j, int i10) {
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.bt);
            amVarF.b(j);
            VideoInfo videoInfoO = contentRecord.O();
            if (videoInfoO != null) {
                long jA = mp.a().a(videoInfoO.a());
                amVarF.b(videoInfoO.d());
                amVarF.c(jA);
            }
            amVarF.z(de.a(Integer.valueOf(i10)));
            lw.b("AnalysisReport", "adType is " + amVarF.v());
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onRewardAdPopUpReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord, long j, long j10, int i10) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            lw.b("AnalysisReport", "onVideoPlayEx, contentId: %s", contentRecord.h());
            if (lw.a()) {
                lw.a("AnalysisReport", "onVideoPlayEx, waitingTime: %s, playedTime: %s", Long.valueOf(j), Long.valueOf(j10));
            }
            amVarF.a(am.bH);
            amVarF.a(j);
            amVarF.b(j10);
            amVarF.z(String.valueOf(i10));
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, true);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onVideoPlayException ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            lw.c("AnalysisReport", "onAppInstalled, contentRecord is null ");
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.Q);
            amVarF.t(String.valueOf(Process.myPid()));
            if (!TextUtils.isEmpty(str)) {
                amVarF.z(str);
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a()), contentRecord).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAppInstalled:", "AnalysisReport", th2);
        }
    }

    public void a(DownloadTask downloadTask) {
        if (downloadTask == null) {
            return;
        }
        try {
            ContentRecord contentRecordD = downloadTask.D();
            am amVarF = f(contentRecordD);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.bG);
            aq.a(this.f13949b, amVarF);
            aq.b(this.f13949b, amVarF);
            amVarF.J(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
            if (TextUtils.isEmpty(downloadTask.z())) {
                lw.b("AnalysisReport", "AG download referrer is empty");
            } else {
                amVarF.t(downloadTask.z());
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecordD).a(amVarF.m(), amVarF, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgDownloadReferrer Exception:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(Integer num) {
        try {
            if (num == null) {
                lw.c("AnalysisReport", "onSysIntegrityReport, result is null ");
                return;
            }
            am amVarC = c("");
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.f13876ae);
            amVarC.A(String.valueOf(num));
            Context context = this.f13949b;
            new ti(context, ws.a(context, -1)).a(amVarC.m(), amVarC, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onSysIntegrityReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.aA);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExSplashEndWithDismiss:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, int i10) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.az);
            amVarB.z(String.valueOf(i10));
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onSetExSplashMaxTime:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, int i10, boolean z10, ContentRecord contentRecord) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(z10 ? am.aM : am.aN);
            amVarB.a(1);
            amVarB.c(i10);
            if (contentRecord != null) {
                amVarB.r(contentRecord.h());
                amVarB.L(contentRecord.i());
                amVarB.u(contentRecord.ak());
                amVarB.q(contentRecord.g());
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExSplashRemovedOnHomeOrBack:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, long j) {
        try {
            am amVarB = b(true, "");
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.bu);
            amVarB.z(String.valueOf(j));
            amVarB.B(str);
            Context context = this.f13949b;
            new ti(context, new wn(context)).a(amVarB.m(), amVarB, false, false);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onDbSizeReport ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, long j, int i10, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAgDownloadStartDuration, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.V);
            amVarD.b(j);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarD, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgDownloadStartDuration:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ax axVar, int i10, boolean z10, String str2, String str3) {
        am amVarC;
        try {
            if ((ConfigSpHandler.a(this.f13949b).aR() || 101 != i10) && (amVarC = c(str)) != null && axVar != null) {
                amVarC.a(am.aR);
                amVarC.a(axVar.d());
                amVarC.u(axVar.a());
                amVarC.q(axVar.b());
                amVarC.r(axVar.c());
                amVarC.c(i10);
                amVarC.z(str2);
                amVarC.A(str3);
                amVarC.B(z10 ? "exsplash" : com.huawei.openalliance.ad.ppskit.constant.aw.hr);
                Context context = this.f13949b;
                new ti(context, ws.a(context, axVar.d())).a(str, amVarC, false, false);
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onRecordSpareAdFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAgResolutionRequired, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.ax);
            amVarD.z(com.huawei.openalliance.ad.ppskit.utils.f.f(this.f13949b));
            amVarD.A(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f13949b));
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgResolutionRequired:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, int i10) {
        try {
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.bq);
            amVarD.c(i10);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarD, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdRequestSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, int i10, boolean z10) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onStartSpareSplashAd, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.aP);
            amVarC.u(contentRecord.ak());
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            amVarC.q(contentRecord.g());
            amVarC.z(String.valueOf(contentRecord.ay()));
            amVarC.c(i10);
            amVarC.A(z10 ? "exsplash" : com.huawei.openalliance.ad.ppskit.constant.aw.hr);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onStartSpareSplashAd:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, long j, long j10) {
        try {
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.aw);
            amVarD.a(j);
            amVarD.b(j10);
            if (contentRecord != null) {
                amVarD.z(contentRecord.aD());
            }
            if (lw.a()) {
                lw.a("AnalysisReport", "onVideoStartTimeCost duration: %s, bufferingDuration: %s, contentId: %s, fileSize:%s", Long.valueOf(amVarD.A()), Long.valueOf(amVarD.B()), amVarD.r(), amVarD.D());
            }
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, amVarD.v().intValue()));
            tiVar.a(contentRecord);
            tiVar.a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onVideoStartTimeCost:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAgNotAgreeProtocol, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.X);
            amVarD.t(str2);
            amVarD.z(com.huawei.openalliance.ad.ppskit.utils.f.f(this.f13949b));
            amVarD.A(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f13949b));
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(contentRecord.ac(), amVarD, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgNotAgreeProtocol:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, String str2, ax axVar) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onFullScreenNotifyAction, contentRecord is null.");
                return;
            }
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            if (lw.a()) {
                lw.a("AnalysisReport", "onFullScreenNotifyAction, extraStr1: %s", str2);
            }
            if (axVar != null) {
                if (lw.a()) {
                    lw.a("AnalysisReport", "onFullScreenNotifyAction, extraStr2: %s, extraStr3: %s", axVar.e(), axVar.f());
                }
                amVarC.A(axVar.e());
                amVarC.B(axVar.f());
            }
            amVarC.a(am.bj);
            amVarC.z(str2);
            amVarC.a(contentRecord.a());
            amVarC.q(contentRecord.g());
            amVarC.r(contentRecord.h());
            amVarC.L(contentRecord.i());
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onFullScreenNotifyAction:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, ContentRecord contentRecord, boolean z10) {
        try {
            if (ConfigSpHandler.a(this.f13949b).aR()) {
                if (contentRecord == null) {
                    lw.c("AnalysisReport", "onAdEventAddToCache, contentRecord is null.");
                    return;
                }
                am amVarB = b(true, contentRecord.ac());
                if (amVarB == null) {
                    return;
                }
                amVarB.a(am.aK);
                int iA = contentRecord.a();
                amVarB.a(iA);
                amVarB.r(contentRecord.h());
                amVarB.u(contentRecord.ak());
                amVarB.d(contentRecord.aq());
                amVarB.z(str);
                amVarB.M(contentRecord.f());
                amVarB.b(z10 ? 1 : 0);
                if (lw.a()) {
                    lw.a("AnalysisReport", "cacheEvent, eventType: %s, result: %s", str, Integer.valueOf(amVarB.I()));
                }
                Context context = this.f13949b;
                new ti(context, ws.a(context, iA)).a(contentRecord.ac(), amVarB, false, true);
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdEventAddToCache:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, Integer num, String str2, ContentRecord contentRecord, boolean z10) {
        try {
            if (ConfigSpHandler.a(this.f13949b).aR()) {
                if (contentRecord == null) {
                    lw.c("AnalysisReport", "onAdEventMonitor, contentRecord is null.");
                    return;
                }
                am amVarB = b(true, contentRecord.ac());
                if (amVarB == null) {
                    return;
                }
                amVarB.a(am.aJ);
                int iA = contentRecord.a();
                amVarB.a(iA);
                amVarB.r(contentRecord.h());
                amVarB.u(contentRecord.ak());
                amVarB.d(contentRecord.aq());
                amVarB.z(str);
                if (num != null) {
                    amVarB.A(num.toString());
                }
                amVarB.B(str2);
                amVarB.M(contentRecord.f());
                amVarB.b(z10 ? 1 : 0);
                if (lw.a()) {
                    lw.a("AnalysisReport", "filterEvent eventType: %s, result: %s", str, Integer.valueOf(amVarB.I()));
                }
                Context context = this.f13949b;
                new ti(context, ws.a(context, iA)).a(contentRecord.ac(), amVarB, false, true);
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdEventMonitor:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2) {
        try {
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.bo);
            amVarC.t(str2);
            Context context = this.f13949b;
            new ti(context, new wn(context)).a(amVarC.m(), amVarC, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onRewardAdPopUpReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, int i10) {
        try {
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(i10);
            amVarC.a(am.av);
            amVarC.q(str2);
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExLinkedShow:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, int i10, int i11, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onPlacementPlayError, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a("11");
            amVarD.s(str2);
            amVarD.t("errorcode:" + i10 + ", extra:" + i11);
            Context context = this.f13949b;
            ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
            tiVar.a(contentRecord);
            tiVar.a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onPlacementPlayError:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, int i10, int i11, String str3) {
        JSONObject jSONObject;
        try {
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.W);
            amVarC.b(com.huawei.openalliance.ad.ppskit.utils.ay.d());
            amVarC.z(String.valueOf(i10));
            amVarC.A(str2);
            amVarC.y(String.valueOf(i11));
            if (!TextUtils.isEmpty(str3)) {
                try {
                    jSONObject = new JSONObject(de.e(str3));
                } catch (JSONException unused) {
                    lw.c("AnalysisReport", "onAppActive transfer channel info to json error");
                    amVarC.t(de.e(str3));
                    jSONObject = null;
                }
                if (jSONObject != null) {
                    amVarC.q(jSONObject.optString("slotId"));
                    amVarC.r(jSONObject.optString("contentId"));
                    amVarC.a(jSONObject.optInt("adType", -1));
                    amVarC.t(jSONObject.optString(LocalChannelInfo.KEY_CHANNEL_INFO));
                }
            }
            Context context = this.f13949b;
            new ti(context, new wn(context)).a(amVarC.m(), amVarC, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAppActive:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, int i10, String str3, int i11, boolean z10, boolean z11) {
        try {
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.bp);
            amVarC.q(str3);
            amVarC.u(str2);
            amVarC.a(i10);
            amVarC.c(i11);
            if (z11) {
                amVarC.z("1");
            } else {
                amVarC.z("0");
            }
            if (z10) {
                amVarC.A("1");
            } else {
                amVarC.A("0");
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, i10)).a(str, amVarC, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAdRequestSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, int i10, String str3, String str4, String str5, boolean z10) {
        am amVarB;
        try {
            if (ConfigSpHandler.a(this.f13949b).aR() && (amVarB = b(true, str)) != null) {
                amVarB.a(am.aL);
                amVarB.a(i10);
                amVarB.r(str5);
                amVarB.z(str2);
                amVarB.u(str3);
                amVarB.M(str4);
                amVarB.b(z10 ? 1 : 0);
                if (lw.a()) {
                    lw.a("AnalysisReport", "rptEvent, eventType: %s, result: %s", str2, Integer.valueOf(amVarB.I()));
                }
                Context context = this.f13949b;
                new ti(context, ws.a(context, i10)).a(str, amVarB, false, true);
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onUploadAdEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, long j, String str3, String str4, int i10) {
        try {
            lw.b("AnalysisReport", "onAidlCalledResult:" + str2);
            if (TextUtils.isEmpty(str2)) {
                lw.c("AnalysisReport", "onAidlCalledResult, exceptionType is null");
                return;
            }
            am amVarB = b(false, "");
            if (amVarB == null) {
                return;
            }
            if (am.N.equals(str2)) {
                amVarB.al(com.huawei.openalliance.ad.ppskit.utils.ah.y(this.f13949b));
            }
            amVarB.a(str2);
            amVarB.a(j);
            amVarB.y(str3);
            amVarB.t(str4);
            amVarB.H(com.huawei.openalliance.ad.ppskit.utils.f.e(this.f13949b));
            amVarB.a(i10);
            Context context = this.f13949b;
            ti tiVar = new ti(context, new wn(context));
            if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f13949b) && am.N.equals(str2)) {
                return;
            }
            tiVar.a(str, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAidlCalledResult:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, ApiStatisticsReq apiStatisticsReq) {
        try {
            am amVarC = c(str);
            if (amVarC == null) {
                return;
            }
            amVarC.a(am.f13874ac);
            amVarC.b(dm.a(apiStatisticsReq.e()));
            amVarC.t(de.d(apiStatisticsReq.g()));
            amVarC.I(str2);
            amVarC.C(apiStatisticsReq.a());
            amVarC.D(apiStatisticsReq.b());
            amVarC.b(apiStatisticsReq.c());
            amVarC.c(apiStatisticsReq.d());
            amVarC.u(apiStatisticsReq.k());
            amVarC.z(apiStatisticsReq.m());
            amVarC.r(apiStatisticsReq.n());
            int iL = apiStatisticsReq.l();
            amVarC.a(iL);
            amVarC.a(apiStatisticsReq.f());
            a(amVarC, apiStatisticsReq.o());
            aq.a(this.f13949b, amVarC);
            aq.b(this.f13949b, amVarC);
            amVarC.J(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
            amVarC.E(com.huawei.openalliance.ad.ppskit.handlers.ao.a(this.f13949b).a());
            boolean zEquals = com.huawei.openalliance.ad.ppskit.constant.n.f15167a.equals(apiStatisticsReq.b());
            if (lw.a()) {
                lw.a("AnalysisReport", "onApiStatisticsReport apiName: %s requestId: %s  adType: %s resultCode: %s e2e: %s", amVarC.H(), amVarC.u(), amVarC.v(), Integer.valueOf(amVarC.J()), amVarC.bl());
                lw.a("AnalysisReport", "rec engine cost time: %s", Long.valueOf(amVarC.ak()));
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, iL)).a(str, amVarC, zEquals, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onApiStatisticsReport:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, LocalChannelInfo localChannelInfo) {
        if (localChannelInfo == null) {
            lw.c("AnalysisReport", "onInstallDialogAction, channelInfo is null");
            return;
        }
        am amVarC = c(str);
        if (amVarC == null) {
            return;
        }
        amVarC.a(str2);
        JSONObject jSONObjectC = localChannelInfo.c();
        if (jSONObjectC != null) {
            amVarC.q(jSONObjectC.optString("slotId"));
            amVarC.r(jSONObjectC.optString("contentId"));
            amVarC.a(jSONObjectC.optInt("adType", -1));
            amVarC.t(de.d(a(jSONObjectC, (Integer) null)));
        }
        Context context = this.f13949b;
        new ti(context, new wn(context)).a(amVarC.m(), amVarC, true, true, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, ContentRecord contentRecord, String str3, int i10, String str4, String str5, String str6) {
        try {
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.ay);
            amVarD.D(str3);
            amVarD.t(str4);
            amVarD.c(i10);
            amVarD.z(com.huawei.openalliance.ad.ppskit.utils.f.f(this.f13949b));
            amVarD.A(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f13949b));
            amVarD.B(str2);
            amVarD.M(str6);
            amVarD.N(str5);
            if (lw.a()) {
                lw.a("AnalysisReport", "onAgApiCalled additionInfo: %s apiName: %s, statusCode: %s", str4, str3, Integer.valueOf(i10));
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarD.v().intValue()), contentRecord).a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgApiCalled:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, ContentRecord contentRecord, String str3, String str4, String str5) {
        try {
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.aY);
            amVarD.D(str3);
            amVarD.z(com.huawei.openalliance.ad.ppskit.utils.f.f(this.f13949b));
            amVarD.A(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f13949b));
            amVarD.B(str2);
            amVarD.M(str5);
            amVarD.N(str4);
            if (lw.a()) {
                lw.a("AnalysisReport", "onAgDownload apiName: %s", str3);
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarD.v().intValue()), contentRecord).a(str, amVarD, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgDownload:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3) {
        am amVarC;
        try {
            if (ConfigSpHandler.a(this.f13949b).aR() && (amVarC = c(str)) != null) {
                Long lH = de.h(str3);
                if (lH == null) {
                    lw.c("AnalysisReport", "exception had occur, when durations string to long. ");
                    return;
                }
                lw.a("AnalysisReport", "exception id=%s durations=%s", am.P, str3);
                amVarC.a(am.P);
                amVarC.a(lH.longValue());
                amVarC.I(str2);
                Context context = this.f13949b;
                new ti(context, ws.a(context, -1)).a(str, amVarC, false, false);
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAidlConnectDuration Exception:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3, long j, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onUploadThirdPartyEventSuccess, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            int iA = contentRecord.a();
            amVarF.a(am.f13903r);
            amVarF.x(new URL(str2).getHost());
            amVarF.a(j);
            amVarF.u(str3);
            amVarF.z(str);
            Context context = this.f13949b;
            new ti(context, ws.a(context, iA)).b(contentRecord.ac(), amVarF, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onUploadThirdPartyEventSuccess:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3, long j, ContentRecord contentRecord, String str4) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            amVarB.a(str4);
            amVarB.a(1);
            amVarB.b(j);
            if (contentRecord != null) {
                amVarB.r(contentRecord.h());
                amVarB.L(contentRecord.i());
                amVarB.u(contentRecord.ak());
                amVarB.q(contentRecord.g());
            } else {
                amVarB.r(str2);
                amVarB.q(str3);
            }
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExLinkedEvent:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.u);
            amVarF.t(str3);
            amVarF.y(str2);
            amVarF.s(str);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandPageOpenFail:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3, String str4, long j, ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onUploadThirdPartyEventFail, contentRecord is null");
                return;
            }
            this.f13950c = contentRecord.aj();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a("9");
            amVarF.y(str3);
            amVarF.x(new URL(str2).getHost());
            amVarF.a(j);
            amVarF.u(str4);
            amVarF.z(str);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).b(contentRecord.ac(), amVarF, true, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onUploadThirdPartyEventFail:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(String str, String str2, String str3, String str4, DelayInfo delayInfo, int i10, int i11) {
        ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
        apiStatisticsReq.b(str3);
        apiStatisticsReq.g(str4);
        apiStatisticsReq.a(delayInfo);
        apiStatisticsReq.b(i11);
        apiStatisticsReq.c(i10);
        a(str, str2, apiStatisticsReq);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(Throwable th2) {
        try {
            am amVarC = c("");
            if (amVarC == null) {
                return;
            }
            amVarC.a("1");
            StringBuilder sb2 = new StringBuilder();
            sb2.append(th2.getClass().getSimpleName());
            sb2.append(",");
            sb2.append(th2.getMessage());
            sb2.append(",");
            for (StackTraceElement stackTraceElement : th2.getStackTrace()) {
                sb2.append(stackTraceElement.toString());
                sb2.append(",");
            }
            amVarC.t(sb2.toString());
            amVarC.a(-1);
            Context context = this.f13949b;
            new ti(context, ws.a(context, -1)).a(this.f13949b.getPackageName(), amVarC, false, true);
        } catch (Throwable th3) {
            androidx.appcompat.widget.q.e("onAnalysis:", "AnalysisReport", th3);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void a(boolean z10, String str) {
        try {
            am amVarB = b(true, com.huawei.openalliance.ad.ppskit.constant.aw.gw);
            if (amVarB == null) {
                return;
            }
            amVarB.a(am.aW);
            amVarB.a(16);
            amVarB.z(z10 ? "true" : "false");
            amVarB.A(str);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 16)).a(com.huawei.openalliance.ad.ppskit.constant.aw.gw, amVarB, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onNotInSleepAllowList:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void b(ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onLandingUrlOverride, data is null");
                return;
            }
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.Y);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(contentRecord.ac(), amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onLandingUrlOverrideError:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void b(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.bP);
            amVarF.z(str);
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, false);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onRecallReport ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void b(String str, int i10) {
        am amVarC;
        try {
            if (ConfigSpHandler.a(this.f13949b).aR() && (amVarC = c(str)) != null) {
                amVarC.a(am.bi);
                amVarC.c(i10);
                Context context = this.f13949b;
                new ti(context, new wn(context)).a(str, amVarC, false, true);
            }
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onUserDetect：%s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void b(String str, ContentRecord contentRecord) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            if (contentRecord != null) {
                amVarB.r(contentRecord.h());
            }
            amVarB.a(am.aB);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExSplashNotEnd:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void b(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onAgOpenedPage, contentRecord is null");
                return;
            }
            am amVarD = d(str, contentRecord);
            if (amVarD == null) {
                return;
            }
            amVarD.a(am.f13877af);
            amVarD.t(str2);
            amVarD.z(com.huawei.openalliance.ad.ppskit.utils.f.f(this.f13949b));
            amVarD.A(com.huawei.openalliance.ad.ppskit.utils.f.g(this.f13949b));
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a()), contentRecord).a(contentRecord.ac(), amVarD, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onAgOpenedPage:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void c(ContentRecord contentRecord) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onVideoNotDownloadInNonWifi, contentRecord is null");
                return;
            }
            String strAc = contentRecord.ac();
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.f13885be);
            amVarF.I(contentRecord.aj());
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(strAc, amVarF, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onVideoNotDownloadInNonWifi:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void c(String str, ContentRecord contentRecord) {
        try {
            am amVarB = b(true, str);
            if (amVarB == null) {
                return;
            }
            if (contentRecord != null) {
                amVarB.r(contentRecord.h());
            }
            amVarB.a(am.aC);
            Context context = this.f13949b;
            new ti(context, ws.a(context, 1)).a(str, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onExSplashEndWithMaxTime:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void c(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onArContentFormatFailed, contentRecord is null.");
                return;
            }
            am amVarF = f(str, contentRecord, str2);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.aH);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarF, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onArContentFormatFailed:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void d(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            lw.b("AnalysisReport", "onWechatAppOpen, contentId: %s", contentRecord.h());
            if (lw.a()) {
                lw.a("AnalysisReport", "onWechatAppOpen, appId: %s, path: %s", contentRecord.bd(), contentRecord.bc());
            }
            amVarF.a(am.bK);
            amVarF.z(contentRecord.bd());
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, false, true);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onWechatAppOpen ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void d(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onArLandingPageAction, contentRecord is null.");
                return;
            }
            am amVarF = f(str, contentRecord, str2);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.aI);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarF, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onArLandingPageAction:", "AnalysisReport", th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void e(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        try {
            am amVarF = f(contentRecord);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.bN);
            Context context = this.f13949b;
            new ti(context, ws.a(context, amVarF.v().intValue()), contentRecord).a(amVarF.m(), amVarF, true, false);
        } catch (Throwable th2) {
            lw.c("AnalysisReport", "onNotifyReward ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ay
    public void e(String str, ContentRecord contentRecord, String str2) {
        try {
            if (contentRecord == null) {
                lw.c("AnalysisReport", "onArLandingPageResult, contentRecord is null.");
                return;
            }
            am amVarF = f(str, contentRecord, str2);
            if (amVarF == null) {
                return;
            }
            amVarF.a(am.aQ);
            Context context = this.f13949b;
            new ti(context, ws.a(context, contentRecord.a())).a(str, amVarF, false, false);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onArLandingPageResult:", "AnalysisReport", th2);
        }
    }
}
