package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.f;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ContentExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DefaultTemplate;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InteractCfg;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Om;
import com.huawei.openalliance.ad.ppskit.beans.metadata.TextState;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdContentData {
    private String abilityDetailInfoEncode;
    private String adChoiceIcon;
    private String adChoiceUrl;
    private int apiVer;
    private String appPkgName;
    private List<Asset> assets;
    private String bannerRefSetting;
    private List<Integer> clickActionList;
    private List<AdvertiserInfo> compliance;
    String configMap;
    private String contentDownMethod;
    private List<ContentExt> contentExts;
    private String contentId;
    private String ctrlExt;

    @f
    private transient CtrlExt ctrlExtObj;
    private String ctrlSwitchs;
    private DefaultTemplate defaultTemplate;
    private DelayInfo delayInfo;
    private String detailUrl;
    private int displayCount;
    private String displayDate;
    private long endTime;
    private List<ImpEX> ext;
    private List<FeedbackInfo> feedbackInfoList;
    private Integer fileCachePriority;
    private int height;
    private String hwChannelId;
    private String intentUri;
    private InteractCfg interactCfg;
    private int interactiontype;
    private boolean isJssdkInWhiteList;
    private boolean isVastAd;
    private List<String> keyWords;
    private List<String> keyWordsType;
    private String landPageWhiteListStr;
    private int landingTitleFlag;
    private String landingType;
    private long lastShowTime;
    private String logo2Pos;
    private String logo2Text;

    @a
    private String metaData;

    @f
    private MetaData metaDataObj;
    private boolean needAppDownload;
    private List<String> noReportEventList;

    @f
    private List<Om> om;
    private List<Om> omArgs;
    private int priority;
    private String proDesc;
    private String recordtaskinfo;
    private String requestId;
    private Integer requestType;
    private int rewardAmount;
    private String rewardType;
    private int sequence;
    private String skipText;
    private int skipTextHeight;
    private String skipTextPos;
    private int skipTextSize;
    private String slotId;
    private String splashMediaPath;
    private int splashPreContentFlag;
    private long startShowTime;
    private long startTime;
    private String taskId;
    private String templateContent;
    private TemplateData templateData;
    private int templateId;
    private String templateIdV3;
    private String templateStyle;
    private String templateUrl;
    private List<TextState> textStateList;
    private String transparencyTplUrl;
    private String uniqueId;
    private long updateTime;
    private int useGaussianBlur;
    private String webConfig;
    private String whyThisAd;
    private int width;
    private String showId = String.valueOf(ay.d());
    private int showAppLogoFlag = 1;
    private String fcCtrlDate = "";
    private int creativeType = 2;
    private int adType = -1;
    private boolean autoDownloadApp = false;
    private boolean directReturnVideoAd = false;
    private int linkedVideoMode = 10;
    private boolean isLast = false;
    private boolean isSpare = false;
    private int splashSkipBtnDelayTime = -111111;
    private int splashShowTime = -111111;
    private int recallSource = 0;
    private boolean transparencySwitch = false;

    public static AdContentData a(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return null;
        }
        AdContentData adContentData = new AdContentData();
        adContentData.showId = contentRecord.f();
        adContentData.slotId = contentRecord.g();
        adContentData.contentId = contentRecord.h();
        adContentData.taskId = contentRecord.i();
        adContentData.showAppLogoFlag = contentRecord.j();
        adContentData.lastShowTime = contentRecord.k();
        adContentData.endTime = contentRecord.l();
        adContentData.startTime = contentRecord.m();
        adContentData.priority = contentRecord.y();
        adContentData.width = contentRecord.p();
        adContentData.height = contentRecord.q();
        adContentData.updateTime = contentRecord.r();
        adContentData.fcCtrlDate = contentRecord.s();
        adContentData.displayCount = contentRecord.t();
        adContentData.displayDate = contentRecord.u();
        adContentData.creativeType = contentRecord.z();
        adContentData.splashMediaPath = InnerApiProvider.a(context, contentRecord.v());
        adContentData.detailUrl = contentRecord.w();
        adContentData.interactiontype = contentRecord.x();
        adContentData.intentUri = contentRecord.C();
        adContentData.splashPreContentFlag = contentRecord.e();
        adContentData.adType = contentRecord.a();
        adContentData.skipText = contentRecord.b();
        adContentData.skipTextPos = contentRecord.I();
        adContentData.c(contentRecord.c());
        adContentData.keyWords = contentRecord.E();
        adContentData.keyWordsType = contentRecord.F();
        adContentData.logo2Text = contentRecord.K();
        adContentData.logo2Pos = contentRecord.M();
        adContentData.landingTitleFlag = contentRecord.L();
        adContentData.clickActionList = contentRecord.J();
        adContentData.contentDownMethod = contentRecord.R();
        adContentData.ctrlSwitchs = contentRecord.T();
        adContentData.textStateList = contentRecord.U();
        adContentData.uniqueId = contentRecord.X();
        adContentData.landingType = contentRecord.aa();
        adContentData.requestId = contentRecord.ak();
        adContentData.rewardType = contentRecord.al();
        adContentData.rewardAmount = contentRecord.am();
        adContentData.whyThisAd = de.e(contentRecord.ad());
        adContentData.adChoiceUrl = de.e(contentRecord.ae());
        adContentData.adChoiceIcon = de.e(contentRecord.af());
        adContentData.skipTextHeight = contentRecord.ao();
        adContentData.skipTextSize = contentRecord.an();
        adContentData.om = contentRecord.H();
        adContentData.omArgs = contentRecord.H();
        adContentData.fileCachePriority = de.f(contentRecord.ar());
        adContentData.useGaussianBlur = contentRecord.at();
        adContentData.sequence = contentRecord.ai();
        adContentData.splashShowTime = contentRecord.aA();
        adContentData.splashSkipBtnDelayTime = contentRecord.az();
        adContentData.proDesc = contentRecord.aI();
        adContentData.requestType = Integer.valueOf(contentRecord.aq());
        adContentData.ext = contentRecord.aK();
        adContentData.contentExts = contentRecord.aL();
        adContentData.configMap = contentRecord.aN();
        adContentData.interactCfg = contentRecord.aP();
        adContentData.startShowTime = contentRecord.aR();
        adContentData.feedbackInfoList = contentRecord.aS();
        adContentData.isVastAd = contentRecord.aT();
        adContentData.apiVer = contentRecord.aV();
        adContentData.assets = contentRecord.aW();
        adContentData.templateIdV3 = contentRecord.aU();
        adContentData.templateData = contentRecord.aX();
        adContentData.templateUrl = contentRecord.bj();
        adContentData.templateStyle = contentRecord.aY();
        adContentData.abilityDetailInfoEncode = de.d(contentRecord.aZ());
        adContentData.hwChannelId = contentRecord.ba();
        adContentData.compliance = contentRecord.bb();
        adContentData.defaultTemplate = contentRecord.bf();
        adContentData.recallSource = contentRecord.bg();
        adContentData.transparencySwitch = contentRecord.bl();
        adContentData.transparencyTplUrl = contentRecord.bk();
        adContentData.ctrlExt = contentRecord.bh();
        adContentData.appPkgName = contentRecord.ac();
        return adContentData;
    }

    public List<String> A() {
        return this.keyWords;
    }

    public void A(String str) {
        this.adChoiceUrl = str;
    }

    public List<String> B() {
        return this.keyWordsType;
    }

    public void B(String str) {
        this.adChoiceIcon = str;
    }

    public String C() {
        return this.skipTextPos;
    }

    public void C(String str) {
        this.bannerRefSetting = str;
    }

    public List<Integer> D() {
        return this.clickActionList;
    }

    public void D(String str) {
        this.proDesc = str;
    }

    public String E() {
        return this.logo2Text;
    }

    public void E(String str) {
        this.templateIdV3 = str;
    }

    public int F() {
        return this.landingTitleFlag;
    }

    public void F(String str) {
        this.hwChannelId = str;
    }

    public String G() {
        return this.logo2Pos;
    }

    public void G(String str) {
        this.templateUrl = str;
    }

    public String H() {
        return this.contentDownMethod;
    }

    public void H(String str) {
        this.transparencyTplUrl = str;
    }

    public String I() {
        return this.webConfig;
    }

    public void I(String str) {
        this.appPkgName = str;
    }

    public String J() {
        return this.ctrlSwitchs;
    }

    public List<TextState> K() {
        return this.textStateList;
    }

    public List<String> L() {
        return this.noReportEventList;
    }

    public String M() {
        return this.recordtaskinfo;
    }

    public String N() {
        return this.uniqueId;
    }

    public String O() {
        return this.landPageWhiteListStr;
    }

    public boolean P() {
        return this.autoDownloadApp;
    }

    public String Q() {
        return this.landingType;
    }

    public boolean R() {
        return this.needAppDownload;
    }

    public int S() {
        return this.templateId;
    }

    public String T() {
        return this.templateContent;
    }

    public boolean U() {
        return this.directReturnVideoAd;
    }

    public int V() {
        return this.linkedVideoMode;
    }

    public int W() {
        return this.sequence;
    }

    public String X() {
        return this.requestId;
    }

    public String Y() {
        return this.rewardType;
    }

    public int Z() {
        return this.rewardAmount;
    }

    public String a() {
        return this.ctrlExt;
    }

    public void a(int i10) {
        this.adType = i10;
    }

    public void a(long j) {
        this.lastShowTime = j;
    }

    public void a(CtrlExt ctrlExt) {
        this.ctrlExtObj = ctrlExt;
    }

    public void a(DelayInfo delayInfo) {
        this.delayInfo = delayInfo;
    }

    public void a(InteractCfg interactCfg) {
        this.interactCfg = interactCfg;
    }

    public void a(String str) {
        this.ctrlExt = str;
    }

    public void a(List<String> list) {
        this.keyWords = list;
    }

    public void a(boolean z10) {
        this.autoDownloadApp = z10;
    }

    public int aA() {
        return this.recallSource;
    }

    public String aB() {
        return this.templateUrl;
    }

    public String aC() {
        return this.transparencyTplUrl;
    }

    public boolean aD() {
        return this.transparencySwitch;
    }

    public String aE() {
        return this.appPkgName;
    }

    public String aa() {
        return this.whyThisAd;
    }

    public String ab() {
        return this.adChoiceUrl;
    }

    public String ac() {
        return this.adChoiceIcon;
    }

    public boolean ad() {
        return this.isLast;
    }

    public int ae() {
        return this.skipTextSize;
    }

    public DelayInfo af() {
        return this.delayInfo;
    }

    public int ag() {
        return this.skipTextHeight;
    }

    public List<Om> ah() {
        return this.om;
    }

    public Integer ai() {
        return this.fileCachePriority;
    }

    public String aj() {
        return this.bannerRefSetting;
    }

    public boolean ak() {
        return this.isSpare;
    }

    public int al() {
        return this.splashSkipBtnDelayTime;
    }

    public int am() {
        return this.splashShowTime;
    }

    public String an() {
        return this.proDesc;
    }

    public boolean ao() {
        return this.isJssdkInWhiteList;
    }

    public Integer ap() {
        return this.requestType;
    }

    public List<ImpEX> aq() {
        return this.ext;
    }

    public InteractCfg ar() {
        return this.interactCfg;
    }

    public long as() {
        return this.startShowTime;
    }

    public List<FeedbackInfo> at() {
        return this.feedbackInfoList;
    }

    public boolean au() {
        return this.isVastAd;
    }

    public int av() {
        return this.apiVer;
    }

    public String aw() {
        return this.templateIdV3;
    }

    public String ax() {
        return de.e(this.abilityDetailInfoEncode);
    }

    public String ay() {
        return this.hwChannelId;
    }

    public List<AdvertiserInfo> az() {
        return this.compliance;
    }

    public CtrlExt b() {
        if (this.ctrlExtObj == null) {
            this.ctrlExtObj = (CtrlExt) bq.b(this.ctrlExt, CtrlExt.class, new Class[0]);
        }
        return this.ctrlExtObj;
    }

    public void b(int i10) {
        this.splashPreContentFlag = i10;
    }

    public void b(long j) {
        this.endTime = j;
    }

    public void b(String str) {
        this.skipText = str;
    }

    public void b(List<String> list) {
        this.keyWordsType = list;
    }

    public void b(boolean z10) {
        this.needAppDownload = z10;
    }

    public int c() {
        return this.adType;
    }

    public void c(int i10) {
        this.showAppLogoFlag = i10;
    }

    public void c(long j) {
        this.startTime = j;
    }

    public void c(String str) {
        this.metaData = str;
        this.metaDataObj = null;
    }

    public void c(List<Integer> list) {
        this.clickActionList = list;
    }

    public void c(boolean z10) {
        this.directReturnVideoAd = z10;
    }

    public String d() {
        return this.skipText;
    }

    public void d(int i10) {
        this.width = i10;
    }

    public void d(long j) {
        this.updateTime = j;
    }

    public void d(String str) {
        this.showId = str;
    }

    public void d(List<TextState> list) {
        this.textStateList = list;
    }

    public void d(boolean z10) {
        this.isLast = z10;
    }

    public MetaData e() {
        MetaData metaData = this.metaDataObj;
        if (metaData != null) {
            return metaData;
        }
        MetaData metaData2 = (MetaData) bq.b(this.metaData, MetaData.class, new Class[0]);
        this.metaDataObj = metaData2;
        if (metaData2 != null) {
            if (!br.a(metaData2.m())) {
                for (ImageInfo imageInfo : this.metaDataObj.m()) {
                    imageInfo.d(imageInfo.c());
                }
            }
            VideoInfo videoInfoB = this.metaDataObj.b();
            if (videoInfoB != null) {
                videoInfoB.b(videoInfoB.a());
            }
        }
        return this.metaDataObj;
    }

    public void e(int i10) {
        this.height = i10;
    }

    public void e(long j) {
        this.startShowTime = j;
    }

    public void e(String str) {
        this.slotId = str;
    }

    public void e(List<String> list) {
        this.noReportEventList = list;
    }

    public void e(boolean z10) {
        this.isSpare = z10;
    }

    public int f() {
        return this.splashPreContentFlag;
    }

    public void f(int i10) {
        this.displayCount = i10;
    }

    public void f(String str) {
        this.contentId = str;
    }

    public void f(List<Om> list) {
        this.om = list;
        this.omArgs = list;
    }

    public void f(boolean z10) {
        this.isJssdkInWhiteList = z10;
    }

    public String g() {
        return this.showId;
    }

    public void g(int i10) {
        this.interactiontype = i10;
    }

    public void g(String str) {
        this.taskId = str;
    }

    public void g(List<ImpEX> list) {
        this.ext = list;
    }

    public void g(boolean z10) {
        this.isVastAd = z10;
    }

    public String h() {
        return this.slotId;
    }

    public void h(int i10) {
        this.priority = i10;
    }

    public void h(String str) {
        this.fcCtrlDate = str;
    }

    public void h(List<FeedbackInfo> list) {
        this.feedbackInfoList = list;
    }

    public void h(boolean z10) {
        this.transparencySwitch = z10;
    }

    public String i() {
        return this.contentId;
    }

    public void i(int i10) {
        this.creativeType = i10;
    }

    public void i(String str) {
        this.displayDate = str;
    }

    public void i(List<Asset> list) {
        this.assets = list;
    }

    public String j() {
        return this.taskId;
    }

    public void j(int i10) {
        this.landingTitleFlag = i10;
    }

    public void j(String str) {
        this.splashMediaPath = str;
    }

    public void j(List<AdvertiserInfo> list) {
        this.compliance = list;
    }

    public int k() {
        return this.showAppLogoFlag;
    }

    public void k(int i10) {
        this.templateId = i10;
    }

    public void k(String str) {
        this.detailUrl = str;
    }

    public long l() {
        return this.lastShowTime;
    }

    public void l(int i10) {
        this.linkedVideoMode = i10;
    }

    public void l(String str) {
        this.intentUri = str;
    }

    public long m() {
        return this.endTime;
    }

    public void m(int i10) {
        this.sequence = i10;
    }

    public void m(String str) {
        this.skipTextPos = str;
    }

    public long n() {
        return this.startTime;
    }

    public void n(int i10) {
        this.rewardAmount = i10;
    }

    public void n(String str) {
        this.logo2Text = str;
    }

    public int o() {
        return this.width;
    }

    public void o(int i10) {
        this.skipTextSize = i10;
    }

    public void o(String str) {
        this.logo2Pos = str;
    }

    public int p() {
        return this.height;
    }

    public void p(int i10) {
        this.skipTextHeight = i10;
    }

    public void p(String str) {
        this.contentDownMethod = str;
    }

    public long q() {
        return this.updateTime;
    }

    public void q(int i10) {
        this.splashSkipBtnDelayTime = i10;
    }

    public void q(String str) {
        this.webConfig = str;
    }

    public String r() {
        return this.fcCtrlDate;
    }

    public void r(int i10) {
        this.splashShowTime = i10;
    }

    public void r(String str) {
        this.ctrlSwitchs = str;
    }

    public int s() {
        return this.displayCount;
    }

    public void s(int i10) {
        this.recallSource = i10;
    }

    public void s(String str) {
        this.recordtaskinfo = str;
    }

    public String t() {
        return this.displayDate;
    }

    public void t(String str) {
        this.uniqueId = str;
    }

    public String u() {
        return this.splashMediaPath;
    }

    public void u(String str) {
        this.landPageWhiteListStr = str;
    }

    public String v() {
        return this.detailUrl;
    }

    public void v(String str) {
        this.landingType = str;
    }

    public int w() {
        return this.interactiontype;
    }

    public void w(String str) {
        this.templateContent = str;
    }

    public int x() {
        return this.priority;
    }

    public void x(String str) {
        this.requestId = str;
    }

    public int y() {
        return this.creativeType;
    }

    public void y(String str) {
        this.rewardType = str;
    }

    public String z() {
        return this.intentUri;
    }

    public void z(String str) {
        this.whyThisAd = str;
    }
}
