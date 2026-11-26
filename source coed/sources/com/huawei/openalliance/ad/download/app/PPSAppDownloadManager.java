package com.huawei.openalliance.ad.download.app;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import android.view.View;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.ch;
import com.huawei.hms.ads.dm;
import com.huawei.hms.ads.dn;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jg;
import com.huawei.hms.ads.jh;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.inter.data.t;
import com.huawei.openalliance.ad.inter.data.u;
import com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ai;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.PPSNativeView;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class PPSAppDownloadManager implements IAppDownloadManager {
    private String L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f13384a;
    private final dn B = new dm();
    private Map<String, Pair<String, Long>> C = new HashMap();
    private int S = 2;
    private Integer F = 6;
    g Code = g.I();

    @AllApi
    public PPSAppDownloadManager() {
    }

    private AppDownloadTask Code(com.huawei.openalliance.ad.inter.data.d dVar) {
        AppDownloadTask appDownloadTaskCode = new AppDownloadTask.a().Code(true).Code(dVar.w()).Code();
        if (appDownloadTaskCode != null) {
            appDownloadTaskCode.C(dVar.L());
            appDownloadTaskCode.Z(dVar.n());
            AdContentData adContentDataM = dVar.m();
            appDownloadTaskCode.Code(adContentDataM);
            if (adContentDataM != null) {
                appDownloadTaskCode.B(adContentDataM.v());
                appDownloadTaskCode.I(adContentDataM.F());
                appDownloadTaskCode.D(adContentDataM.K());
                appDownloadTaskCode.a(adContentDataM.aD());
                appDownloadTaskCode.C(adContentDataM.aE());
            }
        }
        return appDownloadTaskCode;
    }

    private String Code(String str) {
        if (TextUtils.isEmpty(str) || !this.C.containsKey(str) || this.C.get(str) == null) {
            return null;
        }
        return (String) this.C.get(str).first;
    }

    private void Code(Context context, AdContentData adContentData, AppInfo appInfo, String str) {
        if (adContentData != null) {
            jh.Code(context, adContentData, 0, 0, V(appInfo) ? "appminimarket" : "download", 6, str);
        }
    }

    private void Code(Context context, AdContentData adContentData, String str) {
        if (adContentData != null) {
            jh.Code(context, adContentData, 0, 0, "app", 6, str);
        }
    }

    public static void Code(Context context, final AppInfo appInfo) {
        if (appInfo == null) {
            ex.V("PPSAppDownloadManager", "appInfo is empty.");
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.2
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo.Code());
                    }
                }
            });
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.3
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo);
                    }
                }
            });
        }
    }

    private void Code(com.huawei.openalliance.ad.inter.data.d dVar, AppDownloadTask appDownloadTask) {
        RewardVerifyConfig rewardVerifyConfigJ = dVar.J();
        if (rewardVerifyConfigJ != null) {
            appDownloadTask.S(rewardVerifyConfigJ.getData());
            appDownloadTask.F(rewardVerifyConfigJ.getUserId());
            AdContentData adContentDataF = appDownloadTask.f();
            if (adContentDataF != null) {
                adContentDataF.q(rewardVerifyConfigJ.getData());
                adContentDataF.r(rewardVerifyConfigJ.getUserId());
            }
        }
        if (dVar.m() != null) {
            AdContentData adContentDataM = dVar.m();
            if (!TextUtils.isEmpty(adContentDataM.D())) {
                appDownloadTask.Z(adContentDataM.D());
            }
            if (!TextUtils.isEmpty(adContentDataM.aD())) {
                appDownloadTask.a(adContentDataM.aD());
            }
            if (adContentDataM.aE() >= 0) {
                appDownloadTask.C(adContentDataM.aE());
            }
        }
        appDownloadTask.C(dVar.L());
        appDownloadTask.Code(this.F);
        appDownloadTask.V(this.F);
        appDownloadTask.I(Integer.valueOf(this.S));
    }

    private void Code(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        ex.Code("PPSAppDownloadManager", "update uniqueIdMap, pkg: %s, uniqueId: %s", str, str2);
        this.C.put(str, new Pair<>(str2, Long.valueOf(w.Code())));
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.5
            @Override // java.lang.Runnable
            public void run() {
                PPSAppDownloadManager.this.V();
            }
        });
    }

    private boolean Code() {
        return this.F.intValue() == 14;
    }

    private boolean Code(AppInfo appInfo) {
        if (appInfo == null) {
            return false;
        }
        return appInfo.u();
    }

    private boolean D(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        AppInfo appInfoW;
        if (this.F.intValue() != 14 || context == null || dVar == null || (appInfoW = dVar.w()) == null || !"21".equals(appInfoW.Q())) {
            return false;
        }
        return new com.huawei.openalliance.ad.uriaction.j(context, dVar.m(), true, dVar instanceof com.huawei.openalliance.ad.inter.data.m ? ((com.huawei.openalliance.ad.inter.data.m) dVar).ak() : null).Code();
    }

    private boolean I(AppInfo appInfo) {
        String str;
        if (appInfo == null) {
            str = " download app info is empty";
        } else if (TextUtils.isEmpty(appInfo.Code())) {
            str = "app packageName is empty";
        } else if (!Code(appInfo) && !ch.Code(appInfo) && (TextUtils.isEmpty(appInfo.Z()) || Z(appInfo) || appInfo.B() <= 0)) {
            str = " download app info is invalid";
        } else {
            if (this.Code != null) {
                return true;
            }
            str = " download manager is not init";
        }
        ex.V("PPSAppDownloadManager", str);
        return false;
    }

    private boolean I(com.huawei.openalliance.ad.inter.data.d dVar) {
        return (dVar instanceof com.huawei.openalliance.ad.inter.data.m) || (dVar instanceof t);
    }

    private int L(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (b(context, dVar)) {
            ex.V("PPSAppDownloadManager", "do app click action.");
            return 0;
        }
        AppInfo appInfoW = dVar.w();
        AppDownloadTask appDownloadTaskCode = this.Code.Code(appInfoW);
        if (appDownloadTaskCode == null) {
            AppDownloadTask appDownloadTaskCode2 = Code(dVar);
            if (appDownloadTaskCode2 == null) {
                ex.V("PPSAppDownloadManager", "failed when create task");
                return -1;
            }
            if (appInfoW != null) {
                Code(appInfoW.Code(), appInfoW.e());
            }
            Code(dVar, appDownloadTaskCode2);
            if (!Code()) {
                V(context, null, dVar);
                Code(context, dVar.m(), appInfoW, com.huawei.openalliance.ad.utils.b.Code(context));
            }
            this.Code.Code(appDownloadTaskCode2);
        } else {
            V(dVar, appDownloadTaskCode);
            Code(dVar, appDownloadTaskCode);
            this.Code.I(appDownloadTaskCode);
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        if (ai.Code(this.C)) {
            return;
        }
        ex.Code("PPSAppDownloadManager", "clean invalid uniqueId");
        try {
            Set<Map.Entry<String, Pair<String, Long>>> setEntrySet = this.C.entrySet();
            if (setEntrySet == null) {
                return;
            }
            for (Map.Entry<String, Pair<String, Long>> entry : setEntrySet) {
                if (entry != null && entry.getValue() != null && entry.getValue().second != null && w.Code() - ((Long) entry.getValue().second).longValue() > 86400000) {
                    this.C.remove(entry.getKey());
                }
            }
        } catch (Throwable th2) {
            ex.I("PPSAppDownloadManager", "clear uniqueIdMap ex: %s", th2.getClass().getSimpleName());
        }
    }

    private void V(Context context, View view, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (view != null && (view instanceof PPSNativeView)) {
            ((PPSNativeView) view).Code((Integer) 6, true);
            return;
        }
        if (dVar != null) {
            String strF = dVar instanceof t ? ((t) dVar).m().F() : null;
            if (strF == null || !strF.equals(this.L)) {
                this.L = strF;
                jg.a aVar = new jg.a();
                aVar.V(Long.valueOf(w.Code())).Code(Long.valueOf(dVar.s())).Code(Integer.valueOf(dVar.t())).V((Integer) 6).Code(com.huawei.openalliance.ad.utils.b.Code(context));
                jh.Code(context, dVar.m(), aVar.Code());
            }
        }
    }

    public static void V(Context context, final AppInfo appInfo) {
        if (appInfo == null) {
            ex.V("PPSAppDownloadManager", "appInfo is empty.");
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.4
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.V(appInfo);
                    }
                }
            });
        }
    }

    private void V(com.huawei.openalliance.ad.inter.data.d dVar, AppDownloadTask appDownloadTask) {
        AdContentData adContentDataM = dVar.m();
        if (adContentDataM != null) {
            appDownloadTask.I(adContentDataM.F());
        }
    }

    private boolean V(AppInfo appInfo) {
        if (appInfo == null) {
            return false;
        }
        String strX = appInfo.x();
        return (TextUtils.isEmpty(strX) || TextUtils.isEmpty(appInfo.Code()) || !strX.equals("6")) ? false : true;
    }

    private boolean V(com.huawei.openalliance.ad.inter.data.d dVar) {
        return I(dVar) && I(dVar.w());
    }

    private boolean Z(AppInfo appInfo) {
        if (appInfo == null) {
            return true;
        }
        return appInfo.S() && TextUtils.isEmpty(appInfo.C());
    }

    private boolean a(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        String str;
        if (dVar == null || dVar.w() == null) {
            str = "param is empty";
        } else {
            AppInfo appInfoW = dVar.w();
            if (com.huawei.openalliance.ad.utils.f.Code(context, appInfoW.Code()) || !com.huawei.openalliance.ad.utils.f.Code()) {
                String strCode = Code(appInfoW.Code());
                if (!TextUtils.isEmpty(strCode)) {
                    appInfoW.V(strCode);
                }
                if (com.huawei.openalliance.ad.utils.f.Code(context, appInfoW.Code(), appInfoW.D())) {
                    Code(context, appInfoW);
                    jh.Code(context, dVar.m(), "intentSuccess", (Integer) 1, (Integer) null);
                    if (!Code()) {
                        V(context, null, dVar);
                        Code(context, dVar.m(), com.huawei.openalliance.ad.utils.b.Code(context));
                    }
                    return true;
                }
                ex.V("PPSAppDownloadManager", "handleClick, openAppIntent failed");
                jh.Code(context, dVar.m(), "intentFail", (Integer) 1, (Integer) 2);
                if (com.huawei.openalliance.ad.utils.f.I(context, appInfoW.Code())) {
                    Code(context, appInfoW);
                    jh.Code(context, dVar.m(), (Integer) 6);
                    if (!Code()) {
                        V(context, null, dVar);
                        Code(context, dVar.m(), com.huawei.openalliance.ad.utils.b.Code(context));
                    }
                    return true;
                }
                str = "handleClick, openAppMainPage failed";
            } else {
                str = "app not installed, need download";
            }
        }
        ex.V("PPSAppDownloadManager", str);
        return false;
    }

    private boolean b(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        AppInfo appInfoW;
        boolean z10 = dVar instanceof t;
        if (!this.f13384a || !z10 || (appInfoW = dVar.w()) == null || ad.Code(appInfoW.z()) || !com.huawei.openalliance.ad.uriaction.d.Code(context, dVar.m(), Code(dVar.m()), appInfoW.z()).Code()) {
            return false;
        }
        V(context, null, dVar);
        Code(context, dVar.m(), com.huawei.openalliance.ad.utils.b.Code(context));
        return true;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public int B(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (D(context, dVar)) {
            ex.V("PPSAppDownloadManager", "open landing page action");
            return -4;
        }
        if (V(context, dVar) != null) {
            ex.V("PPSAppDownloadManager", "ad is invalid ad when pause");
            return -1;
        }
        if (!this.B.Code(context, dVar, false)) {
            ex.V("PPSAppDownloadManager", "pauseDownload has not permission, please add white list");
            return -2;
        }
        AppDownloadTask appDownloadTaskCode = this.Code.Code(dVar.w());
        if (appDownloadTaskCode == null) {
            return 1;
        }
        V(dVar, appDownloadTaskCode);
        Code(dVar, appDownloadTaskCode);
        this.Code.V(appDownloadTaskCode);
        return 1;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public void C(final Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (V(context, dVar) != null) {
            ex.V("PPSAppDownloadManager", "ad is invalid ad when cancel");
            return;
        }
        if (!this.B.Code(context, dVar, false)) {
            ex.V("PPSAppDownloadManager", "cancelDownload has not permission, please add white list");
            return;
        }
        final AppInfo appInfoW = dVar.w();
        AppDownloadTask appDownloadTaskCode = this.Code.Code(appInfoW);
        if (appDownloadTaskCode != null) {
            V(dVar, appDownloadTaskCode);
            Code(dVar, appDownloadTaskCode);
            this.Code.Code(appInfoW, new g.a() { // from class: com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.1
                @Override // com.huawei.openalliance.ad.download.app.g.a
                public void Code(boolean z10) {
                    if (z10 && PPSAppDownloadManager.this.F != null && PPSAppDownloadManager.this.F.intValue() == 14) {
                        PPSAppDownloadManager.V(context, appInfoW);
                    }
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public int Code(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (dVar == null) {
            ex.V("PPSAppDownloadManager", "ad is empty");
            return -1;
        }
        if (!I(dVar.w())) {
            return -1;
        }
        if (a(context, dVar)) {
            ex.V("PPSAppDownloadManager", "app is installed, open it.");
            return 0;
        }
        if (D(context, dVar)) {
            ex.V("PPSAppDownloadManager", "open landing page action");
            return -4;
        }
        Integer numV = V(context, dVar);
        if (numV != null) {
            return numV.intValue();
        }
        if (this.B.Code(context, dVar, true)) {
            return L(context, dVar);
        }
        ex.V("PPSAppDownloadManager", "download has not permission, please add white list");
        return -2;
    }

    public Map<String, String> Code(AdContentData adContentData) {
        HashMap map = new HashMap();
        if (adContentData != null) {
            MetaData metaDataS = adContentData.S();
            map.put("appId", metaDataS == null ? "" : metaDataS.a());
            map.put("thirdId", metaDataS != null ? metaDataS.L() : "");
            if (adContentData.s() != null) {
                u uVar = new u(adContentData.s());
                map.put("linked_custom_show_id", adContentData.F());
                int iL = uVar.L();
                ex.V("PPSAppDownloadManager", "buildLinkedAdConfig, set progress from native view " + iL);
                map.put("linked_custom_linked_video_mode", String.valueOf(adContentData.H()));
                map.put("linked_custom_return_ad_direct", adContentData.G() ? "true" : "false");
                map.put("linked_custom_mute_state", uVar.a());
                map.put("linked_custom_video_progress", String.valueOf(iL));
            }
        }
        return map;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public void Code(Integer num) {
        this.F = num;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public void Code(boolean z10) {
        this.f13384a = z10;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public int F(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        String str;
        if (dVar == null) {
            str = "ad is empty";
        } else if (V(dVar)) {
            AppDownloadTask appDownloadTaskCode = this.Code.Code(dVar.w());
            if (appDownloadTaskCode != null) {
                return appDownloadTaskCode.S();
            }
            str = "task is not exist.";
        } else {
            str = "ad is not native ad";
        }
        ex.V("PPSAppDownloadManager", str);
        return 0;
    }

    public Integer I(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        return (context == null || dVar == null) ? -1 : null;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public k S(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (dVar == null) {
            return k.DOWNLOAD;
        }
        if (!V(dVar)) {
            ex.V("PPSAppDownloadManager", "this ad is not a native ad");
            return k.DOWNLOAD;
        }
        AppInfo appInfoW = dVar.w();
        if (com.huawei.openalliance.ad.utils.f.Code(context, appInfoW.Code())) {
            ex.V("PPSAppDownloadManager", "app installed");
            return k.INSTALLED;
        }
        AppDownloadTask appDownloadTaskCode = this.Code.Code(appInfoW);
        if (appDownloadTaskCode == null) {
            return k.DOWNLOAD;
        }
        appDownloadTaskCode.C(dVar.L());
        return ch.Code(appDownloadTaskCode);
    }

    public Integer V(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        Integer numI = I(context, dVar);
        if (numI != null) {
            return numI;
        }
        return !V(dVar) ? -1 : null;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager
    public int Z(Context context, com.huawei.openalliance.ad.inter.data.d dVar) {
        if (D(context, dVar)) {
            ex.V("PPSAppDownloadManager", "open landing page action");
            return -4;
        }
        Integer numV = V(context, dVar);
        if (numV != null) {
            return numV.intValue();
        }
        if (!this.B.Code(context, dVar, true)) {
            ex.V("PPSAppDownloadManager", "resumeDownload has not permission, please add white list");
            return -2;
        }
        if (a(context, dVar)) {
            ex.V("PPSAppDownloadManager", "app is installed, open it.");
            return 0;
        }
        if (b(context, dVar)) {
            ex.V("PPSAppDownloadManager", "do app click action.");
            return 0;
        }
        AppDownloadTask appDownloadTaskCode = this.Code.Code(dVar.w());
        if (appDownloadTaskCode == null) {
            ex.V("PPSAppDownloadManager", "app download info is empty, must first invoke startDownload method");
            return -1;
        }
        V(dVar, appDownloadTaskCode);
        Code(dVar, appDownloadTaskCode);
        this.Code.I(appDownloadTaskCode);
        return 0;
    }
}
