package com.huawei.openalliance.ad.ppskit.db.bean;

import com.huawei.openalliance.ad.ppskit.annotations.e;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class EventRecord extends a {
    public static final String AD_TYPE = "adType";
    public static final String LAST_FAIL_REASON = "lastFailReason";
    public static final String LAST_REPORT_TIME = "lastReportTime";
    public static final String REPEATED_COUNT = "repeatedCount";
    public static final String TIME = "time";

    @e
    private String _id;
    private int adType_;
    private String agVerifyCode;
    private String appDownloadRelatedActionSource;
    private String appSdkVersion;
    private String appVersionCode;
    private String clickSuccessDestination_;
    private String contentDownMethod;
    private String contentId;
    private String creativeSize;
    private String customData;
    private String downloadDuration;
    private String downloadReason;
    private String downloadSize;
    private EncryptionField<String> ext;
    private String fullDownload;
    private String hmsVersion;
    private String impSource;
    private String installRelatedActionSource;
    private String installType;
    private String intentDest;
    private String intentFailReason;
    private String isAdContainerSizeMatched;
    private List<String> keyWords;
    private List<String> keyWordsType;
    private int landingPageType;
    private String lastFailReason;
    private String lastReportTime;
    private int opTimesInLandingPage_;
    private String packageName;
    private EncryptionField<String> paramFromServer_;
    private String playedProgress;
    private String preCheckResult;
    private List<String> preContentSuccessList;
    private int rawX_;
    private int rawY_;
    private long repeatedCount;
    private String requestId;
    private String rewardAmount;
    private String rewardType;
    private String showid_;
    private String slotId;
    private String slotPosition;
    private long time_;
    private String type_;
    private String userId;
    private String venusExt;
    private long showTimeDuration_ = -111111;
    private int maxShowRatio_ = -111111;
    private long videoPlayStartTime_ = -111111;
    private long videoPlayEndTime_ = -111111;
    private int videoPlayStartProgress_ = -111111;
    private int videoPlayEndProgress_ = -111111;
    private int requestType = 0;
    private int clickX = -111111;
    private int clickY = -111111;

    @e
    private int sld = -111111;

    @e
    private float density = -111111.0f;

    @e
    private int upX = -111111;

    @e
    private int upY = -111111;
    private long startShowTime = -111111;
    private int encodingMode = -111111;
    private int playedTime = -111111;

    public void A(String str) {
        this.rewardType = str;
    }

    public String B() {
        return this.appDownloadRelatedActionSource;
    }

    public void B(String str) {
        this.rewardAmount = str;
    }

    public String C() {
        return this.installRelatedActionSource;
    }

    public void C(String str) {
        this.isAdContainerSizeMatched = str;
    }

    public String D() {
        return this.preCheckResult;
    }

    public void D(String str) {
        this.contentId = str;
    }

    public String E() {
        return this.impSource;
    }

    public void E(String str) {
        this.requestId = str;
    }

    public String F() {
        return this.appVersionCode;
    }

    public void F(String str) {
        this.agVerifyCode = str;
    }

    public String G() {
        return this.packageName;
    }

    public void G(String str) {
        this.installType = str;
    }

    public String H() {
        return this.downloadReason;
    }

    public void H(String str) {
        this.creativeSize = str;
    }

    public String I() {
        return this.downloadSize;
    }

    public void I(String str) {
        this.venusExt = str;
    }

    public String J() {
        return this.downloadDuration;
    }

    public void J(String str) {
        this.playedProgress = str;
    }

    public String K() {
        return this.fullDownload;
    }

    public void K(String str) {
        this.slotPosition = str;
    }

    public String L() {
        return this.hmsVersion;
    }

    public String M() {
        return this.appSdkVersion;
    }

    public String N() {
        return this.slotId;
    }

    public String O() {
        return this.customData;
    }

    public String P() {
        return this.userId;
    }

    public String Q() {
        return this.rewardType;
    }

    public String R() {
        return this.rewardAmount;
    }

    public int S() {
        return this.requestType;
    }

    public Integer T() {
        try {
            return Integer.valueOf(Integer.parseInt(this.isAdContainerSizeMatched));
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    public String U() {
        return this.contentId;
    }

    public String V() {
        return this.requestId;
    }

    public String W() {
        return this.agVerifyCode;
    }

    public String X() {
        return this.installType;
    }

    public int Y() {
        return this.clickX;
    }

    public int Z() {
        return this.clickY;
    }

    public long a() {
        return this.showTimeDuration_;
    }

    public void a(float f10) {
        this.density = f10;
    }

    public void a(int i10) {
        this.videoPlayStartProgress_ = i10;
    }

    public void a(long j) {
        this.showTimeDuration_ = j;
    }

    public void a(EncryptionField<String> encryptionField) {
        this.paramFromServer_ = encryptionField;
    }

    public void a(Integer num) {
        this.clickX = num.intValue();
    }

    public void a(String str) {
        this.clickSuccessDestination_ = str;
    }

    public void a(List<String> list) {
        this.keyWords = list;
    }

    public String aa() {
        return this.creativeSize;
    }

    public String ab() {
        return this.venusExt;
    }

    public long ac() {
        return this.startShowTime;
    }

    public int ad() {
        return this.landingPageType;
    }

    public int ae() {
        return this.encodingMode;
    }

    public int af() {
        return this.playedTime;
    }

    public String ag() {
        return this.playedProgress;
    }

    public int ah() {
        return this.sld;
    }

    public float ai() {
        return this.density;
    }

    public int aj() {
        return this.upX;
    }

    public int ak() {
        return this.upY;
    }

    public String al() {
        return this.slotPosition;
    }

    public String b() {
        return this.clickSuccessDestination_;
    }

    public void b(int i10) {
        this.videoPlayEndProgress_ = i10;
    }

    public void b(long j) {
        this.videoPlayStartTime_ = j;
    }

    public void b(Integer num) {
        this.clickY = num.intValue();
    }

    public void b(String str) {
        this._id = str;
    }

    public void b(List<String> list) {
        this.keyWordsType = list;
    }

    public long c() {
        return this.videoPlayStartTime_;
    }

    public void c(int i10) {
        this.maxShowRatio_ = i10;
    }

    public void c(long j) {
        this.videoPlayEndTime_ = j;
    }

    public void c(String str) {
        this.type_ = str;
    }

    public void c(List<String> list) {
        this.preContentSuccessList = list;
    }

    public long d() {
        return this.videoPlayEndTime_;
    }

    public void d(int i10) {
        this.adType_ = i10;
    }

    public void d(long j) {
        this.time_ = j;
    }

    public void d(String str) {
        this.showid_ = str;
    }

    public int e() {
        return this.videoPlayStartProgress_;
    }

    public void e(int i10) {
        this.rawX_ = i10;
    }

    public void e(long j) {
        this.repeatedCount = j;
    }

    public void e(String str) {
        if (this.paramFromServer_ == null) {
            this.paramFromServer_ = new EncryptionField<>(String.class);
        }
        this.paramFromServer_.a(str);
    }

    public int f() {
        return this.videoPlayEndProgress_;
    }

    public void f(int i10) {
        this.rawY_ = i10;
    }

    public void f(long j) {
        this.startShowTime = j;
    }

    public void f(String str) {
        if (this.ext == null) {
            this.ext = new EncryptionField<>(String.class);
        }
        this.ext.a(str);
    }

    public int g() {
        return this.maxShowRatio_;
    }

    public void g(int i10) {
        this.opTimesInLandingPage_ = i10;
    }

    public void g(String str) {
        this.lastReportTime = str;
    }

    public String h() {
        return this._id;
    }

    public void h(int i10) {
        this.requestType = i10;
    }

    public void h(String str) {
        this.lastFailReason = str;
    }

    public String i() {
        return this.type_;
    }

    public void i(int i10) {
        this.landingPageType = i10;
    }

    public void i(String str) {
        this.contentDownMethod = str;
    }

    public long j() {
        return this.time_;
    }

    public void j(int i10) {
        this.encodingMode = i10;
    }

    public void j(String str) {
        this.intentDest = str;
    }

    public String k() {
        return this.showid_;
    }

    public void k(int i10) {
        this.playedTime = i10;
    }

    public void k(String str) {
        this.intentFailReason = str;
    }

    public int l() {
        return this.adType_;
    }

    public void l(int i10) {
        this.sld = i10;
    }

    public void l(String str) {
        this.appDownloadRelatedActionSource = str;
    }

    public EncryptionField<String> m() {
        return this.paramFromServer_;
    }

    public void m(int i10) {
        this.upX = i10;
    }

    public void m(String str) {
        this.installRelatedActionSource = str;
    }

    public int n() {
        return this.rawX_;
    }

    public void n(int i10) {
        this.upY = i10;
    }

    public void n(String str) {
        this.preCheckResult = str;
    }

    public int o() {
        return this.rawY_;
    }

    public void o(String str) {
        this.impSource = str;
    }

    public int p() {
        return this.opTimesInLandingPage_;
    }

    public void p(String str) {
        this.appVersionCode = str;
    }

    public EncryptionField<String> q() {
        return this.ext;
    }

    public void q(String str) {
        this.packageName = str;
    }

    public List<String> r() {
        return this.keyWords;
    }

    public void r(String str) {
        this.downloadReason = str;
    }

    public List<String> s() {
        return this.keyWordsType;
    }

    public void s(String str) {
        this.downloadSize = str;
    }

    public String t() {
        return this.lastReportTime;
    }

    public void t(String str) {
        this.downloadDuration = str;
    }

    public String u() {
        return this.lastFailReason;
    }

    public void u(String str) {
        this.fullDownload = str;
    }

    public long v() {
        return this.repeatedCount;
    }

    public void v(String str) {
        this.appSdkVersion = str;
    }

    public String w() {
        return this.contentDownMethod;
    }

    public void w(String str) {
        this.hmsVersion = str;
    }

    public List<String> x() {
        return this.preContentSuccessList;
    }

    public void x(String str) {
        this.slotId = str;
    }

    public String y() {
        return this.intentDest;
    }

    public void y(String str) {
        this.customData = str;
    }

    public String z() {
        return this.intentFailReason;
    }

    public void z(String str) {
        this.userId = str;
    }
}
