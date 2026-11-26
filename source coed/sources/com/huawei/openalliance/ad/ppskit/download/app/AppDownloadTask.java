package com.huawei.openalliance.ad.ppskit.download.app;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InstallConfig;
import com.huawei.openalliance.ad.ppskit.db.bean.AppDownloadRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.DownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.ve;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadTask extends DownloadTask {
    private String agInstallType;
    private Integer agdDownloadSource;
    private int apiVer;
    private AppInfo appInfo;
    private String apptaskInfo;
    private String callerPackageName;
    private String contentId;
    private String curInstallWay;
    private String customData;
    private Integer downloadSource;
    private Integer downloadSourceMutable;
    private ve eventProcessor;
    private int installSource;
    private String paramFromServer;
    private RemoteAppDownloadTask remoteTask;
    private String requestId;
    private String sdkVersion;
    private String showId;
    private String slotId;
    private long startTime;
    private String templateId;
    private String userId;
    private String venusExt;
    private boolean isInHmsTaskStack = false;
    private int installResult = -1;

    public static class AgDownloadParams {
        private String channelInfo;
        private String contentId;
        private String slotId;

        public String a() {
            return this.channelInfo;
        }

        public void a(String str) {
            this.channelInfo = str;
        }

        public String b() {
            return this.slotId;
        }

        public void b(String str) {
            this.slotId = str;
        }

        public String c() {
            return this.contentId;
        }

        public void c(String str) {
            this.contentId = str;
        }
    }

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private AppInfo f15269a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f15270b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f15271c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f15272d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private ve f15273e;

        public a a(AppInfo appInfo) {
            this.f15269a = appInfo;
            return this;
        }

        public a a(ve veVar) {
            this.f15273e = veVar;
            return this;
        }

        public a a(String str) {
            this.f15270b = str;
            return this;
        }

        public a a(boolean z10) {
            this.f15272d = z10;
            return this;
        }

        public AppInfo a() {
            return this.f15269a;
        }

        public a b(String str) {
            this.f15271c = str;
            return this;
        }

        public String b() {
            return this.f15270b;
        }

        public String c() {
            return this.f15271c;
        }

        public boolean d() {
            return this.f15272d;
        }

        public ve e() {
            return this.f15273e;
        }

        public AppDownloadTask f() {
            if (this.f15269a == null) {
                return null;
            }
            AppDownloadTask appDownloadTask = new AppDownloadTask();
            appDownloadTask.a(this.f15272d);
            appDownloadTask.d(this.f15270b);
            appDownloadTask.a(this.f15273e);
            appDownloadTask.a(this.f15269a);
            appDownloadTask.e(this.f15271c);
            appDownloadTask.a(this.f15269a.getDownloadUrl());
            appDownloadTask.b(this.f15269a.getSafeDownloadUrl());
            appDownloadTask.c(this.f15269a.getSha256());
            appDownloadTask.e(this.f15269a.isCheckSha256());
            appDownloadTask.a(this.f15269a.getFileSize());
            appDownloadTask.e(0);
            return appDownloadTask;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String A() {
        return this.contentId;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public ContentRecord D() {
        ve veVar = this.eventProcessor;
        if (veVar != null) {
            return veVar.a();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public DownloadTask.a K() {
        String strT = T();
        if ("5".equals(strT)) {
            return DownloadTask.a.DOWN_LOAD_MODE_FROM_AG;
        }
        if ("6".equals(strT)) {
            return DownloadTask.a.DOWN_LOAD_MINI_FROM_AG;
        }
        return "8".equals(strT) ? DownloadTask.a.DOWN_LOAD_MODE_FROM_AG_SPECIFIED : DownloadTask.a.DOWN_LOAD_MODE_FROM_SELF;
    }

    public AppInfo Q() {
        return this.appInfo;
    }

    public ve R() {
        return this.eventProcessor;
    }

    public int S() {
        return this.installSource;
    }

    public String T() {
        String strU = U();
        if (!TextUtils.isEmpty(strU)) {
            return strU;
        }
        AppInfo appInfo = this.appInfo;
        return appInfo != null ? appInfo.c() : "4";
    }

    public String U() {
        return this.curInstallWay;
    }

    public Integer V() {
        return this.downloadSource;
    }

    public Integer W() {
        return this.downloadSourceMutable;
    }

    public Integer X() {
        Integer num = this.agdDownloadSource;
        if (num != null) {
            return num;
        }
        return 1;
    }

    public String Y() {
        return this.venusExt;
    }

    public int Z() {
        return this.installResult;
    }

    public void a(AppInfo appInfo) {
        this.appInfo = appInfo;
    }

    public void a(ve veVar) {
        this.eventProcessor = veVar;
    }

    public void a(Integer num) {
        if (this.downloadSource == null) {
            this.downloadSource = num;
        }
    }

    public String aa() {
        return this.slotId;
    }

    public String ab() {
        return this.apptaskInfo;
    }

    public String ac() {
        return this.paramFromServer;
    }

    public String ad() {
        return this.sdkVersion;
    }

    public String ae() {
        return this.showId;
    }

    public boolean af() {
        Integer num = this.downloadSourceMutable;
        int iIntValue = num == null ? 5 : num.intValue();
        AppInfo appInfo = this.appInfo;
        return appInfo != null && appInfo.a(Integer.valueOf(iIntValue));
    }

    public boolean ag() {
        return this.isInHmsTaskStack;
    }

    public String ah() {
        return this.customData;
    }

    public String ai() {
        return this.userId;
    }

    public String aj() {
        return this.requestId;
    }

    public long ak() {
        return this.startTime;
    }

    public String al() {
        return this.templateId;
    }

    public int am() {
        return this.apiVer;
    }

    public String an() {
        String strT = T();
        if (this.appInfo == null || !"8".equals(strT) || this.appInfo.e() == null) {
            return null;
        }
        InstallConfig installConfigE = this.appInfo.e();
        Integer num = this.agdDownloadSource;
        this.agInstallType = (num == null || num.intValue() != 2) ? installConfigE.a() : installConfigE.a(this.downloadSourceMutable);
        return this.agInstallType;
    }

    public RemoteAppDownloadTask ao() {
        if (this.remoteTask == null) {
            this.remoteTask = new RemoteAppDownloadTask();
        }
        this.remoteTask.b(this.contentId);
        this.remoteTask.b(h());
        this.remoteTask.a(g());
        this.remoteTask.b(m());
        this.remoteTask.a(j());
        this.remoteTask.d(b());
        this.remoteTask.c(q());
        this.remoteTask.e(this.templateId);
        this.remoteTask.d(this.apiVer);
        this.remoteTask.a(this.slotId);
        return this.remoteTask;
    }

    public AppDownloadRecord ap() {
        AppDownloadRecord appDownloadRecord = new AppDownloadRecord();
        appDownloadRecord.b(A());
        appDownloadRecord.b(j());
        appDownloadRecord.a(V().intValue());
        appDownloadRecord.d(X().intValue());
        appDownloadRecord.f(Y());
        appDownloadRecord.a(o());
        appDownloadRecord.c(0);
        appDownloadRecord.d(v());
        ve veVar = this.eventProcessor;
        if (veVar != null && veVar.a() != null) {
            appDownloadRecord.c(this.eventProcessor.a().f());
        }
        return appDownloadRecord;
    }

    public boolean aq() {
        AppInfo appInfo = this.appInfo;
        return (appInfo == null || TextUtils.isEmpty(appInfo.A())) ? false : true;
    }

    public void b(Integer num) {
        this.downloadSourceMutable = num;
    }

    public void c(Integer num) {
        this.agdDownloadSource = num;
    }

    public void d(long j) {
        this.startTime = j;
    }

    public void g(boolean z10) {
        this.isInHmsTaskStack = z10;
    }

    public void i(int i10) {
        this.installSource = i10;
    }

    public void j(int i10) {
        this.installResult = i10;
    }

    public void j(String str) {
        if (TextUtils.isEmpty(this.curInstallWay)) {
            this.curInstallWay = str;
        }
    }

    public void k(int i10) {
        this.apiVer = i10;
    }

    public void k(String str) {
        if (TextUtils.isEmpty(this.venusExt)) {
            this.venusExt = str;
        }
    }

    public void l(String str) {
        this.slotId = str;
    }

    public void m(String str) {
        this.apptaskInfo = str;
    }

    public void n(String str) {
        this.paramFromServer = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String o() {
        AppInfo appInfo = this.appInfo;
        if (appInfo != null) {
            return appInfo.getPackageName();
        }
        return null;
    }

    public void o(String str) {
        this.callerPackageName = str;
    }

    public void p(String str) {
        this.sdkVersion = str;
    }

    public void q(String str) {
        this.showId = str;
    }

    public void r(String str) {
        this.contentId = str;
    }

    public void s(String str) {
        this.customData = str;
    }

    public void t(String str) {
        this.userId = str;
    }

    public void u(String str) {
        this.requestId = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String v() {
        return this.callerPackageName;
    }

    public void v(String str) {
        this.templateId = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String w() {
        AgDownloadParams agDownloadParams = new AgDownloadParams();
        agDownloadParams.c(this.contentId);
        agDownloadParams.b(this.slotId);
        AppInfo appInfo = this.appInfo;
        agDownloadParams.a(appInfo != null ? appInfo.h() : "");
        return bq.b(agDownloadParams);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String x() {
        AppInfo appInfo = this.appInfo;
        if (appInfo != null) {
            return appInfo.L();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String y() {
        return this.paramFromServer;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String z() {
        AppInfo appInfo = this.appInfo;
        return appInfo != null ? appInfo.h() : "";
    }
}
