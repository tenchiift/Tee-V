package com.huawei.openalliance.ad.ppskit.inter.data;

import android.content.Context;
import android.text.TextUtils;
import android.util.ArrayMap;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InstallConfig;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Permission;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.inter.listeners.h;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
@OuterVisible
public class AppInfo implements h, Serializable {
    private static final String TAG = "AppInfo";
    private static final long serialVersionUID = 30414300;
    private String actName;
    private String afDlBtnText;
    private long allAreaPopDelay;
    private String appCountry;
    private String appDesc;
    private String appDetailsUrl;
    private String appLanguage;
    private String appName;
    private int appType;
    private int autoOpenAfterInstall;
    private List<Integer> btnClickActionList;
    private String callerPkgName;
    private String callerSdkVersion;
    private String channelInfo;
    private int channelInfoSaveLimit;
    private boolean checkSha256;
    private String contentInstallBtnAction;
    private String contiBtn;
    private String curInstallWay;
    private String developerName;
    private String dlBtnText;
    private String downloadUrl;
    private long fileSize;
    private int fullScrnNotify;
    private String fullScrnNotifyText;
    private Integer hasPermissions;
    private String iconUrl;
    private String insActvNotifyBtnText;
    private int insActvNotifyCfg;
    private InstallConfig installConfig;
    private String installPermiText;
    private String installPureModeText;
    private String intent;
    private String intentPackage;
    private String intentUri;
    private String nextInstallWays;
    private int noAlertTime;
    private String packageName;
    private boolean permPromptForCard;
    private boolean permPromptForLanding;
    private String permissionUrl;
    private List<PermissionEntity> permissions;
    private int popNotify;
    private int popUpAfterInstallNew;
    private String popUpAfterInstallText;
    private int popUpStyle;
    private String priorInstallWay;
    private String privacyUrl;
    private String pureModeText;
    private String reservedPkgName;
    private String safeDownloadUrl;
    private String sha256;
    private int trafficReminder;
    private String uniqueId;
    private String versionCode;
    private String versionName;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.inter.data.AppInfo$3, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass3 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f16175a;

