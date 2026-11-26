package com.huawei.openalliance.ad.ppskit.db.bean;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.c;
import com.huawei.openalliance.ad.ppskit.annotations.e;
import com.huawei.openalliance.ad.ppskit.annotations.f;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ContentExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DefaultTemplate;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InteractCfg;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Om;
import com.huawei.openalliance.ad.ppskit.beans.metadata.PromoteInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.TextState;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ContentRecord extends a implements Serializable {
    public static final String AD_TYPE = "adType";
    public static final String API_VER = "apiVer";
    public static final String APP_PKG_NAME = "appPkgName";
    public static final String CONTENT_DOWN_METHOD = "contentDownMethod";
    public static final String CONTENT_ID = "contentId";

    @e
    public static final String CREATIVE_TYPE = "creativeType";
    public static final String DISPLAY_COUNT = "displayCount";
    public static final String DISPLAY_DATE = "displayDate";
    public static final String DISP_TIME = "dispTime";
    public static final String END_TIME = "endTime";
    public static final String FC_CTRL_DATE = "fcCtrlDate";
    public static final String FILE_CACHE_PRIORITY = "fileCachePriority";
    public static final String FILTER_DUPLICATE = "filterduplicate";
    public static final String HEIGHT = "height";
    public static final String INVALID_TIME = "invalidtime";
    public static final String LAST_SHOW_TIME = "lastShowTime";
    public static final String PRIORITY = "priority";
    public static final String REQUEST_ID = "requestId";
    public static final String SLOT_ID = "slotId";
    public static final String SPLASH_AR = "arInfoList";
    public static final String SPLASH_MEDIA_PATH = "splashMediaPath";
    public static final String SPLASH_PRE_CONTENT_FLAG = "splashPreContentFlag";
    public static final String START_TIME = "startTime";
    public static final String TASK_ID = "taskId";
    public static final String TEMPLATE_ID = "templateId";
    public static final String UNIQUE_ID = "uniqueId";
    public static final String UPDATE_TIME = "updateTime";
    public static final String WIDTH = "width";
    public static final String XRINFOLIST = "xRInfoList";
    public static final String XRINFOLIST_NULL = "[]";
    private static final long serialVersionUID = 30414300;
    private String abilityDetailInfo;
    private String adChoiceIcon;
    private String adChoiceUrl;
    private int apiVer;
    private String appCountry;

    @e
    private AppInfo appInfo;
    private String appLanguage;
    private String appPkgName;
    private String appSdkVersion;

    @c
    private List<Asset> assets;
    private List<Integer> clickActionList;
    private List<AdvertiserInfo> compliance;
    private String configMap;
    private String contentDownMethod;
    private List<ContentExt> contentExts;
    private String contentId_;
    private String ctrlExt;

    @e
    private CtrlExt ctrlExtObj;
    private String ctrlSwitchs;
    private String customData;
    private DefaultTemplate defaultTemplate;
    private String detailUrl_;
    private long dispTime;
    private int displayCount_;
    private String displayDate_;
    private long endTime_;
    private List<ImpEX> ext;
    private List<FeedbackInfo> feedbackInfoList;
    private String fileCachePriority;
    private int filterduplicate;
    private int height_;
    private String hwChannelId;
    private String intentUri_;
    private InteractCfg interactCfg;
    private int interactiontype_;
    private long invalidtime_;

    @e
    private String isAdContainerSizeMatched;
    private int isPreload;

    @f
    private EncryptionField<String> jssdkAllowListStr;
    private List<String> keyWords;
    private List<String> keyWordsType;

    @f
    private EncryptionField<String> landPageWhiteListStr;
    private int landingTitleFlag;
    private String landingType;
    private String landpgDlInteractionCfg;
    private long lastShowTime_;
    private String logo2Pos;
    private String logo2Text;

    @e
    private Map<String, String> mapConfigMap;
    private String metaData_;

    @f
    private EncryptionField<List<Monitor>> monitors;
    private List<String> noReportEventList;
    private List<Om> om;

    @f
    private EncryptionField<String> paramFromServer;
    private int priority_;
    private String privacyUrl;
    private String proDesc;
    private String realAppPkgName;
    private String recordtaskinfo;
    private String requestId;
    private int rewardAmount;
    private String rewardType;
    private int sequence;
    private int skipTextHeight;
    private String skipTextPos;
    private int skipTextSize;
    private String skipText_;
    private String slotId_;
    private String splashMediaPath;
    private int splashPreContentFlag_;
    private long startShowTime;
    private long startTime_;
    private String taskId_;

    @e
    private TemplateData templateData;
    private String templateId;

    @e
    private String templateStyle;
    private String templateUrl;
    private List<TextState> textStateList;
    private int transparencySwitch;
    private String transparencyTplUrl;
    private String uniqueId;
    private long updateTime_;
    private int useGaussianBlur;
    private String userId;

    @e
    private Float videoInitMaxVol;
    private String webConfig;
    private String wechatAppId;
    private String wechatAppLink;
    private String whyThisAd;
    private int width_;

    @e
    private String showId = String.valueOf(ay.d());
    private int showAppLogoFlag_ = 1;
    private String fcCtrlDate_ = "";
    private int creativeType_ = 2;
    private int adType_ = -1;
    private List<XRInfo> xRInfoList = new ArrayList();

    @e
    private boolean autoDownloadApp = false;

    @e
    private boolean enablePermissionView = false;

    @e
    private boolean enablePrivacyPolicyView = true;
    private int requestType = 0;
    private int splashType = 0;

    @e
    private boolean isSpare = false;
    private int splashSkipBtnDelayTime = -111111;
    private int splashShowTime = -111111;

    @e
    private boolean isInHmsTaskStack = false;

    @e
    private boolean isMobileDataNeedRemind = true;
    private int isVastAd = 0;
    private int recallSource = 0;

    @Override // com.huawei.openalliance.ad.ppskit.db.bean.a
    public String A() {
        return "materialId";
    }

    public void A(String str) {
        this.adChoiceIcon = str;
    }

    public EncryptionField<String> B() {
        return this.paramFromServer;
    }

    public void B(String str) {
        this.appSdkVersion = str;
    }

    public String C() {
        return this.intentUri_;
    }

    public void C(String str) {
        this.requestId = str;
    }

    public void D() {
        this.displayCount_++;
        this.priority_ = 1;
        this.lastShowTime_ = ay.d();
    }

    public void D(String str) {
        this.rewardType = str;
    }

    public List<String> E() {
        return this.keyWords;
    }

    public void E(String str) {
        this.fileCachePriority = str;
    }

    public List<String> F() {
        return this.keyWordsType;
    }

    public void F(String str) {
        this.realAppPkgName = str;
    }

    public EncryptionField<List<Monitor>> G() {
        return this.monitors;
    }

    public void G(String str) {
        this.isAdContainerSizeMatched = str;
    }

    public List<Om> H() {
        return this.om;
    }

    public void H(String str) {
        this.appLanguage = str;
    }

    public String I() {
        return this.skipTextPos;
    }

    public void I(String str) {
        this.appCountry = str;
    }

    public List<Integer> J() {
        return this.clickActionList;
    }

    public void J(String str) {
        this.customData = str;
    }

    public String K() {
        return this.logo2Text;
    }

    public void K(String str) {
        this.userId = str;
    }

    public int L() {
        return this.landingTitleFlag;
    }

    public void L(String str) {
        this.proDesc = str;
    }

    public String M() {
        return this.logo2Pos;
    }

    public void M(String str) {
        if (this.jssdkAllowListStr == null) {
            this.jssdkAllowListStr = new EncryptionField<>(String.class);
        }
        this.jssdkAllowListStr.a(str);
    }

    public ImageInfo N() {
        List<ImageInfo> listM;
        MetaData metaData = (MetaData) bq.b(this.metaData_, MetaData.class, new Class[0]);
        if (metaData == null || (listM = metaData.m()) == null || listM.size() <= 0) {
            return null;
        }
        return listM.get(0);
    }

    public void N(String str) {
        this.landpgDlInteractionCfg = str;
    }

    public VideoInfo O() {
        MetaData metaData = (MetaData) bq.b(this.metaData_, MetaData.class, new Class[0]);
        if (metaData != null) {
            return metaData.b();
        }
        return null;
    }

    public void O(String str) {
        this.configMap = str;
    }

    public AppInfo P() {
        ApkInfo apkInfoP;
        AppInfo appInfo = this.appInfo;
        if (appInfo != null) {
            appInfo.z(this.appPkgName);
            this.appInfo.A(this.appSdkVersion);
            return this.appInfo;
        }
        MetaData metaData = (MetaData) bq.b(this.metaData_, MetaData.class, new Class[0]);
        if (metaData == null || (apkInfoP = metaData.p()) == null) {
            return null;
        }
        AppInfo appInfo2 = new AppInfo(apkInfoP);
        appInfo2.k(metaData.l());
        appInfo2.s(X());
        appInfo2.z(this.appPkgName);
        appInfo2.A(this.appSdkVersion);
        appInfo2.B(this.appLanguage);
        appInfo2.C(this.appCountry);
        appInfo2.j(metaData.B());
        return appInfo2;
    }

    public void P(String str) {
        this.templateId = str;
    }

    public PromoteInfo Q() {
        MetaData metaDataD = d();
        if (metaDataD == null) {
            return null;
        }
        return metaDataD.q();
    }

    public void Q(String str) {
        this.templateStyle = str;
    }

    public String R() {
        return this.contentDownMethod;
    }

    public void R(String str) {
        this.abilityDetailInfo = str;
    }

    public String S() {
        return this.webConfig;
    }

    public void S(String str) {
        this.hwChannelId = str;
    }

    public String T() {
        return this.ctrlSwitchs;
    }

    public void T(String str) {
        this.wechatAppLink = str;
    }

    public List<TextState> U() {
        return this.textStateList;
    }

    public void U(String str) {
        this.wechatAppId = str;
    }

    public List<String> V() {
        return this.noReportEventList;
    }

    public void V(String str) {
        this.ctrlExt = str;
    }

    public String W() {
        return this.recordtaskinfo;
    }

    public void W(String str) {
        this.templateUrl = str;
    }

    public String X() {
        return this.uniqueId;
    }

    public void X(String str) {
        this.transparencyTplUrl = str;
    }

    public EncryptionField<String> Y() {
        return this.landPageWhiteListStr;
    }

    public boolean Z() {
        return true;
    }

    public int a() {
        return this.adType_;
    }

    public void a(int i10) {
        this.adType_ = i10;
    }

    public void a(long j) {
        this.lastShowTime_ = j;
    }

    public void a(CtrlExt ctrlExt) {
        this.ctrlExtObj = ctrlExt;
    }

    public void a(DefaultTemplate defaultTemplate) {
        this.defaultTemplate = defaultTemplate;
    }

    public void a(InteractCfg interactCfg) {
        this.interactCfg = interactCfg;
    }

    public void a(VideoInfo videoInfo) {
        MetaData metaData = (MetaData) bq.b(this.metaData_, MetaData.class, new Class[0]);
        if (metaData != null) {
            metaData.a(videoInfo);
            this.metaData_ = bq.b(metaData);
        }
    }

    public void a(TemplateData templateData) {
        this.templateData = templateData;
    }

    public void a(EncryptionField<String> encryptionField) {
        this.paramFromServer = encryptionField;
    }

    public void a(AppInfo appInfo) {
        this.appInfo = appInfo;
    }

    public void a(Float f10) {
        this.videoInitMaxVol = f10;
    }

    public void a(String str) {
        this.skipText_ = str;
    }

    public void a(List<String> list) {
        this.keyWords = list;
    }

    public void a(boolean z10) {
        this.autoDownloadApp = z10;
    }

    public int aA() {
        return this.splashShowTime;
    }

    public long aB() {
        return this.dispTime;
    }

    public Float aC() {
        return this.videoInitMaxVol;
    }

    public String aD() {
        MetaData metaDataD = d();
        if (metaDataD == null) {
            return null;
        }
        VideoInfo videoInfoB = metaDataD.b();
        if (videoInfoB != null) {
            return String.valueOf(videoInfoB.d());
        }
        MediaFile mediaFileS = metaDataD.s();
        if (mediaFileS != null) {
            return String.valueOf(mediaFileS.d());
        }
        List<ImageInfo> listM = metaDataD.m();
        if (!br.a(listM)) {
            for (ImageInfo imageInfo : listM) {
                if (imageInfo != null) {
                    return String.valueOf(imageInfo.g());
                }
            }
        }
        List<ImageInfo> listE = metaDataD.e();
        if (!br.a(listE)) {
            for (ImageInfo imageInfo2 : listE) {
                if (imageInfo2 != null) {
                    return String.valueOf(imageInfo2.g());
                }
            }
        }
        return null;
    }

    public boolean aE() {
        return this.isInHmsTaskStack;
    }

    public boolean aF() {
        return this.isMobileDataNeedRemind;
    }

    public String aG() {
        return this.customData;
    }

    public String aH() {
        return this.userId;
    }

    public String aI() {
        return de.e(this.proDesc);
    }

    public EncryptionField<String> aJ() {
        return this.jssdkAllowListStr;
    }

    public List<ImpEX> aK() {
        return this.ext;
    }

    public List<ContentExt> aL() {
        return this.contentExts;
    }

    public String aM() {
        return this.landpgDlInteractionCfg;
    }

    public String aN() {
        return this.configMap;
    }

    public Map<String, String> aO() {
        if (this.mapConfigMap == null) {
            this.mapConfigMap = (Map) bq.b(this.configMap, Map.class, new Class[0]);
        }
        return this.mapConfigMap;
    }

    public InteractCfg aP() {
        return this.interactCfg;
    }

    public int aQ() {
        return this.isPreload;
    }

    public long aR() {
        return this.startShowTime;
    }

    public List<FeedbackInfo> aS() {
        return this.feedbackInfoList;
    }

    public boolean aT() {
        return 1 == this.isVastAd;
    }

    public String aU() {
        return this.templateId;
    }

    public int aV() {
        return this.apiVer;
    }

    public List<Asset> aW() {
        return this.assets;
    }

    public TemplateData aX() {
        return this.templateData;
    }

    public String aY() {
        return this.templateStyle;
    }

    public String aZ() {
        return this.abilityDetailInfo;
    }

    public String aa() {
        return this.landingType;
    }

    public String ab() {
        return this.privacyUrl;
    }

    public String ac() {
        return this.appPkgName;
    }

    public String ad() {
        return this.whyThisAd;
    }

    public String ae() {
        return this.adChoiceUrl;
    }

    public String af() {
        return this.adChoiceIcon;
    }

    public boolean ag() {
        return this.enablePermissionView;
    }

    public boolean ah() {
        return this.enablePrivacyPolicyView;
    }

    public int ai() {
        return this.sequence;
    }

    public String aj() {
        return this.appSdkVersion;
    }

    public String ak() {
        return this.requestId;
    }

    public String al() {
        return this.rewardType;
    }

    public int am() {
        return this.rewardAmount;
    }

    public int an() {
        return this.skipTextSize;
    }

    public int ao() {
        return this.skipTextHeight;
    }

    public int ap() {
        return this.splashType;
    }

    public int aq() {
        return this.requestType;
    }

    public String ar() {
        return this.fileCachePriority;
    }

    public String as() {
        return this.realAppPkgName;
    }

    public int at() {
        return this.useGaussianBlur;
    }

    public String au() {
        return this.isAdContainerSizeMatched;
    }

    public String av() {
        return this.appLanguage;
    }

    public String aw() {
        return this.appCountry;
    }

    public List<XRInfo> ax() {
        return this.xRInfoList;
    }

    public boolean ay() {
        return this.isSpare;
    }

    public int az() {
        return this.splashSkipBtnDelayTime;
    }

    public String b() {
        return this.skipText_;
    }

    public String b(Context context) {
        EncryptionField<String> encryptionField = this.paramFromServer;
        if (encryptionField != null) {
            return encryptionField.a(context);
        }
        return null;
    }

    public void b(int i10) {
        this.splashPreContentFlag_ = i10;
    }

    public void b(long j) {
        this.endTime_ = j;
    }

    public void b(EncryptionField<List<Monitor>> encryptionField) {
        this.monitors = encryptionField;
    }

    public void b(String str) {
        this.metaData_ = str;
    }

    public void b(List<String> list) {
        this.keyWordsType = list;
    }

    public void b(boolean z10) {
        this.enablePermissionView = z10;
    }

    public String ba() {
        return this.hwChannelId;
    }

    public List<AdvertiserInfo> bb() {
        return this.compliance;
    }

    public String bc() {
        return this.wechatAppLink;
    }

    public String bd() {
        return this.wechatAppId;
    }

    public boolean be() {
        return !TextUtils.isEmpty(this.wechatAppId);
    }

    public DefaultTemplate bf() {
        return this.defaultTemplate;
    }

    public int bg() {
        return this.recallSource;
    }

    public String bh() {
        return this.ctrlExt;
    }

    public CtrlExt bi() {
        if (this.ctrlExtObj == null) {
            this.ctrlExtObj = (CtrlExt) bq.b(this.ctrlExt, CtrlExt.class, new Class[0]);
        }
        return this.ctrlExtObj;
    }

    public String bj() {
        return this.templateUrl;
    }

    public String bk() {
        return this.transparencyTplUrl;
    }

    public boolean bl() {
        return this.transparencySwitch == 1;
    }

    public String c() {
        return this.metaData_;
    }

    public List<Monitor> c(Context context) {
        EncryptionField<List<Monitor>> encryptionField = this.monitors;
        if (encryptionField != null) {
            return encryptionField.a(context);
        }
        return null;
    }

    public void c(int i10) {
        this.showAppLogoFlag_ = i10;
    }

    public void c(long j) {
        this.startTime_ = j;
    }

    public void c(EncryptionField<String> encryptionField) {
        this.landPageWhiteListStr = encryptionField;
    }

    public void c(String str) {
        this.showId = str;
    }

    public void c(List<Om> list) {
        this.om = list;
    }

    public void c(boolean z10) {
        this.enablePrivacyPolicyView = z10;
    }

    public MetaData d() {
        String str = this.metaData_;
        if (str == null) {
            return null;
        }
        return (MetaData) bq.b(str, MetaData.class, new Class[0]);
    }

    public String d(Context context) {
        EncryptionField<String> encryptionField = this.landPageWhiteListStr;
        if (encryptionField != null) {
            return encryptionField.a(context);
        }
        return null;
    }

    public void d(int i10) {
        this.filterduplicate = i10;
    }

    public void d(long j) {
        this.invalidtime_ = j;
    }

    public void d(EncryptionField<String> encryptionField) {
        this.jssdkAllowListStr = encryptionField;
    }

    public void d(String str) {
        this.slotId_ = str;
    }

    public void d(List<Monitor> list) {
        EncryptionField<List<Monitor>> encryptionField = new EncryptionField<>(List.class, Monitor.class);
        encryptionField.a(list);
        this.monitors = encryptionField;
    }

    public void d(boolean z10) {
        this.isSpare = z10;
    }

    public int e() {
        return this.splashPreContentFlag_;
    }

    public String e(Context context) {
        EncryptionField<String> encryptionField = this.jssdkAllowListStr;
        if (encryptionField != null) {
            return encryptionField.a(context);
        }
        return null;
    }

    public void e(int i10) {
        this.width_ = i10;
    }

    public void e(long j) {
        this.updateTime_ = j;
    }

    public void e(String str) {
        this.contentId_ = str;
    }

    public void e(List<Integer> list) {
        this.clickActionList = list;
    }

    public void e(boolean z10) {
        this.isInHmsTaskStack = z10;
    }

    public String f() {
        return this.showId;
    }

    public void f(int i10) {
        this.height_ = i10;
    }

    public void f(long j) {
        this.dispTime = j;
    }

    public void f(String str) {
        this.taskId_ = str;
    }

    public void f(List<TextState> list) {
        this.textStateList = list;
    }

    public void f(boolean z10) {
        this.isMobileDataNeedRemind = z10;
    }

    public String g() {
        return this.slotId_;
    }

    public void g(int i10) {
        this.displayCount_ = i10;
    }

    public void g(long j) {
        this.startShowTime = j;
    }

    public void g(String str) {
        this.fcCtrlDate_ = str;
    }

    public void g(List<String> list) {
        this.noReportEventList = list;
    }

    public void g(boolean z10) {
        this.isVastAd = z10 ? 1 : 0;
    }

    public String h() {
        return this.contentId_;
    }

    public void h(int i10) {
        this.interactiontype_ = i10;
    }

    public void h(String str) {
        this.displayDate_ = str;
    }

    public void h(List<XRInfo> list) {
        this.xRInfoList = list;
    }

    public void h(boolean z10) {
        this.transparencySwitch = z10 ? 1 : 0;
    }

    public String i() {
        return this.taskId_;
    }

    public void i(int i10) {
        this.priority_ = i10;
    }

    public void i(String str) {
        this.splashMediaPath = str;
    }

    public void i(List<ImpEX> list) {
        this.ext = list;
    }

    public int j() {
        return this.showAppLogoFlag_;
    }

    public void j(int i10) {
        this.creativeType_ = i10;
    }

    public void j(String str) {
        this.detailUrl_ = str;
    }

    public void j(List<ContentExt> list) {
        this.contentExts = list;
    }

    public long k() {
        return this.lastShowTime_;
    }

    public void k(int i10) {
        this.landingTitleFlag = i10;
    }

    public void k(String str) {
        if (this.paramFromServer == null) {
            this.paramFromServer = new EncryptionField<>(String.class);
        }
        this.paramFromServer.a(str);
    }

    public void k(List<FeedbackInfo> list) {
        this.feedbackInfoList = list;
    }

    public long l() {
        return this.endTime_;
    }

    public void l(int i10) {
        this.sequence = i10;
    }

    public void l(String str) {
        this.intentUri_ = str;
    }

    public void l(List<Asset> list) {
        this.assets = list;
    }

    public long m() {
        return this.startTime_;
    }

    public void m(int i10) {
        this.rewardAmount = i10;
    }

    public void m(String str) {
        this.skipTextPos = str;
    }

    public void m(List<AdvertiserInfo> list) {
        this.compliance = list;
    }

    public long n() {
        return this.invalidtime_;
    }

    public void n(int i10) {
        this.skipTextSize = i10;
    }

    public void n(String str) {
        this.logo2Text = str;
    }

    public int o() {
        return this.filterduplicate;
    }

    public void o(int i10) {
        this.skipTextHeight = i10;
    }

    public void o(String str) {
        this.logo2Pos = str;
    }

    public int p() {
        return this.width_;
    }

    public void p(int i10) {
        this.splashType = i10;
    }

    public void p(String str) {
        this.contentDownMethod = str;
    }

    public int q() {
        return this.height_;
    }

    public void q(int i10) {
        this.requestType = i10;
    }

    public void q(String str) {
        this.webConfig = str;
    }

    public long r() {
        return this.updateTime_;
    }

    public void r(int i10) {
        this.useGaussianBlur = i10;
    }

    public void r(String str) {
        this.ctrlSwitchs = str;
    }

    public String s() {
        return this.fcCtrlDate_;
    }

    public void s(int i10) {
        this.splashSkipBtnDelayTime = i10;
    }

    public void s(String str) {
        this.recordtaskinfo = str;
    }

    public int t() {
        return this.displayCount_;
    }

    public void t(int i10) {
        this.splashShowTime = i10;
    }

    public void t(String str) {
        this.uniqueId = str;
    }

    public String u() {
        return this.displayDate_;
    }

    public void u(int i10) {
        this.isPreload = i10;
    }

    public void u(String str) {
        if (this.landPageWhiteListStr == null) {
            this.landPageWhiteListStr = new EncryptionField<>(String.class);
        }
        this.landPageWhiteListStr.a(str);
    }

    public String v() {
        return this.splashMediaPath;
    }

    public void v(int i10) {
        this.apiVer = i10;
    }

    public void v(String str) {
        this.landingType = str;
    }

    public String w() {
        return this.detailUrl_;
    }

    public void w(int i10) {
        this.recallSource = i10;
    }

    public void w(String str) {
        this.privacyUrl = str;
    }

    public int x() {
        return this.interactiontype_;
    }

    public void x(String str) {
        this.appPkgName = str;
    }

    public int y() {
        return this.priority_;
    }

    public void y(String str) {
        this.whyThisAd = str;
    }

    public int z() {
        return this.creativeType_;
    }

    public void z(String str) {
        this.adChoiceUrl = str;
    }
}
