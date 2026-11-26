package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class MetaData extends RspBean {
    private String adSign;
    private List<AdSource> adSources;
    private ApkInfo apkInfo;
    private String appPromotionChannel;

    @a
    private String clickUrl;
    private String cta;
    private String description;
    private String dwnParameter;
    private List<ImageInfo> icon;
    private List<ImageInfo> imageInfo;
    private int insreTemplate;

    @a
    private String intent;
    private int isPreload;
    private String label;
    private String landingPageStyle;
    private String landingPageType;
    private String marketAppId;
    private MediaFile mediaFile;
    private List<MediaFile> mediaFiles;
    private String privacyUrl;
    private PromoteInfo promoteInfo;
    private String rewardCriterion;
    private List<String> schemeInfo;
    private String screenOrientation;
    private ShareInfo shareInfo;
    private Integer showAppElement;
    private String templateId;
    private List<TextState> textStateList;
    private ImageInfo thumbNail;
    private String title;
    private String vastInfo;
    private VideoInfo videoInfo;
    private long minEffectiveShowTime = 500;
    private int minEffectiveShowRatio = 50;
    private long duration = 0;
    private List<XRInfo> xRInfo = new ArrayList();

    public String A() {
        return this.landingPageStyle;
    }

    public String B() {
        return this.privacyUrl;
    }

    public List<XRInfo> C() {
        return this.xRInfo;
    }

    public List<String> D() {
        return this.schemeInfo;
    }

    public int E() {
        return this.insreTemplate;
    }

    public int F() {
        return this.isPreload;
    }

    public String G() {
        return this.dwnParameter;
    }

    public String H() {
        return this.vastInfo;
    }

    public List<AdSource> I() {
        return this.adSources;
    }

    public List<String> J() {
        ArrayList arrayList = new ArrayList();
        VideoInfo videoInfo = this.videoInfo;
        if (videoInfo != null) {
            arrayList.add(videoInfo.b());
        }
        return arrayList;
    }

    public List<String> K() {
        ArrayList arrayList = new ArrayList();
        if (!br.a(this.imageInfo)) {
            Iterator<ImageInfo> it = this.imageInfo.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().d());
            }
        }
        return arrayList;
    }

    public Integer L() {
        return this.showAppElement;
    }

    public String a() {
        return this.cta;
    }

    public void a(int i10) {
        this.minEffectiveShowRatio = i10;
    }

    public void a(long j) {
        this.minEffectiveShowTime = j;
    }

    public void a(ApkInfo apkInfo) {
        this.apkInfo = apkInfo;
    }

    public void a(ImageInfo imageInfo) {
        this.thumbNail = imageInfo;
    }

    public void a(MediaFile mediaFile) {
        this.mediaFile = mediaFile;
    }

    public void a(PromoteInfo promoteInfo) {
        this.promoteInfo = promoteInfo;
    }

    public void a(ShareInfo shareInfo) {
        this.shareInfo = shareInfo;
    }

    public void a(VideoInfo videoInfo) {
        this.videoInfo = videoInfo;
    }

    public void a(Integer num) {
        this.showAppElement = num;
    }

    public void a(String str) {
        this.cta = str;
    }

    public void a(List<ImageInfo> list) {
        this.icon = list;
    }

    public VideoInfo b() {
        return this.videoInfo;
    }

    public void b(int i10) {
        this.insreTemplate = i10;
    }

    public void b(long j) {
        this.duration = j;
    }

    public void b(String str) {
        this.title = str;
    }

    public void b(List<ImageInfo> list) {
        this.imageInfo = list;
    }

    public String c() {
        return this.title;
    }

    public void c(int i10) {
        this.isPreload = i10;
    }

    public void c(String str) {
        this.description = str;
    }

    public void c(List<TextState> list) {
        this.textStateList = list;
    }

    public String d() {
        return this.description;
    }

    public void d(String str) {
        this.clickUrl = str;
    }

    public void d(List<MediaFile> list) {
        this.mediaFiles = list;
    }

    public List<ImageInfo> e() {
        return this.icon;
    }

    public void e(String str) {
        this.label = str;
    }

    public void e(List<XRInfo> list) {
        this.xRInfo = list;
    }

    public String f() {
        return this.clickUrl;
    }

    public void f(String str) {
        this.appPromotionChannel = str;
    }

    public void f(List<String> list) {
        this.schemeInfo = list;
    }

    public long g() {
        return this.minEffectiveShowTime;
    }

    public void g(String str) {
        this.marketAppId = str;
    }

    public void g(List<AdSource> list) {
        this.adSources = list;
    }

    public int h() {
        return this.minEffectiveShowRatio;
    }

    public void h(String str) {
        this.intent = str;
    }

    public String i() {
        return this.label;
    }

    public void i(String str) {
        this.adSign = str;
    }

    public String j() {
        return this.appPromotionChannel;
    }

    public void j(String str) {
        this.templateId = str;
    }

    public String k() {
        return this.marketAppId;
    }

    public void k(String str) {
        this.rewardCriterion = str;
    }

    public String l() {
        return this.intent;
    }

    public void l(String str) {
        this.screenOrientation = str;
    }

    public List<ImageInfo> m() {
        return this.imageInfo;
    }

    public void m(String str) {
        this.landingPageType = str;
    }

    public ImageInfo n() {
        return this.thumbNail;
    }

    public void n(String str) {
        this.landingPageStyle = str;
    }

    public ShareInfo o() {
        return this.shareInfo;
    }

    public void o(String str) {
        this.privacyUrl = str;
    }

    public ApkInfo p() {
        return this.apkInfo;
    }

    public void p(String str) {
        this.dwnParameter = str;
    }

    public PromoteInfo q() {
        return this.promoteInfo;
    }

    public void q(String str) {
        this.vastInfo = str;
    }

    public String r() {
        return this.adSign;
    }

    public MediaFile s() {
        return this.mediaFile;
    }

    public List<TextState> t() {
        return this.textStateList;
    }

    public String u() {
        return this.templateId;
    }

    public List<MediaFile> v() {
        return this.mediaFiles;
    }

    public long w() {
        return this.duration;
    }

    public String x() {
        return this.rewardCriterion;
    }

    public String y() {
        return this.screenOrientation;
    }

    public String z() {
        return this.landingPageType;
    }
}
