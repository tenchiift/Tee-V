package com.huawei.openalliance.ad.ppskit.beans.inner;

import com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdEventReport {
    private String activityName;
    private int adType;
    private int apiVer;
    private String appPkgName;
    private String appSdkVersion;
    private Integer clickX;
    private Integer clickY;
    private String contentId;
    private String creativeSize;
    private String ctrlExt;
    private CtrlExt ctrlExtObj;
    private String customData;
    private Float density;
    private String destination;
    private Integer endProgress;
    private Long endTime;
    private Long eventTime;
    private String eventType;
    private List<FeedbackInfo> feedbackInfoList;
    private Integer intentDest;
    private Integer intentFailReason;
    private String isAdContainerSizeMatched;
    private Boolean isReportNow;
    private Boolean isSupportImpCtrl;
    private List<String> keyWords;
    private int landingPageType;
    private boolean mute;
    private Boolean onlySample;
    private int opTimes;
    private boolean phyShow;
    private Integer playedProgress;
    private Integer playedTime;
    private String requestId;
    private Integer screenOrientation;
    private Integer screenX;
    private Integer screenY;
    private Long showDuration;
    private String showId = String.valueOf(ay.d());
    private Integer showRatio;
    private Integer sld;
    private String slotId;
    private String slotPosition;
    private Integer source;
    private Integer startProgress;
    private long startShowTime;
    private Long startTime;
    private String templateId;
    private Integer upX;
    private Integer upY;
    private String userId;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f14009x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f14010y;

    public String A() {
        return this.isAdContainerSizeMatched;
    }

    public Boolean B() {
        return this.isReportNow;
    }

    public Integer C() {
        return this.clickX;
    }

    public Integer D() {
        return this.clickY;
    }

    public String E() {
        return this.creativeSize;
    }

    public Long F() {
        return this.eventTime;
    }

    public Integer G() {
        return this.screenX;
    }

    public Integer H() {
        return this.screenY;
    }

    public Integer I() {
        return this.screenOrientation;
    }

    public Boolean J() {
        return this.onlySample;
    }

    public long K() {
        return this.startShowTime;
    }

    public int L() {
        return this.landingPageType;
    }

    public List<FeedbackInfo> M() {
        return this.feedbackInfoList;
    }

    public int N() {
        return this.apiVer;
    }

    public String O() {
        return this.templateId;
    }

    public String P() {
        return this.slotId;
    }

    public Integer Q() {
        return this.playedTime;
    }

    public Integer R() {
        return this.playedProgress;
    }

    public Integer S() {
        return this.sld;
    }

    public Integer T() {
        return this.upX;
    }

    public Integer U() {
        return this.upY;
    }

    public Float V() {
        return this.density;
    }

    public String W() {
        return this.slotPosition;
    }

    public String X() {
        return this.ctrlExt;
    }

    public CtrlExt Y() {
        if (this.ctrlExtObj == null) {
            this.ctrlExtObj = (CtrlExt) bq.b(this.ctrlExt, CtrlExt.class, new Class[0]);
        }
        return this.ctrlExtObj;
    }

    public boolean Z() {
        Boolean bool = this.isSupportImpCtrl;
        return bool != null && bool.booleanValue();
    }

    public String a() {
        return this.contentId;
    }

    public void a(int i10) {
        this.adType = i10;
    }

    public void a(long j) {
        this.startShowTime = j;
    }

    public void a(CtrlExt ctrlExt) {
        this.ctrlExtObj = ctrlExt;
    }

    public void a(Boolean bool) {
        this.isReportNow = bool;
    }

    public void a(Float f10) {
        this.density = f10;
    }

    public void a(Integer num) {
        this.showRatio = num;
    }

    public void a(Long l10) {
        this.showDuration = l10;
    }

    public void a(String str) {
        this.contentId = str;
    }

    public void a(List<String> list) {
        this.keyWords = list;
    }

    public void a(boolean z10) {
        this.phyShow = z10;
    }

    public int b() {
        return this.adType;
    }

    public void b(int i10) {
        this.f14009x = i10;
    }

    public void b(Boolean bool) {
        this.onlySample = bool;
    }

    public void b(Integer num) {
        this.source = num;
    }

    public void b(Long l10) {
        this.startTime = l10;
    }

    public void b(String str) {
        this.eventType = str;
    }

    public void b(List<FeedbackInfo> list) {
        this.feedbackInfoList = list;
    }

    public void b(boolean z10) {
        this.mute = z10;
    }

    public void c(int i10) {
        this.f14010y = i10;
    }

    public void c(Integer num) {
        this.startProgress = num;
    }

    public void c(Long l10) {
        this.endTime = l10;
    }

    public void c(String str) {
        this.destination = str;
    }

    public void c(boolean z10) {
        this.isSupportImpCtrl = Boolean.valueOf(z10);
    }

    public boolean c() {
        return this.phyShow;
    }

    public Long d() {
        return this.showDuration;
    }

    public void d(int i10) {
        this.opTimes = i10;
    }

    public void d(Integer num) {
        this.endProgress = num;
    }

    public void d(Long l10) {
        this.eventTime = l10;
    }

    public void d(String str) {
        this.showId = str;
    }

    public Integer e() {
        return this.showRatio;
    }

    public void e(int i10) {
        this.landingPageType = i10;
    }

    public void e(Integer num) {
        this.intentDest = num;
    }

    public void e(String str) {
        this.appPkgName = str;
    }

    public Integer f() {
        return this.source;
    }

    public void f(int i10) {
        this.apiVer = i10;
    }

    public void f(Integer num) {
        this.intentFailReason = num;
    }

    public void f(String str) {
        this.appSdkVersion = str;
    }

    public void g(Integer num) {
        this.clickX = num;
    }

    public void g(String str) {
        this.requestId = str;
    }

    public boolean g() {
        return this.mute;
    }

    public String h() {
        return this.eventType;
    }

    public void h(Integer num) {
        this.clickY = num;
    }

    public void h(String str) {
        this.customData = str;
    }

    public Long i() {
        return this.startTime;
    }

    public void i(Integer num) {
        this.screenX = num;
    }

    public void i(String str) {
        this.userId = str;
    }

    public Long j() {
        return this.endTime;
    }

    public void j(Integer num) {
        this.screenY = num;
    }

    public void j(String str) {
        this.activityName = str;
    }

    public Integer k() {
        return this.startProgress;
    }

    public void k(Integer num) {
        this.screenOrientation = num;
    }

    public void k(String str) {
        this.isAdContainerSizeMatched = str;
    }

    public Integer l() {
        return this.endProgress;
    }

    public void l(Integer num) {
        this.playedTime = num;
    }

    public void l(String str) {
        this.creativeSize = str;
    }

    public int m() {
        return this.f14009x;
    }

    public void m(Integer num) {
        this.playedProgress = num;
    }

    public void m(String str) {
        this.templateId = str;
    }

    public int n() {
        return this.f14010y;
    }

    public void n(Integer num) {
        this.sld = num;
    }

    public void n(String str) {
        this.slotId = str;
    }

    public String o() {
        return this.destination;
    }

    public void o(Integer num) {
        this.upX = num;
    }

    public void o(String str) {
        this.slotPosition = str;
    }

    public List<String> p() {
        return this.keyWords;
    }

    public void p(Integer num) {
        this.upY = num;
    }

    public void p(String str) {
        this.ctrlExt = str;
    }

    public Integer q() {
        return this.intentDest;
    }

    public Integer r() {
        return this.intentFailReason;
    }

    public String s() {
        return this.showId;
    }

    public String t() {
        return this.appPkgName;
    }

    public String u() {
        return this.appSdkVersion;
    }

    public int v() {
        return this.opTimes;
    }

    public String w() {
        return this.requestId;
    }

    public String x() {
        return this.customData;
    }

    public String y() {
        return this.userId;
    }

    public String z() {
        return this.activityName;
    }
}
