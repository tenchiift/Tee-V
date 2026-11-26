package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class DelayInfo {
    private static final int AD_LOAD_TIMEOUT_AFTER_RESPONSE = 20;
    private static final int AD_LOAD_TIMEOUT_BEFORE_RESPONSE = 10;
    private Integer adAmount;
    private Long adContentRspParseDuration;
    private Long adFilterDuration;
    private List<String> adIds;
    private long adLoadEndTimestamp;
    private Long adRequestBeforeCost;
    private Long adRequestDuration;
    private long adResponseTime;
    private String contentDownMethod;
    private List<String> contentIds;
    private String costFromServer;
    private Integer creativeType;
    private Integer detailedRetCode;
    private Long e2eDuration;
    private int exSplashFlag;
    private long recEngineCostTime;
    private Integer requestType;
    private Long resDownloadDuration;
    private int resultCode;
    private int serverRetCode;
    private Long splashContentLoadedCost;
    private Long splashLoadDuration;
    private Long splashLoadMaterialCost;
    private String splashShowMode;
    private Long threadSwitchCost;
    private long uiThreadSwithCostTime;
    private boolean isSpare = false;
    private AdTimeStatistics timeStatistics = new AdTimeStatistics();

    private Long g(long j, long j10) {
        if (j == 0 || j >= j10) {
            return null;
        }
        return Long.valueOf(j10 - j);
    }

    public long A() {
        return this.recEngineCostTime;
    }

    public Integer B() {
        return this.requestType;
    }

    public long a() {
        Long l10 = this.e2eDuration;
        if (l10 != null) {
            return l10.longValue();
        }
        Long lG = g(this.timeStatistics.a(), this.timeStatistics.b());
        if (lG == null) {
            return 0L;
        }
        return lG.longValue();
    }

    public void a(int i10) {
        this.adAmount = Integer.valueOf(i10);
    }

    public void a(long j) {
        this.e2eDuration = Long.valueOf(j);
    }

    public void a(long j, long j10) {
        this.adRequestBeforeCost = g(j, j10);
    }

    public void a(AdTimeStatistics adTimeStatistics) {
        this.timeStatistics = adTimeStatistics;
    }

    public void a(Integer num) {
        this.creativeType = num;
    }

    public void a(String str) {
        this.splashShowMode = str;
    }

    public void a(List<String> list) {
        this.adIds = list;
    }

    public void a(boolean z10) {
        this.isSpare = z10;
    }

    public long b() {
        Long l10 = this.adRequestDuration;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public void b(int i10) {
        this.exSplashFlag = i10;
    }

    public void b(long j) {
        this.adRequestDuration = Long.valueOf(j);
    }

    public void b(long j, long j10) {
        this.splashLoadDuration = g(j, j10);
        this.timeStatistics.n(j10);
    }

    public void b(Integer num) {
        this.detailedRetCode = num;
    }

    public void b(String str) {
        this.contentDownMethod = str;
    }

    public void b(List<String> list) {
        this.contentIds = list;
    }

    public long c() {
        Long l10 = this.adFilterDuration;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public void c(int i10) {
        this.resultCode = i10;
    }

    public void c(long j) {
        this.adFilterDuration = Long.valueOf(j);
    }

    public void c(long j, long j10) {
        this.resDownloadDuration = g(j, j10);
    }

    public void c(Integer num) {
        this.requestType = num;
    }

    public void c(String str) {
        this.costFromServer = str;
    }

    public long d() {
        Long l10 = this.adRequestBeforeCost;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public void d(int i10) {
        this.serverRetCode = i10;
    }

    public void d(long j) {
        this.adRequestBeforeCost = Long.valueOf(j);
    }

    public void d(long j, long j10) {
        this.adLoadEndTimestamp = j10;
        this.e2eDuration = g(j, j10);
        this.timeStatistics.a(j);
        this.timeStatistics.b(j10);
    }

    public long e() {
        Long l10 = this.threadSwitchCost;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public void e(long j) {
        this.threadSwitchCost = Long.valueOf(j);
    }

    public void e(long j, long j10) {
        this.splashLoadMaterialCost = g(j, j10);
        this.timeStatistics.o(j10);
    }

    public long f() {
        Long l10 = this.adContentRspParseDuration;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public void f(long j) {
        this.adContentRspParseDuration = Long.valueOf(j);
    }

    public void f(long j, long j10) {
        if (j <= 0 || j >= j10) {
            return;
        }
        this.splashContentLoadedCost = Long.valueOf(j10 - j);
    }

    public void g() {
        this.adContentRspParseDuration = g(this.timeStatistics.h(), this.timeStatistics.i());
    }

    public void g(long j) {
        this.adResponseTime = j;
    }

    public List<String> h() {
        return this.adIds;
    }

    public void h(long j) {
        this.uiThreadSwithCostTime = j;
    }

    public List<String> i() {
        return this.contentIds;
    }

    public void i(long j) {
        this.recEngineCostTime = j;
    }

    public int j() {
        Integer num = this.adAmount;
        if (num == null) {
            return 0;
        }
        return num.intValue();
    }

    public long k() {
        Long l10 = this.splashLoadDuration;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public String l() {
        return this.splashShowMode;
    }

    public String m() {
        return this.contentDownMethod;
    }

    public long n() {
        Long l10 = this.resDownloadDuration;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public long o() {
        Long l10 = this.splashLoadMaterialCost;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public long p() {
        Long l10 = this.splashContentLoadedCost;
        if (l10 == null) {
            return 0L;
        }
        return l10.longValue();
    }

    public int q() {
        return this.exSplashFlag;
    }

    public int r() {
        long j = this.adLoadEndTimestamp;
        if (j == 0) {
            return 0;
        }
        long j10 = this.adResponseTime;
        if (j10 == 0) {
            return 0;
        }
        return j <= j10 ? 10 : 20;
    }

    public int s() {
        return this.resultCode;
    }

    public boolean t() {
        return this.isSpare;
    }

    public int u() {
        return this.serverRetCode;
    }

    public AdTimeStatistics v() {
        return this.timeStatistics;
    }

    public Integer w() {
        return this.creativeType;
    }

    public Integer x() {
        return this.detailedRetCode;
    }

    public String y() {
        return this.costFromServer;
    }

    public long z() {
        return this.uiThreadSwithCostTime;
    }
}
