package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ApkInfo {
    private String actName;
    private String afDlBtnText;
    private long allAreaPopDelay;
    private String appDesc;
    private String appName;
    private int autoOpenAfterInstall;
    private List<Integer> btnClickActionList;
    private String channelInfo;
    private int checkSha256Flag;
    private String contentBtnAction;
    private String contiBtn;
    private String detailUrl;
    private String developerName;
    private String dlBtnText;
    private long fileSize;
    private String fullScrnNotifyText;

    @d(a = "hasper")
    private Integer hasPermission;

    @d(a = "appIcon")
    @a
    private String iconUrl;
    private String insActvNotifyBtnText;
    private InstallConfig installConfig;
    private String installPermiText;
    private String installPureModeText;
    private String intent;
    private String intentPackage;
    private String nextInstallWays;
    private int noAlertTime;
    private String packageName;
    private String permissionUrl;
    private List<Permission> permissions;
    private String pkgNameEncoded;
    private int popUpAfterInstallNew;
    private String popUpAfterInstallText;
    private int popUpStyle;
    private String priorInstallWay;
    private String pureModeText;
    private String realPkgName;
    private String reservedPkgName;

    @a
    private String secondUrl;
    private String sha256;
    private int trafficReminder;

    @a
    private String url;
    private String versionCode;
    private String versionName;
    private String permPromptForCard = "1";
    private String permPromptForLanding = "0";
    private int channelInfoSaveLimit = -2;
    private int popNotify = 1;
    private int fullScrnNotify = 0;
    private int insActvNotifyCfg = 1;
    private int appType = 1;

    public String A() {
        return this.afDlBtnText;
    }

    public void A(String str) {
        this.installPermiText = str;
    }

    public int B() {
        return this.popNotify;
    }

    public void B(String str) {
        this.pureModeText = str;
    }

    public int C() {
        return this.fullScrnNotify;
    }

    public void C(String str) {
        this.installPureModeText = str;
    }

    public String D() {
        return this.fullScrnNotifyText;
    }

    public void D(String str) {
        this.contiBtn = str;
    }

    public String E() {
        return this.insActvNotifyBtnText;
    }

    public void E(String str) {
        this.reservedPkgName = str;
    }

    public int F() {
        return this.insActvNotifyCfg;
    }

    public void F(String str) {
        this.realPkgName = str;
    }

    public Integer G() {
        return this.hasPermission;
    }

    public void G(String str) {
        this.contentBtnAction = str;
    }

    public String H() {
        return this.developerName;
    }

    public String I() {
        return this.pkgNameEncoded;
    }

    public String J() {
        return this.nextInstallWays;
    }

    public int K() {
        return this.checkSha256Flag;
    }

    public String L() {
        return this.actName;
    }

    public List<Integer> M() {
        return this.btnClickActionList;
    }

    public int N() {
        return this.appType;
    }

    public int O() {
        return this.autoOpenAfterInstall;
    }

    public long P() {
        return this.allAreaPopDelay;
    }

    public int Q() {
        return this.popUpStyle;
    }

    public String R() {
        return this.installPermiText;
    }

    public String S() {
        return this.pureModeText;
    }

    public String T() {
        return this.installPureModeText;
    }

    public String U() {
        return this.contiBtn;
    }

    public String V() {
        return this.reservedPkgName;
    }

    public String W() {
        return this.realPkgName;
    }

    public String X() {
        return TextUtils.isEmpty(this.contentBtnAction) ? this.priorInstallWay : this.contentBtnAction;
    }

    public String a() {
        return this.packageName;
    }

    public void a(int i10) {
        this.popUpAfterInstallNew = i10;
    }

    public void a(long j) {
        this.fileSize = j;
    }

    public void a(InstallConfig installConfig) {
        this.installConfig = installConfig;
    }

    public void a(Integer num) {
        this.hasPermission = num;
    }

    public void a(String str) {
        this.packageName = str;
    }

    public void a(List<Permission> list) {
        this.permissions = list;
    }

    public String b() {
        return this.versionCode;
    }

    public void b(int i10) {
        this.channelInfoSaveLimit = i10;
    }

    public void b(long j) {
        this.allAreaPopDelay = j;
    }

    public void b(String str) {
        this.versionCode = str;
    }

    public void b(List<Integer> list) {
        this.btnClickActionList = list;
    }

    public String c() {
        return this.versionName;
    }

    public void c(int i10) {
        this.noAlertTime = i10;
    }

    public void c(String str) {
        this.versionName = str;
    }

    public String d() {
        return this.url;
    }

    public void d(int i10) {
        this.trafficReminder = i10;
    }

    public void d(String str) {
        this.url = str;
    }

    public String e() {
        return this.permissionUrl;
    }

    public void e(int i10) {
        this.popNotify = i10;
    }

    public void e(String str) {
        this.permissionUrl = str;
    }

    public String f() {
        return this.detailUrl;
    }

    public void f(int i10) {
        this.fullScrnNotify = i10;
    }

    public void f(String str) {
        this.detailUrl = str;
    }

    public long g() {
        return this.fileSize;
    }

    public void g(int i10) {
        this.insActvNotifyCfg = i10;
    }

    public void g(String str) {
        this.sha256 = str;
    }

    public String h() {
        return this.sha256;
    }

    public void h(int i10) {
        this.checkSha256Flag = i10;
    }

    public void h(String str) {
        this.secondUrl = str;
    }

    public String i() {
        return this.secondUrl;
    }

    public void i(int i10) {
        this.appType = i10;
    }

    public void i(String str) {
        this.appName = str;
    }

    public String j() {
        return this.appName;
    }

    public void j(int i10) {
        this.autoOpenAfterInstall = i10;
    }

    public void j(String str) {
        this.priorInstallWay = str;
    }

    public List<Permission> k() {
        return this.permissions;
    }

    public void k(int i10) {
        this.popUpStyle = i10;
    }

    public void k(String str) {
        this.permPromptForCard = str;
    }

    public String l() {
        return this.priorInstallWay;
    }

    public void l(String str) {
        this.permPromptForLanding = str;
    }

    public InstallConfig m() {
        return this.installConfig;
    }

    public void m(String str) {
        this.popUpAfterInstallText = str;
    }

    public String n() {
        String str = this.permPromptForCard;
        return str == null ? "1" : str;
    }

    public void n(String str) {
        this.channelInfo = str;
    }

    public String o() {
        String str = this.permPromptForLanding;
        return str == null ? "0" : str;
    }

    public void o(String str) {
        this.iconUrl = str;
    }

    public int p() {
        return this.popUpAfterInstallNew;
    }

    public void p(String str) {
        this.appDesc = str;
    }

    public String q() {
        return this.popUpAfterInstallText;
    }

    public void q(String str) {
        this.intent = str;
    }

    public String r() {
        return this.channelInfo;
    }

    public void r(String str) {
        this.intentPackage = str;
    }

    public String s() {
        return this.iconUrl;
    }

    public void s(String str) {
        this.dlBtnText = str;
    }

    public int t() {
        return this.channelInfoSaveLimit;
    }

    public void t(String str) {
        this.afDlBtnText = str;
    }

    public String u() {
        return this.appDesc;
    }

    public void u(String str) {
        this.fullScrnNotifyText = str;
    }

    public int v() {
        return this.noAlertTime;
    }

    public void v(String str) {
        this.insActvNotifyBtnText = str;
    }

    public int w() {
        return this.trafficReminder;
    }

    public void w(String str) {
        this.developerName = str;
    }

    public String x() {
        return this.intent;
    }

    public void x(String str) {
        this.pkgNameEncoded = str;
    }

    public String y() {
        return this.intentPackage;
    }

    public void y(String str) {
        this.nextInstallWays = str;
    }

    public String z() {
        return this.dlBtnText;
    }

    public void z(String str) {
        this.actName = str;
    }
}
