package com.huawei.openalliance.ad.views;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Toast;
import androidx.appcompat.app.q;
import com.huawei.hms.ads.Cdo;
import com.huawei.hms.ads.ch;
import com.huawei.hms.ads.dk;
import com.huawei.hms.ads.dl;
import com.huawei.hms.ads.er;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jf;
import com.huawei.hms.ads.jh;
import com.huawei.hms.ads.js;
import com.huawei.hms.ads.jy;
import com.huawei.hms.ads.kn;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.metadata.TextState;
import com.huawei.openalliance.ad.download.DownloadTask;
import com.huawei.openalliance.ad.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.download.app.PPSAppDownloadManager;
import com.huawei.openalliance.ad.download.app.k;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.u;
import com.huawei.openalliance.ad.utils.w;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadButton extends AppDownBtnContainer implements js, com.huawei.openalliance.ad.download.g {
    private m B;
    private AppInfo C;
    private e D;
    private boolean F;
    private f L;
    private com.huawei.openalliance.ad.views.a S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private d f20381a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private k f20382b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private k f20383c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20384d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AdContentData f20385e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20386f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f20387g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f20388h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private List<TextState> f20389i;
    private jy j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final boolean f20390k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f20391l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f20392m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f20393n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private kn f20394o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f20395p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f20396q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private MaterialClickInfo f20397r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20398s;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.views.AppDownloadButton$4, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass4 {
        static final /* synthetic */ int[] Code;

        static {
            int[] iArr = new int[k.values().length];
            Code = iArr;
            try {
                iArr[k.DOWNLOAD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                Code[k.PAUSE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                Code[k.DOWNLOADING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                Code[k.INSTALLED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                Code[k.INSTALL.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                Code[k.INSTALLING.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    public interface a {
    }

    public static class b implements View.OnClickListener {
        private WeakReference<AppDownloadButton> Code;

        public b(AppDownloadButton appDownloadButton) {
            this.Code = new WeakReference<>(appDownloadButton);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ex.V("AppDownBtn", "on cancel btn click.");
            AppDownloadButton appDownloadButton = this.Code.get();
            if (appDownloadButton != null) {
                appDownloadButton.V();
            }
        }
    }

    public static class c implements com.huawei.openalliance.ad.download.app.g.a {
        private WeakReference<AppDownloadButton> Code;

        public c(AppDownloadButton appDownloadButton) {
            this.Code = new WeakReference<>(appDownloadButton);
        }

        @Override // com.huawei.openalliance.ad.download.app.g.a
        public void Code(boolean z10) {
            final AppDownloadButton appDownloadButton = this.Code.get();
            if (!z10 || appDownloadButton == null) {
                return;
            }
            ex.V("AppDownBtn", "cancelTask success");
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.c.1
                @Override // java.lang.Runnable
                public void run() {
                    PPSAppDownloadManager.V(appDownloadButton.getContext(), appDownloadButton.C);
                    if (appDownloadButton.D != null) {
                        appDownloadButton.D.Code(appDownloadButton.C);
                    }
                }
            });
        }
    }

    public interface d {
        CharSequence Code(CharSequence charSequence, k kVar);
    }

    public interface e {
        void Code(k kVar);

        void Code(AppInfo appInfo);
    }

    public interface f {
        boolean Code(AppInfo appInfo, long j);
    }

    public AppDownloadButton(Context context) {
        super(context);
        this.f20384d = -1;
        this.f20386f = true;
        this.f20387g = 1;
        this.f20388h = 2;
        this.f20390k = true;
        this.f20392m = true;
        this.f20393n = false;
        this.f20395p = true;
        this.f20396q = -1;
        this.f20398s = false;
        Code(context, (AttributeSet) null, -1, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20384d = -1;
        this.f20386f = true;
        this.f20387g = 1;
        this.f20388h = 2;
        this.f20390k = true;
        this.f20392m = true;
        this.f20393n = false;
        this.f20395p = true;
        this.f20396q = -1;
        this.f20398s = false;
        Code(context, attributeSet, -1, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20384d = -1;
        this.f20386f = true;
        this.f20387g = 1;
        this.f20388h = 2;
        this.f20390k = true;
        this.f20392m = true;
        this.f20393n = false;
        this.f20395p = true;
        this.f20396q = -1;
        this.f20398s = false;
        Code(context, attributeSet, i10, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f20384d = -1;
        this.f20386f = true;
        this.f20387g = 1;
        this.f20388h = 2;
        this.f20390k = true;
        this.f20392m = true;
        this.f20393n = false;
        this.f20395p = true;
        this.f20396q = -1;
        this.f20398s = false;
        Code(context, attributeSet, i10, i11);
    }

    private k Code(AppDownloadTask appDownloadTask, String str, boolean z10) {
        k kVar;
        int iB = appDownloadTask.B();
        ex.Code("AppDownBtn", "refreshStatus, dwnStatus:%s, pkg:%s", Integer.valueOf(iB), str);
        switch (iB) {
            case 0:
                int iD = appDownloadTask.D();
                int iS = appDownloadTask.S();
                this.f20384d = iS;
                return (iD != 0 || iS > 0) ? k.PAUSE : k.DOWNLOAD;
            case 1:
            case 2:
                kVar = k.DOWNLOADING;
                break;
            case 3:
                return k.INSTALL;
            case 4:
                int iS2 = appDownloadTask.S();
                this.f20384d = iS2;
                return iS2 > 0 ? k.PAUSE : k.DOWNLOAD;
            case 5:
                kVar = k.INSTALLING;
                break;
            case 6:
                if (z10) {
                    return k.INSTALLED;
                }
                k kVar2 = k.DOWNLOAD;
                ex.Code("AppDownBtn", " hasInstalled=%s", Boolean.valueOf(z10));
                com.huawei.openalliance.ad.download.app.g.I().I((DownloadTask) appDownloadTask);
                return kVar2;
            default:
                return k.DOWNLOAD;
        }
        this.f20384d = appDownloadTask.S();
        return kVar;
    }

    private String Code(int i10, k kVar) {
        String strZ = null;
        if (ad.Code(this.f20389i)) {
            return null;
        }
        int i11 = 1 == i10 ? 2 : 1;
        int iCode = TextState.Code(kVar);
        String strV = com.huawei.openalliance.ad.utils.d.V();
        String strZ2 = null;
        String strZ3 = null;
        for (TextState textState : this.f20389i) {
            if (textState != null && i11 == textState.Code()) {
                if (iCode == textState.V()) {
                    if (strV.equalsIgnoreCase(new Locale(textState.I()).getLanguage())) {
                        strZ = textState.Z();
                        break;
                    }
                    if (1 == textState.B()) {
                        strZ2 = textState.Z();
                    }
                }
                if (textState.V() == 0) {
                    strZ3 = textState.Z();
                }
            }
        }
        if (!TextUtils.isEmpty(strZ)) {
            strZ2 = strZ;
        }
        if (!TextUtils.isEmpty(strZ2)) {
            strZ3 = strZ2;
        }
        return ax.V(strZ3);
    }

    private String Code(Context context, k kVar) {
        if (context == null || kVar == null) {
            return "";
        }
        switch (AnonymousClass4.Code[kVar.ordinal()]) {
            case 1:
                return ch.Code(context, this.C);
            case 2:
                return context.getString(R.string.hiad_download_resume);
            case 3:
                return NumberFormat.getPercentInstance().format((this.f20384d * 1.0f) / 100.0f);
            case 4:
                return ch.Code(context, this.C, this.f20396q);
            case 5:
                return context.getString(R.string.hiad_download_install);
            case 6:
                return context.getString(R.string.hiad_download_installing);
            default:
                return null;
        }
    }

    private void Code(Context context) {
        Code(context, this.f20387g, k.INSTALLED);
    }

    private void Code(Context context, int i10, k kVar) {
        String strCode = Code(i10, kVar);
        if (TextUtils.isEmpty(strCode)) {
            Code((CharSequence) Code(context, kVar), true, kVar);
            return;
        }
        if (this.f20398s && i10 == 1 && kVar == k.DOWNLOADING) {
            double d10 = (this.f20384d * 1.0f) / 100.0f;
            StringBuilder sbD = q.d(strCode);
            sbD.append(NumberFormat.getPercentInstance().format(d10));
            strCode = sbD.toString();
        }
        Code((CharSequence) strCode, false, kVar);
    }

    private void Code(AppDownloadTask appDownloadTask, Context context) {
        if (appDownloadTask != null) {
            Code(context, this.f20387g, k.INSTALL);
        }
    }

    private void Code(com.huawei.openalliance.ad.download.app.g.a aVar) {
        com.huawei.openalliance.ad.download.app.g.I().Code(this.C, aVar);
        I();
        setOnNonWifiDownloadListener(null);
        setNeedShowConfirmDialog(true);
    }

    private void Code(k kVar) {
        com.huawei.openalliance.ad.views.a.C0185a c0185aCode = this.S.Code(getContext(), kVar);
        setTextColor(c0185aCode.V);
        setProgressDrawable(c0185aCode.Code);
        Code(getContext(), this.f20387g, kVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10) {
        ex.V("AppDownBtn", "processDownload, needShowPermissionDialog = %s", Boolean.valueOf(z10));
        if (!al.Z(getContext())) {
            Toast.makeText(getContext(), R.string.hiad_network_no_available, 0).show();
            return;
        }
        if (this.C.t() && this.f20386f && z10) {
            com.huawei.openalliance.ad.download.app.j.Code(getContext(), this.C, new com.huawei.openalliance.ad.download.app.j.a() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.7
                @Override // com.huawei.openalliance.ad.download.app.j.a
                public void Code() {
                    AppDownloadButton.this.setNeedShowConfirmDialog(false);
                    AppDownloadButton.this.Code(false);
                }
            });
            return;
        }
        if (al.I(getContext())) {
            B();
            return;
        }
        long leftSize = getLeftSize();
        f fVar = this.L;
        if (fVar == null) {
            Z();
        } else if (fVar.Code(this.C, leftSize)) {
            B();
        }
    }

    private boolean Code(Context context, String str) {
        boolean zCode = com.huawei.openalliance.ad.utils.f.Code(context, str, this.C.D());
        if (zCode) {
            PPSAppDownloadManager.Code(context, this.C);
            o();
            jh.Code(context, this.f20385e, "intentSuccess", (Integer) 1, (Integer) null);
            jh.Code(context, this.f20385e, 0, 0, "app", this.f20387g, this.f20397r, com.huawei.openalliance.ad.utils.b.Code(getContext()), bb.V((View) this));
            this.f20397r = null;
            p();
            return zCode;
        }
        ex.V("AppDownBtn", "handClick, openAppIntent fail");
        jh.Code(getContext(), this.f20385e, "intentFail", (Integer) 1, Integer.valueOf(com.huawei.openalliance.ad.utils.f.Code(context, str) ? 2 : 1));
        boolean zI = com.huawei.openalliance.ad.utils.f.I(context, str);
        if (!zI) {
            ex.V("AppDownBtn", "handClick, openAppMainPage fail");
            return zI;
        }
        o();
        jh.Code(context, this.B.m(), (Integer) 1);
        PPSAppDownloadManager.Code(context, this.C);
        jh.Code(context, this.f20385e, 0, 0, "app", this.f20387g, this.f20397r, com.huawei.openalliance.ad.utils.b.Code(getContext()), bb.V((View) this));
        this.f20397r = null;
        p();
        return zI;
    }

    private boolean D() {
        String str;
        if (d()) {
            str = "open harmony service";
        } else {
            if (this.f20382b == k.INSTALLED) {
                g();
                return true;
            }
            if (L()) {
                return a();
            }
            if (c()) {
                str = "open Ag detail";
            } else if (e()) {
                str = "open Ag mini detail";
            } else {
                if (!f()) {
                    return false;
                }
                str = "open Gp detail";
            }
        }
        ex.V("AppDownBtn", str);
        return true;
    }

    private boolean F() {
        AppInfo appInfo = this.C;
        if (appInfo == null) {
            return false;
        }
        String strX = appInfo.x();
        return (TextUtils.isEmpty(strX) || TextUtils.isEmpty(this.C.Code()) || !strX.equals("6")) ? false : true;
    }

    private void I(AppDownloadTask appDownloadTask) {
        if (ex.Code()) {
            k kVar = this.f20382b;
            k kVar2 = this.f20383c;
            AppInfo appInfo = this.C;
            ex.Code("AppDownBtn", "processStatus, status:%s, preStatus:%s, packageName:%s", kVar, kVar2, appInfo == null ? null : appInfo.Code());
        }
        if (F() && this.f20382b != k.INSTALLED) {
            Code(k.DOWNLOAD);
        }
        Context context = getContext();
        com.huawei.openalliance.ad.views.a.C0185a c0185aCode = this.S.Code(getContext(), this.f20382b);
        setTextColor(c0185aCode.V);
        if (this.f20395p) {
            int i10 = this.f20384d;
            Drawable drawable = c0185aCode.Code;
            if (i10 != -1) {
                Code(drawable, i10);
            } else {
                setProgressDrawable(drawable);
            }
        }
        V(this.f20382b);
        switch (AnonymousClass4.Code[this.f20382b.ordinal()]) {
            case 1:
                Code(context, this.f20387g, k.DOWNLOAD);
                break;
            case 2:
                Code(context, this.f20387g, k.PAUSE);
                setProgress(this.f20384d);
                break;
            case 3:
                Code(context, this.f20387g, k.DOWNLOADING);
                setProgress(this.f20384d);
                break;
            case 4:
                Code(context);
                break;
            case 5:
                Code(appDownloadTask, context);
                break;
            case 6:
                V(appDownloadTask, context);
                break;
        }
    }

    private boolean L() {
        AppInfo appInfo;
        if (this.f20387g != 1 || (appInfo = this.C) == null) {
            return false;
        }
        return "21".equalsIgnoreCase(appInfo.Q());
    }

    private void V(AppDownloadTask appDownloadTask, Context context) {
        if (appDownloadTask != null) {
            Code(context, this.f20387g, k.INSTALLING);
        }
    }

    private boolean V(Context context) {
        boolean zCode = new com.huawei.openalliance.ad.uriaction.g(context, this.f20385e).Code();
        if (zCode) {
            PPSAppDownloadManager.Code(context, this.C);
            o();
            jh.Code(context, this.f20385e, 0, 0, "harmonyApp", this.f20387g, this.f20397r, com.huawei.openalliance.ad.utils.b.Code(getContext()), bb.V((View) this));
            this.f20397r = null;
            p();
        }
        return zCode;
    }

    private void Z(AppDownloadTask appDownloadTask) {
        if (this.C == null || this.f20385e == null) {
            ex.I("AppDownBtn", "installApk, appinfo or content record is null");
        } else {
            com.huawei.openalliance.ad.download.app.g.I().Code(appDownloadTask);
        }
    }

    private boolean a() {
        if (this.f20385e == null) {
            return false;
        }
        m mVar = this.B;
        boolean zCode = new com.huawei.openalliance.ad.uriaction.j(getContext(), this.f20385e, true, mVar != null ? mVar.ak() : null).Code();
        if (zCode) {
            ex.V("AppDownBtn", "list page btn openLandingPage");
            V("web", this.f20387g);
        }
        return zCode;
    }

    private boolean b() {
        AppInfo appInfo = this.C;
        if (appInfo == null) {
            k();
            ex.V("AppDownBtn", "appInfo is empty");
            return false;
        }
        if (this.f20382b == k.INSTALLED || appInfo.u()) {
            return true;
        }
        String strX = this.C.x();
        if (!TextUtils.isEmpty(strX)) {
            if (strX.equals("7") && !TextUtils.isEmpty(this.C.j())) {
                return true;
            }
            if (strX.equals("9") && !TextUtils.isEmpty(this.C.Code()) && !TextUtils.isEmpty(this.C.y())) {
                return true;
            }
        }
        if (!TextUtils.isEmpty(this.C.Z())) {
            return true;
        }
        k();
        return false;
    }

    private boolean c() {
        String strX = this.C.x();
        if (TextUtils.isEmpty(strX) || TextUtils.isEmpty(this.C.j()) || !strX.equals("7")) {
            return false;
        }
        if (!new com.huawei.openalliance.ad.uriaction.b(getContext(), this.f20385e).Code()) {
            k();
            return false;
        }
        V("appmarket", this.f20387g);
        m();
        return true;
    }

    private boolean d() {
        if (!"9".equals(this.C.x()) || TextUtils.isEmpty(this.C.Code()) || TextUtils.isEmpty(this.C.y())) {
            return false;
        }
        com.huawei.openalliance.ad.uriaction.h hVar = new com.huawei.openalliance.ad.uriaction.h(getContext(), this.f20385e);
        if (!hVar.Code()) {
            k();
            return false;
        }
        V(hVar.I(), this.f20387g);
        m();
        return true;
    }

    private boolean e() {
        String strX = this.C.x();
        if (TextUtils.isEmpty(strX) || TextUtils.isEmpty(this.C.Code()) || !strX.equals("6")) {
            return false;
        }
        com.huawei.openalliance.ad.uriaction.m mVar = new com.huawei.openalliance.ad.uriaction.m(getContext(), this.f20385e);
        mVar.Code(this.f20387g);
        mVar.Code();
        V("appminimarket", this.f20387g);
        m();
        return true;
    }

    private boolean f() {
        List<Integer> listZ;
        if (this.C != null && w.B(getContext()) && (listZ = this.C.z()) != null && listZ.contains(14)) {
            er.Code(getContext()).Code();
            if (com.huawei.openalliance.ad.uriaction.d.Code(getContext(), this.f20385e, this.B.ak(), listZ).Code()) {
                V("web", this.f20387g);
                m();
                return true;
            }
            k();
        }
        return false;
    }

    private void g() {
        AppDownloadTask task;
        ex.Code("AppDownBtn", "doClickAction, status:" + this.f20382b);
        int i10 = AnonymousClass4.Code[this.f20382b.ordinal()];
        if (i10 == 1) {
            if (!com.huawei.openalliance.ad.utils.f.Code() && n()) {
                ex.V("AppDownBtn", "not allowed");
                return;
            } else {
                Code(true);
                V("download", this.f20387g);
                return;
            }
        }
        if (i10 == 2) {
            Code(false);
            return;
        }
        if (i10 == 3) {
            AppDownloadTask task2 = getTask();
            if (task2 != null) {
                com.huawei.openalliance.ad.download.app.g.I().V(task2);
                return;
            }
            return;
        }
        if (i10 == 4) {
            h();
        } else if (i10 == 5 && (task = getTask()) != null) {
            Z(task);
        }
    }

    private long getLeftSize() {
        if (this.C == null) {
            return 0L;
        }
        AppDownloadTask task = getTask();
        long jB = this.C.B();
        if (task != null) {
            long jB2 = this.C.B() - task.Z();
            if (jB2 > 0) {
                return jB2;
            }
        }
        return jB;
    }

    private AppDownloadTask getTask() {
        AdContentData adContentData;
        AppDownloadTask appDownloadTaskCode = com.huawei.openalliance.ad.download.app.g.I().Code(this.C);
        if (appDownloadTaskCode != null && (adContentData = this.f20385e) != null) {
            appDownloadTaskCode.Z(adContentData.D());
            appDownloadTaskCode.B(this.f20385e.v());
            appDownloadTaskCode.C(this.f20385e.L());
            appDownloadTaskCode.I(this.f20385e.F());
            appDownloadTaskCode.S(this.f20385e.as());
            appDownloadTaskCode.F(this.f20385e.at());
            appDownloadTaskCode.D(this.f20385e.K());
            appDownloadTaskCode.C(this.f20385e.aE());
            appDownloadTaskCode.a(this.f20385e.aD());
        }
        return appDownloadTaskCode;
    }

    private void h() {
        if (!j() || this.f20396q == 1) {
            n();
        } else {
            i();
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.6
                @Override // java.lang.Runnable
                public void run() {
                    AppDownloadButton.this.n();
                }
            }, 600L);
        }
    }

    private void i() {
        Context context = getContext();
        AppDownloadTask appDownloadTaskR = r();
        if (context == null || appDownloadTaskR == null) {
            return;
        }
        com.huawei.openalliance.ad.download.app.b.Code(context).Code(appDownloadTaskR);
    }

    private boolean j() {
        return jf.b(this.f20385e.u()) && ch.Code(this.C);
    }

    private void k() {
        kn knVar = this.f20394o;
        if (knVar != null) {
            knVar.Code(this);
        }
    }

    private void l() {
        kn knVar = this.f20394o;
        if (knVar != null) {
            knVar.V(this);
        }
    }

    private void m() {
        kn knVar = this.f20394o;
        if (knVar != null) {
            knVar.I(this);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean n() {
        if (this.f20385e == null) {
            return false;
        }
        Context context = getContext();
        String strCode = this.C.Code();
        boolean zV = u.Code(context, strCode) ? V(context) : false;
        return !zV ? Code(context, strCode) : zV;
    }

    private void o() {
        jy jyVar = this.j;
        if (jyVar != null) {
            jyVar.Code(2, true);
        }
    }

    private void p() {
        jy jyVar = this.j;
        if (jyVar != null) {
            jyVar.D();
        }
    }

    private boolean q() {
        AppInfo appInfo = this.C;
        return appInfo != null && appInfo.u() && com.huawei.openalliance.ad.utils.f.Z(getContext(), "com.huawei.appmarket") >= 100300300;
    }

    private AppDownloadTask r() {
        AppDownloadTask appDownloadTaskCode = new AppDownloadTask.a().Code(this.F).Code(this.C).Code();
        if (appDownloadTaskCode == null) {
            return null;
        }
        appDownloadTaskCode.Code(Integer.valueOf(this.f20387g));
        appDownloadTaskCode.I((Integer) 2);
        appDownloadTaskCode.Code(this.f20385e);
        AdContentData adContentData = this.f20385e;
        if (adContentData != null) {
            appDownloadTaskCode.B(adContentData.v());
            appDownloadTaskCode.Z(this.f20385e.D());
            appDownloadTaskCode.C(this.f20385e.L());
            appDownloadTaskCode.I(this.f20385e.F());
            appDownloadTaskCode.S(this.f20385e.as());
            appDownloadTaskCode.F(this.f20385e.at());
            appDownloadTaskCode.D(this.f20385e.K());
            appDownloadTaskCode.a(this.f20385e.aD());
            appDownloadTaskCode.C(this.f20385e.aE());
        }
        return appDownloadTaskCode;
    }

    public void B() {
        Context context = getContext();
        if (!(context instanceof Activity) || getStatus() != k.DOWNLOAD || !this.f20391l || !this.f20392m) {
            S();
            return;
        }
        dl dlVar = new dl(context);
        dlVar.Code(new dk.a() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.9
            @Override // com.huawei.hms.ads.dk.a
            public void Code(AppInfo appInfo) {
                AppDownloadButton.this.setNeedShowConfirmDialog(false);
                AppDownloadButton.this.S();
            }

            @Override // com.huawei.hms.ads.dk.a
            public void V(AppInfo appInfo) {
            }
        });
        this.f20393n = true;
        dlVar.Code(this.C, this.f20385e, getLeftSize());
    }

    @Override // com.huawei.hms.ads.js
    public void Code(long j) {
        AdContentData adContentData = this.f20385e;
        if (adContentData != null) {
            adContentData.Z(j);
        }
    }

    public void Code(Context context, AttributeSet attributeSet, int i10, int i11) {
        this.S = new com.huawei.openalliance.ad.views.a(context);
        super.setPadding(0, 0, 0, 0);
        setOnClickListener(this);
        setCancelBtnClickListener(new b(this));
    }

    @Override // com.huawei.openalliance.ad.download.g
    public void Code(AppDownloadTask appDownloadTask) {
        AppInfo appInfo = this.C;
        if (appInfo == null || !appInfo.Code().equals(appDownloadTask.F())) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.12
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.I();
                if (AppDownloadButton.this.D == null || AppDownloadButton.this.f20383c == AppDownloadButton.this.f20382b) {
                    return;
                }
                AppDownloadButton.this.D.Code(AppDownloadButton.this.f20382b);
            }
        });
    }

    public void Code(CharSequence charSequence, boolean z10, k kVar) {
        d dVar = this.f20381a;
        if (dVar == null || !z10) {
            super.setText(charSequence);
        } else {
            super.setText(dVar.Code(charSequence, kVar));
        }
    }

    @Override // com.huawei.openalliance.ad.download.g
    public void Code(String str) {
        if (ex.Code()) {
            AppInfo appInfo = this.C;
            ex.Code("AppDownBtn", "onStatusChanged, packageName:%s, packageName %s", str, appInfo == null ? null : appInfo.Code());
        }
        AppInfo appInfo2 = this.C;
        if (appInfo2 == null || !appInfo2.Code().equals(str)) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.11
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.I();
                if (AppDownloadButton.this.D == null || AppDownloadButton.this.f20383c == AppDownloadButton.this.f20382b) {
                    return;
                }
                AppDownloadButton.this.D.Code(AppDownloadButton.this.f20382b);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.download.f
    public void Code(String str, final int i10) {
        if (ex.Code()) {
            ex.Code("AppDownBtn", "status %s, packageName:%s", Integer.valueOf(i10), str);
        }
        if (ch.Code(this.C)) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.3
                @Override // java.lang.Runnable
                public void run() {
                    AppDownloadButton.this.f20396q = i10;
                    AppDownloadButton.this.I();
                }
            });
        }
    }

    @Override // com.huawei.hms.ads.js
    public boolean Code(com.huawei.openalliance.ad.inter.data.g gVar) {
        if (gVar == null) {
            setAppInfo(null);
            this.f20385e = null;
            this.B = null;
            return false;
        }
        if (gVar instanceof m) {
            this.B = (m) gVar;
        }
        try {
            this.f20387g = 1;
            this.f20385e = this.B.m();
            AppInfo appInfoW = gVar.w();
            setAppInfo(appInfoW);
            m mVar = this.B;
            if (mVar != null) {
                MetaData metaDataH_ = mVar.h_();
                if (metaDataH_ != null) {
                    this.f20389i = metaDataH_.h();
                }
                this.f20391l = jf.B(this.B.A());
            }
            if (appInfoW != null) {
                setShowPermissionDialog(appInfoW.c());
                return true;
            }
        } catch (RuntimeException | Exception unused) {
            ex.Z("AppDownBtn", "setNativeAd ex");
        }
        return false;
    }

    public k I() {
        k kVarCode = k.DOWNLOAD;
        AppInfo appInfo = this.C;
        AppDownloadTask task = null;
        String str = null;
        if (appInfo == null) {
            this.f20383c = this.f20382b;
            this.f20382b = kVarCode;
        } else {
            String strCode = appInfo.Code();
            if (com.huawei.openalliance.ad.utils.f.V(getContext(), this.C.Code()) != null) {
                kVarCode = k.INSTALLED;
            } else {
                task = getTask();
                if (task != null) {
                    kVarCode = Code(task, strCode, false);
                }
            }
            this.f20383c = this.f20382b;
            this.f20382b = kVarCode;
            I(task);
            str = strCode;
        }
        ex.Code("AppDownBtn", "refreshStatus, status:%s, pkg:%s", this.f20382b, str);
        return this.f20382b;
    }

    @Override // com.huawei.openalliance.ad.download.g
    public void I(String str) {
        V(str);
    }

    public void S() {
        if (ex.Code()) {
            ex.Code("AppDownBtn", "downloadApp, status:%s", this.f20382b);
        }
        k kVar = this.f20382b;
        if ((kVar == k.DOWNLOAD || kVar == k.PAUSE) && this.C != null) {
            AppDownloadTask task = getTask();
            if (task == null) {
                com.huawei.openalliance.ad.download.app.g.I().Code(r());
                return;
            }
            task.Code(Integer.valueOf(this.f20387g));
            task.I((Integer) 2);
            task.Code(this.F);
            com.huawei.openalliance.ad.download.app.g.I().I(task);
        }
    }

    public void V() {
        Code(new c(this));
    }

    @Override // com.huawei.openalliance.ad.download.g
    public void V(AppDownloadTask appDownloadTask) {
        StringBuilder sb2 = new StringBuilder("onStatusChanged, taskId:");
        sb2.append(appDownloadTask.F());
        sb2.append(", packageName");
        AppInfo appInfo = this.C;
        sb2.append(appInfo == null ? null : appInfo.Code());
        sb2.append(", status:");
        sb2.append(appDownloadTask.B());
        ex.V("AppDownBtn", sb2.toString());
        AppInfo appInfo2 = this.C;
        if (appInfo2 == null || !appInfo2.Code().equals(appDownloadTask.F())) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.10
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.I();
                if (AppDownloadButton.this.D != null) {
                    AppDownloadButton.this.D.Code(AppDownloadButton.this.f20382b);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.download.g
    public void V(String str) {
        AppInfo appInfo = this.C;
        if (appInfo == null || str == null || !str.equals(appInfo.Code())) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.2
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.I();
                if (AppDownloadButton.this.D != null) {
                    AppDownloadButton.this.D.Code(AppDownloadButton.this.f20382b);
                }
            }
        });
    }

    public void V(String str, int i10) {
        if (this.f20385e != null) {
            o();
            if (i10 == 1 || this.f20385e.Z() == 7 || this.f20385e.Z() == 12) {
                jh.Code(getContext(), this.f20385e, 0, 0, str, i10, this.f20397r, com.huawei.openalliance.ad.utils.b.Code(getContext()), bb.V((View) this));
                this.f20397r = null;
                p();
            }
        }
    }

    public void Z() {
        ex.Code("AppDownBtn", "downloadInMobileData");
        if (q()) {
            B();
            return;
        }
        ex.Code("AppDownBtn", "not useAgMobileDataTipsDialog");
        Cdo cdo = new Cdo(getContext());
        cdo.Code(new dk.a() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.8
            @Override // com.huawei.hms.ads.dk.a
            public void Code(AppInfo appInfo) {
                AppDownloadButton.this.setAllowedNonWifiNetwork(true);
                AppDownloadButton.this.setNeedShowConfirmDialog(false);
                AppDownloadButton.this.B();
            }

            @Override // com.huawei.hms.ads.dk.a
            public void V(AppInfo appInfo) {
            }
        });
        cdo.Code(this.C, this.f20385e, getLeftSize());
    }

    @Override // com.huawei.hms.ads.js
    public void Z(String str) {
        AdContentData adContentData = this.f20385e;
        if (adContentData != null) {
            adContentData.I(str);
        }
    }

    public void cancel() {
        Code((com.huawei.openalliance.ad.download.app.g.a) null);
    }

    public void continueDownload() {
        if (!b()) {
            ex.V("AppDownBtn", "click action invalid.");
            return;
        }
        l();
        if (D()) {
            return;
        }
        S();
    }

    public kn getClickActionListener() {
        return this.f20394o;
    }

    @Override // com.huawei.openalliance.ad.views.AppDownBtnContainer
    public k getStatus() {
        return this.f20382b;
    }

    public com.huawei.openalliance.ad.views.a getStyle() {
        return this.S;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            if (ex.Code()) {
                AppInfo appInfo = this.C;
                ex.Code("AppDownBtn", "attach, pkg:%s", appInfo == null ? null : appInfo.Code());
            } else {
                ex.V("AppDownBtn", "attach appinfo is " + ax.V(this.C));
            }
            com.huawei.openalliance.ad.download.app.g.I().Code(this.C, this);
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.1
                @Override // java.lang.Runnable
                public void run() {
                    AppDownloadButton.this.I();
                }
            });
        } catch (RuntimeException | Exception unused) {
            ex.I("AppDownBtn", "attach ex");
        }
    }

    @Override // com.huawei.openalliance.ad.views.AppDownBtnContainer, android.view.View.OnClickListener
    public void onClick(View view) {
        String str;
        ex.V("AppDownBtn", "onClick");
        if (Code()) {
            str = "fast click";
        } else {
            if (b()) {
                l();
                if (D()) {
                    return;
                }
                g();
                return;
            }
            str = "click action invalid.";
        }
        ex.V("AppDownBtn", str);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            if (ex.Code()) {
                AppInfo appInfo = this.C;
                ex.Code("AppDownBtn", "detach, pkg:%s", appInfo == null ? null : appInfo.Code());
            } else {
                ex.V("AppDownBtn", "detach appinfo is " + ax.V(this.C));
            }
            com.huawei.openalliance.ad.download.app.g.I().V(this.C, this);
            er.Code(getContext()).V();
        } catch (RuntimeException | Exception unused) {
            ex.I("AppDownBtn", "detach ex");
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        ex.V("AppDownBtn", "onVisibilityChanged, status:" + this.f20382b);
        super.onVisibilityChanged(view, i10);
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.AppDownloadButton.5
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.I();
            }
        });
    }

    public void setAfDlBtnText(String str) {
        if (this.C == null || TextUtils.isEmpty(str)) {
            return;
        }
        this.C.S(str);
    }

    public void setAllowedNonWifiNetwork(boolean z10) {
        this.F = z10;
    }

    public void setAppDownloadButtonStyle(com.huawei.openalliance.ad.views.a aVar) {
        this.S = aVar;
    }

    public void setAppInfo(AppInfo appInfo) {
        ex.V("AppDownBtn", "setAppInfo appInfo is " + ax.V(appInfo));
        this.C = appInfo;
        if (appInfo != null) {
            com.huawei.openalliance.ad.download.app.g.I().Code(appInfo, this);
        }
    }

    public void setButtonTextWatcher(a aVar) {
    }

    public void setButtonTextWatcherInner(d dVar) {
        this.f20381a = dVar;
    }

    @Override // com.huawei.hms.ads.js
    public void setClickActionListener(kn knVar) {
        this.f20394o = knVar;
    }

    public void setClickInfo(MaterialClickInfo materialClickInfo) {
        this.f20397r = materialClickInfo;
    }

    public void setIsSetProgressDrawable(boolean z10) {
        this.f20395p = z10;
    }

    public void setNeedAppendProgress(boolean z10) {
        this.f20398s = z10;
    }

    public void setNeedShowConfirmDialog(boolean z10) {
        this.f20392m = z10;
    }

    public void setOnDownloadStatusChangedListener(e eVar) {
        this.D = eVar;
    }

    public void setOnNonWifiDownloadListener(f fVar) {
        this.L = fVar;
    }

    @Override // android.view.View
    public void setPadding(int i10, int i11, int i12, int i13) {
        super.Code(i10, i11, i12, i13);
    }

    @Override // android.view.View
    public void setPaddingRelative(int i10, int i11, int i12, int i13) {
        super.V(i10, i11, i12, i13);
    }

    @Override // com.huawei.hms.ads.js
    public void setPpsNativeView(jy jyVar) {
        this.j = jyVar;
    }

    public void setShowPermissionDialog(boolean z10) {
        this.f20386f = z10;
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        super.setVisibilityInner(i10);
    }
}