        static {
            int[] iArr = new int[AppStatus.values().length];
            f16175a = iArr;
            try {
                iArr[AppStatus.INSTALLED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f16175a[AppStatus.DOWNLOAD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @OuterVisible
    public AppInfo() {
        this.permPromptForCard = true;
        this.permPromptForLanding = false;
        this.popUpAfterInstallNew = 0;
        this.channelInfoSaveLimit = -2;
        this.insActvNotifyCfg = 1;
        this.appType = 1;
    }

    public AppInfo(ApkInfo apkInfo) {
        this.permPromptForCard = true;
        this.permPromptForLanding = false;
        this.popUpAfterInstallNew = 0;
        this.channelInfoSaveLimit = -2;
        this.insActvNotifyCfg = 1;
        this.appType = 1;
        if (apkInfo != null) {
            this.appName = de.e(apkInfo.j());
            this.iconUrl = apkInfo.s();
            this.packageName = apkInfo.a();
            this.versionCode = apkInfo.b();
            this.versionName = apkInfo.c();
            this.downloadUrl = apkInfo.d();
            this.permissionUrl = apkInfo.e();
            this.appDetailsUrl = apkInfo.f();
            this.fileSize = apkInfo.g();
            this.sha256 = apkInfo.h();
            this.checkSha256 = apkInfo.K() == 0;
            this.safeDownloadUrl = apkInfo.i();
            this.channelInfo = apkInfo.r();
            this.channelInfoSaveLimit = apkInfo.t();
            String strL = apkInfo.l();
            if (!TextUtils.isEmpty(strL)) {
                this.priorInstallWay = strL;
            }
            String strX = apkInfo.X();
            if (!TextUtils.isEmpty(strX)) {
                this.contentInstallBtnAction = strX;
            }
            this.installConfig = apkInfo.m();
            this.curInstallWay = this.priorInstallWay;
            this.permPromptForCard = "1".equals(apkInfo.n());
            this.permPromptForLanding = "1".equals(apkInfo.o());
            this.popUpAfterInstallNew = apkInfo.p();
            this.popUpAfterInstallText = apkInfo.q();
            this.dlBtnText = de.e(apkInfo.z());
            this.afDlBtnText = de.e(apkInfo.A());
            this.popNotify = apkInfo.B();
            this.fullScrnNotify = apkInfo.C();
            this.fullScrnNotifyText = de.e(apkInfo.D());
            this.insActvNotifyBtnText = de.e(apkInfo.E());
            this.insActvNotifyCfg = apkInfo.F();
            a(apkInfo.k());
            this.iconUrl = apkInfo.s();
            this.appDesc = de.e(apkInfo.u());
            this.developerName = de.e(apkInfo.H());
            this.noAlertTime = apkInfo.v() > 0 ? apkInfo.v() : 7;
            this.trafficReminder = apkInfo.w();
            this.intent = apkInfo.x();
            this.intentPackage = apkInfo.y();
            this.hasPermissions = apkInfo.G();
            this.nextInstallWays = apkInfo.J();
            this.actName = apkInfo.L();
            this.btnClickActionList = apkInfo.M();
            this.appType = apkInfo.N();
            this.autoOpenAfterInstall = apkInfo.O();
            this.allAreaPopDelay = apkInfo.P();
            this.popUpStyle = apkInfo.Q();
            this.installPermiText = de.e(apkInfo.R());
            this.pureModeText = de.e(apkInfo.S());
            this.installPureModeText = de.e(apkInfo.T());
            this.contiBtn = de.e(apkInfo.U());
            this.reservedPkgName = apkInfo.V();
        }
    }

    public String A() {
        return this.nextInstallWays;
    }

    public void A(String str) {
        this.callerSdkVersion = str;
    }

    public String B() {
        return this.actName;
    }

    public void B(String str) {
        this.appLanguage = str;
    }

    public List<Integer> C() {
        return this.btnClickActionList;
    }

    public void C(String str) {
        this.appCountry = str;
    }

    public int D() {
        return this.appType;
    }

    public void D(String str) {
        this.curInstallWay = str;
    }

    public int E() {
        return this.autoOpenAfterInstall;
    }

    public void E(String str) {
        this.nextInstallWays = str;
    }

    public long F() {
        return this.allAreaPopDelay;
    }

    public void F(String str) {
        this.actName = str;
    }

    public int G() {
        return this.popUpStyle;
    }

    public void G(String str) {
        this.installPermiText = str;
    }

    public String H() {
        return this.installPermiText;
    }

    public void H(String str) {
        this.pureModeText = str;
    }

    public String I() {
        return this.pureModeText;
    }

    public void I(String str) {
        this.installPureModeText = str;
    }

    public String J() {
        return this.installPureModeText;
    }

    public void J(String str) {
        this.contiBtn = str;
    }

    public String K() {
        return this.contiBtn;
    }

    public void K(String str) {
        this.reservedPkgName = str;
    }

    public String L() {
        return this.reservedPkgName;
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.h
    public String M() {
        return this.privacyUrl;
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.h
    public String N() {
        return this.permissionUrl;
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.h
    public String O() {
        return this.appDetailsUrl;
    }

    public String a() {
        return this.appDetailsUrl;
    }

    public void a(int i10) {
        this.popUpAfterInstallNew = i10;
    }

    public void a(long j) {
        this.fileSize = j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.h
    public void a(final Context context) {
        if (TextUtils.isEmpty(this.privacyUrl)) {
            lw.b(TAG, "load privacy link is empty.");
        } else {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.inter.data.AppInfo.1
                @Override // java.lang.Runnable
                public void run() {
                    ay.a(context, AppInfo.this.privacyUrl);
                }
            });
        }
    }

    public void a(InstallConfig installConfig) {
        this.installConfig = installConfig;
    }

    public void a(String str) {
        this.packageName = str;
    }

    public void a(List<Permission> list) {
        String simpleName;
        String str = "parsePermission Exception:";
        if (list == null || list.size() <= 0) {
            return;
        }
        try {
            ArrayMap arrayMap = new ArrayMap();
            for (Permission permission : list) {
                List arrayList = (List) arrayMap.get(permission.b());
                if (arrayList == null) {
                    arrayList = new ArrayList();
                    arrayMap.put(permission.b(), arrayList);
                }
                arrayList.add(new PermissionEntity(de.e(permission.a()), 1));
            }
            this.permissions = new ArrayList();
            for (Map.Entry entry : arrayMap.entrySet()) {
                this.permissions.add(new PermissionEntity(de.e((String) entry.getKey()), 0));
                this.permissions.addAll((Collection) entry.getValue());
            }
        } catch (RuntimeException e10) {
            simpleName = e10.getClass().getSimpleName();
            str = "parsePermission RuntimeException:";
            lw.d(TAG, str.concat(simpleName));
        } catch (Exception e11) {
            simpleName = e11.getClass().getSimpleName();
            lw.d(TAG, str.concat(simpleName));
        } catch (Throwable th2) {
            a9.b.f("parsePermission Exception:", TAG, th2);
        }
    }

    public void a(boolean z10) {
        this.permPromptForCard = z10;
    }

    public boolean a(Integer num) {
        if (TextUtils.isEmpty(this.packageName)) {
            return false;
        }
        if (num == null) {
            num = 5;
        }
        String strH = h(num.intValue());
        if (TextUtils.isEmpty(strH)) {
            return false;
        }
        return strH.equals("8") || strH.equals("6") || strH.equals("5");
    }

    public String b() {
        return this.privacyUrl;
    }

    public void b(int i10) {
        this.channelInfoSaveLimit = i10;
    }

    public void b(long j) {
        this.allAreaPopDelay = j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.h
    public void b(final Context context) {
        if (TextUtils.isEmpty(this.permissionUrl)) {
            lw.b(TAG, "load privacy link is empty.");
        } else {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.inter.data.AppInfo.2
                @Override // java.lang.Runnable
                public void run() {
                    ay.a(context, AppInfo.this.permissionUrl);
                }
            });
        }
    }

    public void b(String str) {
        this.versionCode = str;
    }

    public void b(List<PermissionEntity> list) {
        this.permissions = list;
    }

    public void b(boolean z10) {
        this.permPromptForLanding = z10;
    }

    public String c() {
        return TextUtils.isEmpty(this.priorInstallWay) ? "4" : this.priorInstallWay;
    }

    public void c(int i10) {
        this.noAlertTime = i10;
    }

    public void c(String str) {
        this.versionName = str;
    }

    public void c(List<Integer> list) {
        this.btnClickActionList = list;
    }

    public String d() {
        return TextUtils.isEmpty(this.contentInstallBtnAction) ? c() : this.contentInstallBtnAction;
    }

    public void d(int i10) {
        this.trafficReminder = i10;
    }

    public void d(String str) {
        this.iconUrl = str;
    }

    public InstallConfig e() {
        return this.installConfig;
    }

    public void e(int i10) {
        this.popNotify = i10;
    }

    public void e(String str) {
        this.downloadUrl = str;
    }

    public int f() {
        return this.popUpAfterInstallNew;
    }

    public void f(int i10) {
        this.fullScrnNotify = i10;
    }

    public void f(String str) {
        this.sha256 = str;
    }

    public String g() {
        return this.popUpAfterInstallText;
    }

    public void g(int i10) {
        this.insActvNotifyCfg = i10;
    }

    public void g(String str) {
        this.safeDownloadUrl = str;
    }

    @OuterVisible
    public String getAppDesc() {
        String str = this.appDesc;
        return str == null ? "" : str;
    }

    @OuterVisible
    public String getAppName() {
        String str = this.appName;
        return str == null ? "" : str;
    }

    @OuterVisible
    public String getCta(AppStatus appStatus) {
        int i10 = AnonymousClass3.f16175a[appStatus.ordinal()];
        if (i10 == 1) {
            return this.afDlBtnText;
        }
        if (i10 != 2) {
            return null;
        }
        return this.dlBtnText;
    }

    @OuterVisible
    public String getDeveloperName() {
        String str = this.developerName;
        return str == null ? "" : str;
    }

    @OuterVisible
    public String getDownloadUrl() {
        return this.downloadUrl;
    }

    @OuterVisible
    public long getFileSize() {
        return this.fileSize;
    }

    @OuterVisible
    public String getIconUrl() {
        return this.iconUrl;
    }

    @OuterVisible
    public String getIntentUri() {
        return this.intentUri;
    }

    @OuterVisible
    public String getPackageName() {
        return this.packageName;
    }

    @OuterVisible
    public List<PermissionEntity> getPermissions() {
        return this.permissions;
    }

    @OuterVisible
    public String getSafeDownloadUrl() {
        return this.safeDownloadUrl;
    }

    @OuterVisible
    public String getSha256() {
        return this.sha256;
    }

    @OuterVisible
    public String getUniqueId() {
        return this.uniqueId;
    }

    @OuterVisible
    public String getVersionCode() {
        return this.versionCode;
    }

    @OuterVisible
    public String getVersionName() {
        String str = this.versionName;
        return str == null ? "" : str;
    }

    public String h() {
        return this.channelInfo;
    }

    public String h(int i10) {
        if (1 == i10 || 14 == i10) {
            return d();
        }
        String strZ = z();
        return !TextUtils.isEmpty(strZ) ? strZ : c();
    }

    public void h(String str) {
        this.permissionUrl = str;
    }

    public int i() {
        return this.channelInfoSaveLimit;
    }

    public void i(int i10) {
        this.appType = i10;
    }

    public void i(String str) {
        this.appDetailsUrl = str;
    }

    @OuterVisible
    public boolean isCheckSha256() {
        return this.checkSha256;
    }

    @OuterVisible
    public boolean isPermPromptForCard() {
        return this.permPromptForCard;
    }

    @OuterVisible
    public boolean isPermPromptForLanding() {
        return this.permPromptForLanding;
    }

    public int j() {
        return this.noAlertTime;
    }

    public void j(int i10) {
        this.autoOpenAfterInstall = i10;
    }

    public void j(String str) {
        this.privacyUrl = str;
    }

    public int k() {
        return this.trafficReminder;
    }

    public void k(int i10) {
        this.popUpStyle = i10;
    }

    public void k(String str) {
        this.intentUri = str;
    }

    public String l() {
        return this.intent;
    }

    public void l(String str) {
        this.appName = str;
    }

    public String m() {
        return this.intentPackage;
    }

    public void m(String str) {
        this.appDesc = str;
    }

    public String n() {
        return this.dlBtnText;
    }

    public void n(String str) {
        this.developerName = str;
    }

    public String o() {
        return this.afDlBtnText;
    }

    public void o(String str) {
        this.priorInstallWay = str;
    }

    public int p() {
        return this.popNotify;
    }

    public void p(String str) {
        this.contentInstallBtnAction = str;
    }

    public int q() {
        return this.fullScrnNotify;
    }

    public void q(String str) {
        this.popUpAfterInstallText = str;
    }

    public String r() {
        return this.fullScrnNotifyText;
    }

    public void r(String str) {
        this.channelInfo = str;
    }

    public String s() {
        return this.insActvNotifyBtnText;
    }

    public void s(String str) {
        this.uniqueId = str;
    }

    public int t() {
        return this.insActvNotifyCfg;
    }

    public void t(String str) {
        this.intent = str;
    }

    public void u(String str) {
        this.intentPackage = str;
    }

    public boolean u() {
        Integer num = this.hasPermissions;
        if (num != null) {
            return num.intValue() == 1;
        }
        return !br.a(this.permissions);
    }

    public String v() {
        return this.callerPkgName;
    }

    public void v(String str) {
        this.dlBtnText = str;
    }

    public String w() {
        return this.callerSdkVersion;
    }

    public void w(String str) {
        this.afDlBtnText = str;
    }

    public String x() {
        return this.appLanguage;
    }

    public void x(String str) {
        this.fullScrnNotifyText = str;
    }

    public String y() {
        return this.appCountry;
    }

    public void y(String str) {
        this.insActvNotifyBtnText = str;
    }

    public String z() {
        return this.curInstallWay;
    }

    public void z(String str) {
        this.callerPkgName = str;
    }
}
