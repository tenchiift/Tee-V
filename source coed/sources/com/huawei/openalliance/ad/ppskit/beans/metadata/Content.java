package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.annotations.f;
import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateV3;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class Content extends RspBean implements Comparable {
    private String adChoiceIcon;
    private String adChoiceUrl;
    private Integer apiVer;
    private List<Asset> assets;
    private List<Integer> clickActionList;
    private String compliance;
    private List<ContentExt> contentExts;
    private String contentid;

    @d(a = "taskinfo")
    private String contenttaskinfo;
    private int creativetype;
    private String ctrlExt;

    @f
    private CtrlExt ctrlExtObj;
    private String ctrlSwitchs;
    private DefaultTemplate defaultTemplate;

    @a
    private DeviceAiParam deviceAiParam;
    private long dispTime;
    private String dspExt;
    private long endtime;
    private List<ImpEX> ext;
    private List<Integer> filterList;
    private String harmonyDetailInfo;
    private String harmonyHwChannelId;
    private InteractCfg interactCfg;
    private int interactiontype;
    private String jssdkAllowList;
    private List<String> keyWords;
    private List<String> keyWordsType;
    private String landPageWhiteList;
    private int landingTitle;
    private String landpgDlInteractionCfg;
    private String logo2Pos;
    private String logo2Text;

    @a
    private String metaData;

    @f
    private MetaData metaDataObj;

    @a
    private List<Monitor> monitor;
    private List<NegativeFb> negativeFbs;

    @f
    private List<String> noReportEventList;

    @a
    private List<Om> om;

    @a
    private ParamFromServer paramfromserver;

    @d(a = "prio")
    private Integer priority;
    private String proDesc;
    private int recallSource;
    RewardItem rewardItem;
    private int sequence;
    private int showAppLogoFlag;
    private String showid;
    private Skip skip;
    private String skipText;
    private String skipTextPos;
    private int spare;
    private Integer splashShowTime;
    private Integer splashSkipBtnDelayTime;
    private long starttime;
    private String taskid;
    private TemplateV3 template;
    private boolean transparencySwitch;
    private String transparencyTplUrl;
    private int useGaussianBlur;
    private String webConfig;
    private String whyThisAd;

    public Content() {
        this.showAppLogoFlag = 1;
        this.starttime = -1L;
        this.interactiontype = 0;
        this.creativetype = 1;
        this.showid = "";
        this.skipTextPos = cz.f14672a;
        this.logo2Text = "";
        this.recallSource = 0;
        this.logo2Pos = cz.f14673b;
        this.transparencySwitch = false;
    }

    public Content(Precontent precontent) {
        this.showAppLogoFlag = 1;
        this.starttime = -1L;
        this.interactiontype = 0;
        this.creativetype = 1;
        this.showid = "";
        this.skipTextPos = cz.f14672a;
        this.logo2Text = "";
        this.recallSource = 0;
        this.logo2Pos = cz.f14673b;
        this.transparencySwitch = false;
        if (precontent != null) {
            this.contentid = precontent.b();
            this.creativetype = precontent.c();
            this.ctrlSwitchs = precontent.f();
            this.noReportEventList = precontent.g();
            MetaData metaData = new MetaData();
            metaData.b(precontent.d());
            metaData.a(precontent.e());
            metaData.d(precontent.h());
            metaData.e(precontent.j());
            this.metaData = bq.b(metaData);
            this.priority = precontent.i();
            this.apiVer = precontent.k();
            this.assets = precontent.l();
            this.template = precontent.m();
        }
    }

    public String A() {
        return this.contenttaskinfo;
    }

    public String B() {
        return this.landPageWhiteList;
    }

    public RewardItem C() {
        return this.rewardItem;
    }

    public String D() {
        return this.whyThisAd;
    }

    public String E() {
        return this.adChoiceUrl;
    }

    public String F() {
        return this.adChoiceIcon;
    }

    public Skip G() {
        return this.skip;
    }

    public Integer H() {
        return this.priority;
    }

    public int I() {
        return this.spare;
    }

    public Integer J() {
        return this.splashSkipBtnDelayTime;
    }

    public Integer K() {
        return this.splashShowTime;
    }

    public long L() {
        return this.dispTime;
    }

    public int M() {
        return this.useGaussianBlur;
    }

    public String N() {
        return this.proDesc;
    }

    public String O() {
        return this.jssdkAllowList;
    }

    public List<ImpEX> P() {
        return this.ext;
    }

    public List<ContentExt> Q() {
        return this.contentExts;
    }

    public String R() {
        return this.landpgDlInteractionCfg;
    }

    public String S() {
        return this.dspExt;
    }

    public InteractCfg T() {
        return this.interactCfg;
    }

    public List<NegativeFb> U() {
        return this.negativeFbs;
    }

    public Integer V() {
        return this.apiVer;
    }

    public List<Asset> W() {
        return this.assets;
    }

    public TemplateV3 X() {
        return this.template;
    }

    public String Y() {
        return this.harmonyDetailInfo;
    }

    public String Z() {
        return this.harmonyHwChannelId;
    }

    public List<Om> a() {
        return this.om;
    }

    public void a(int i10) {
        this.creativetype = i10;
    }

    public void a(long j) {
        this.endtime = j;
    }

    public void a(CtrlExt ctrlExt) {
        this.ctrlExtObj = ctrlExt;
    }

    public void a(DefaultTemplate defaultTemplate) {
        this.defaultTemplate = defaultTemplate;
    }

    public void a(DeviceAiParam deviceAiParam) {
        this.deviceAiParam = deviceAiParam;
    }

    public void a(InteractCfg interactCfg) {
        this.interactCfg = interactCfg;
    }

    public void a(ParamFromServer paramFromServer) {
        this.paramfromserver = paramFromServer;
    }

    public void a(RewardItem rewardItem) {
        this.rewardItem = rewardItem;
    }

    public void a(Skip skip) {
        this.skip = skip;
    }

    public void a(TemplateV3 templateV3) {
        this.template = templateV3;
    }

    public void a(Boolean bool) {
        this.transparencySwitch = bool.booleanValue();
    }

    public void a(Integer num) {
        this.priority = num;
    }

    public void a(String str) {
        this.skipText = str;
    }

    public void a(List<Om> list) {
        this.om = list;
    }

    public void a(List<AdTypeEvent> list, int i10) {
        List<String> listB;
        if (br.a(list)) {
            return;
        }
        for (AdTypeEvent adTypeEvent : list) {
            if (adTypeEvent != null && adTypeEvent.a() == i10 && (listB = adTypeEvent.b()) != null && listB.size() > 0) {
                ArrayList arrayList = new ArrayList();
                this.noReportEventList = arrayList;
                arrayList.addAll(listB);
            }
        }
    }

    public List<AdvertiserInfo> aa() {
        if (TextUtils.isEmpty(this.compliance)) {
            return null;
        }
        List<AdvertiserInfo> list = (List) bq.b(de.e(this.compliance), List.class, AdvertiserInfo.class);
        if (!br.a(list)) {
            Collections.sort(list);
        }
        return list;
    }

    public DefaultTemplate ab() {
        return this.defaultTemplate;
    }

    public int ac() {
        return this.recallSource;
    }

    public DeviceAiParam ad() {
        return this.deviceAiParam;
    }

    public String ae() {
        return this.ctrlExt;
    }

    public CtrlExt af() {
        if (this.ctrlExtObj == null) {
            this.ctrlExtObj = (CtrlExt) bq.b(this.ctrlExt, CtrlExt.class, new Class[0]);
        }
        return this.ctrlExtObj;
    }

    public String ag() {
        return this.transparencyTplUrl;
    }

    public Boolean ah() {
        return Boolean.valueOf(this.transparencySwitch);
    }

    public String b() {
        return this.skipText;
    }

    public void b(int i10) {
        this.showAppLogoFlag = i10;
    }

    public void b(long j) {
        this.starttime = j;
    }

    public void b(Integer num) {
        this.splashSkipBtnDelayTime = num;
    }

    public void b(String str) {
        this.metaData = str;
    }

    public void b(List<String> list) {
        this.keyWords = list;
    }

    public MetaData c() {
        if (this.metaDataObj == null) {
            this.metaDataObj = (MetaData) bq.b(this.metaData, MetaData.class, new Class[0]);
        }
        return this.metaDataObj;
    }

    public void c(int i10) {
        this.interactiontype = i10;
    }

    public void c(long j) {
        this.dispTime = j;
    }

    public void c(Integer num) {
        this.splashShowTime = num;
    }

    public void c(String str) {
        this.contentid = str;
    }

    public void c(List<String> list) {
        this.keyWordsType = list;
    }

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        if (!(obj instanceof Content)) {
            return -1;
        }
        Content content = (Content) obj;
        if (content.x() <= 0 || content.x() > x()) {
            return -1;
        }
        return content.x() == x() ? 0 : 1;
    }

    public String d() {
        return this.metaData;
    }

    public void d(int i10) {
        this.landingTitle = i10;
    }

    public void d(Integer num) {
        this.apiVer = num;
    }

    public void d(String str) {
        this.taskid = str;
    }

    public void d(List<Monitor> list) {
        this.monitor = list;
    }

    public int e() {
        return this.creativetype;
    }

    public void e(int i10) {
        this.sequence = i10;
    }

    public void e(String str) {
        this.showid = str;
    }

    public void e(List<Integer> list) {
        this.clickActionList = list;
    }

    public boolean equals(Object obj) {
        if (obj instanceof Content) {
            return this == obj || x() == ((Content) obj).x();
        }
        return false;
    }

    public String f() {
        return this.contentid;
    }

    public void f(int i10) {
        this.spare = i10;
    }

    public void f(String str) {
        this.logo2Text = str;
    }

    public void f(List<Integer> list) {
        this.filterList = list;
    }

    public String g() {
        return this.taskid;
    }

    public void g(int i10) {
        this.useGaussianBlur = i10;
    }

    public void g(String str) {
        this.skipTextPos = str;
    }

    public void g(List<String> list) {
        this.noReportEventList = list;
    }

    public int h() {
        return this.showAppLogoFlag;
    }

    public void h(int i10) {
        this.recallSource = i10;
    }

    public void h(String str) {
        this.logo2Pos = str;
    }

    public void h(List<ImpEX> list) {
        this.ext = list;
    }

    public int hashCode() {
        String str = this.contentid;
        return (str != null ? str.hashCode() : -1) & super.hashCode();
    }

    public long i() {
        return this.endtime;
    }

    public void i(String str) {
        this.webConfig = str;
    }

    public void i(List<ContentExt> list) {
        this.contentExts = list;
    }

    public long j() {
        return this.starttime;
    }

    public void j(String str) {
        this.ctrlSwitchs = str;
    }

    public void j(List<NegativeFb> list) {
        this.negativeFbs = list;
    }

    public int k() {
        return this.interactiontype;
    }

    public void k(String str) {
        this.contenttaskinfo = str;
    }

    public void k(List<Asset> list) {
        this.assets = list;
    }

    public String l() {
        return this.showid;
    }

    public void l(String str) {
        this.landPageWhiteList = str;
    }

    public ParamFromServer m() {
        return this.paramfromserver;
    }

    public void m(String str) {
        this.whyThisAd = str;
    }

    public List<String> n() {
        return this.keyWords;
    }

    public void n(String str) {
        this.adChoiceUrl = str;
    }

    public List<String> o() {
        return this.keyWordsType;
    }

    public void o(String str) {
        this.adChoiceIcon = str;
    }

    public List<Monitor> p() {
        return this.monitor;
    }

    public void p(String str) {
        this.proDesc = str;
    }

    public String q() {
        return this.logo2Text;
    }

    public void q(String str) {
        this.jssdkAllowList = str;
    }

    public int r() {
        return this.landingTitle;
    }

    public void r(String str) {
        this.landpgDlInteractionCfg = str;
    }

    public String s() {
        return this.skipTextPos;
    }

    public void s(String str) {
        this.dspExt = str;
    }

    public String t() {
        return this.logo2Pos;
    }

    public void t(String str) {
        this.harmonyDetailInfo = str;
    }

    public List<Integer> u() {
        return this.clickActionList;
    }

    public void u(String str) {
        this.harmonyHwChannelId = str;
    }

    public String v() {
        return this.webConfig;
    }

    public void v(String str) {
        this.compliance = str;
    }

    public String w() {
        return this.ctrlSwitchs;
    }

    public void w(String str) {
        this.ctrlExt = str;
    }

    public int x() {
        return this.sequence;
    }

    public void x(String str) {
        this.transparencyTplUrl = str;
    }

    public List<Integer> y() {
        return this.filterList;
    }

    public List<String> z() {
        return this.noReportEventList;
    }
}
