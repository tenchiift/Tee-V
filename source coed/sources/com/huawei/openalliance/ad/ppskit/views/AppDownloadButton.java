package com.huawei.openalliance.ad.ppskit.views;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Toast;
import com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity;
import com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity;
import com.huawei.openalliance.ad.ppskit.beans.metadata.TextState;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.download.local.base.LocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.it;
import com.huawei.openalliance.ad.ppskit.iu;
import com.huawei.openalliance.ad.ppskit.iv;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.ul;
import com.huawei.openalliance.ad.ppskit.utils.aw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.o;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.yr;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadButton extends AppDownBtnContainer implements com.huawei.openalliance.ad.ppskit.download.local.base.e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18883c = "AppDownloadButton";
    private boolean A;
    private boolean B;
    private String C;
    private boolean D;
    private boolean E;
    private int F;
    private MaterialClickInfo G;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f18884d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AppInfo f18885e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.views.a f18886f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f18887g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private c f18888h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private d f18889i;
    private a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private AppStatus f18890k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private AppStatus f18891l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f18892m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ContentRecord f18893n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f18894o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f18895p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f18896q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private List<TextState> f18897r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f18898s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f18899t;
    private Map<String, String> u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f18900v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f18901w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private yr f18902x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private View.OnClickListener f18903y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private boolean f18904z;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$4, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass4 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f18912a;

        static {
            int[] iArr = new int[AppStatus.values().length];
            f18912a = iArr;
            try {
                iArr[AppStatus.DOWNLOAD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f18912a[AppStatus.PAUSE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f18912a[AppStatus.DOWNLOADING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f18912a[AppStatus.INSTALLED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f18912a[AppStatus.INSTALL.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f18912a[AppStatus.INSTALLING.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    public interface a {
        CharSequence a(CharSequence charSequence, AppStatus appStatus);
    }

    public static class b implements View.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<AppDownloadButton> f18921a;

        public b(AppDownloadButton appDownloadButton) {
            this.f18921a = new WeakReference<>(appDownloadButton);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            lw.b(AppDownloadButton.f18883c, "on cancel btn click.");
            AppDownloadButton appDownloadButton = this.f18921a.get();
            if (appDownloadButton != null) {
                appDownloadButton.d();
            }
        }
    }

    public interface c {
        void a(AppStatus appStatus);
    }

    public interface d {
        boolean a(AppInfo appInfo, long j);
    }

    public interface e {
        void a(AppStatus appStatus);
    }

    public AppDownloadButton(Context context) {
        super(context);
        this.f18884d = 0;
        this.f18890k = AppStatus.DOWNLOAD;
        this.f18892m = -1;
        this.f18894o = true;
        this.f18895p = 1;
        this.f18896q = 2;
        this.f18898s = true;
        this.f18901w = false;
        this.A = true;
        this.B = false;
        this.D = false;
        this.E = false;
        this.F = -1;
        a(context, (AttributeSet) null, -1, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f18884d = 0;
        this.f18890k = AppStatus.DOWNLOAD;
        this.f18892m = -1;
        this.f18894o = true;
        this.f18895p = 1;
        this.f18896q = 2;
        this.f18898s = true;
        this.f18901w = false;
        this.A = true;
        this.B = false;
        this.D = false;
        this.E = false;
        this.F = -1;
        a(context, attributeSet, -1, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f18884d = 0;
        this.f18890k = AppStatus.DOWNLOAD;
        this.f18892m = -1;
        this.f18894o = true;
        this.f18895p = 1;
        this.f18896q = 2;
        this.f18898s = true;
        this.f18901w = false;
        this.A = true;
        this.B = false;
        this.D = false;
        this.E = false;
        this.F = -1;
        a(context, attributeSet, i10, -1);
    }

    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f18884d = 0;
        this.f18890k = AppStatus.DOWNLOAD;
        this.f18892m = -1;
        this.f18894o = true;
        this.f18895p = 1;
        this.f18896q = 2;
        this.f18898s = true;
        this.f18901w = false;
        this.A = true;
        this.B = false;
        this.D = false;
        this.E = false;
        this.F = -1;
        a(context, attributeSet, i10, i11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A() {
        if (!(getContext() instanceof Activity) || getStatus() != AppStatus.DOWNLOAD || !this.f18904z || !this.A) {
            i();
            return;
        }
        iu iuVar = new iu(getContext());
        iuVar.a(new it.a() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.9
            @Override // com.huawei.openalliance.ad.ppskit.it.a
            public void a(AppInfo appInfo) {
                AppDownloadButton.this.setNeedShowConfirmDialog(false);
                AppDownloadButton.this.i();
            }

            @Override // com.huawei.openalliance.ad.ppskit.it.a
            public void b(AppInfo appInfo) {
            }
        });
        this.B = true;
        iuVar.a(this.f18885e, this.f18893n, getLeftSize());
    }

    private boolean B() {
        AppInfo appInfo = this.f18885e;
        return appInfo != null && appInfo.a(Integer.valueOf(this.f18895p)) && com.huawei.openalliance.ad.ppskit.utils.n.m(getContext(), "com.huawei.appmarket") >= 100300300;
    }

    private AppLocalDownloadTask C() {
        AppLocalDownloadTask appLocalDownloadTaskA = new AppLocalDownloadTask.a().a(this.f18887g).a(this.f18885e).a();
        if (appLocalDownloadTaskA != null) {
            appLocalDownloadTaskA.a(Integer.valueOf(this.f18895p));
            appLocalDownloadTaskA.c(Integer.valueOf(this.f18896q));
            appLocalDownloadTaskA.a(this.C);
            appLocalDownloadTaskA.a(this.f18893n);
            ContentRecord contentRecord = this.f18893n;
            if (contentRecord != null) {
                appLocalDownloadTaskA.e(contentRecord.W());
                appLocalDownloadTaskA.d(this.f18893n.g());
                appLocalDownloadTaskA.h(this.f18893n.h());
                appLocalDownloadTaskA.b(this.f18893n.f());
                appLocalDownloadTaskA.a(this.f18893n.aE());
                appLocalDownloadTaskA.i(this.f18893n.aG());
                appLocalDownloadTaskA.j(this.f18893n.aH());
                appLocalDownloadTaskA.c(this.f18893n.ak());
                appLocalDownloadTaskA.k(this.f18893n.aU());
                appLocalDownloadTaskA.b(this.f18893n.aV());
            }
            appLocalDownloadTaskA.g(this.f18899t);
            appLocalDownloadTaskA.f(this.f18900v);
            lw.a(f18883c, " new allowedNonWifiNetwork=%s", Boolean.valueOf(appLocalDownloadTaskA.w()));
        }
        return appLocalDownloadTaskA;
    }

    private AppStatus a(AppLocalDownloadTask appLocalDownloadTask, String str, boolean z10) {
        AppStatus appStatus;
        int status = appLocalDownloadTask.getStatus();
        lw.a(f18883c, "refreshStatus, downloadStatus:%s, packageName:%s", Integer.valueOf(status), str);
        switch (status) {
            case 0:
                int iX = appLocalDownloadTask.x();
                int progress = appLocalDownloadTask.getProgress();
                this.f18892m = progress;
                return (iX != 0 || progress > 0) ? AppStatus.PAUSE : AppStatus.DOWNLOAD;
            case 1:
            case 2:
                appStatus = AppStatus.DOWNLOADING;
                break;
            case 3:
                return AppStatus.INSTALL;
            case 4:
                int progress2 = appLocalDownloadTask.getProgress();
                this.f18892m = progress2;
                return progress2 > 0 ? AppStatus.PAUSE : AppStatus.DOWNLOAD;
            case 5:
                appStatus = AppStatus.INSTALLING;
                break;
            case 6:
                if (z10) {
                    return AppStatus.INSTALLED;
                }
                AppStatus appStatus2 = AppStatus.DOWNLOAD;
                lw.a(f18883c, " hasInstalled=%s", Boolean.valueOf(z10));
                com.huawei.openalliance.ad.ppskit.download.local.d.a().c((LocalDownloadTask) appLocalDownloadTask);
                return appStatus2;
            default:
                return AppStatus.DOWNLOAD;
        }
        this.f18892m = appLocalDownloadTask.getProgress();
        return appStatus;
    }

    private String a(int i10, AppStatus appStatus) {
        String strD = null;
        if (br.a(this.f18897r)) {
            return null;
        }
        int i11 = i10 != 1 ? 1 : 2;
        int iA = TextState.a(appStatus);
        String strC = com.huawei.openalliance.ad.ppskit.utils.f.c();
        String strD2 = null;
        String strD3 = null;
        for (TextState textState : this.f18897r) {
            if (textState != null) {
                lw.a(f18883c, "state.getShowPosition() is %s", Integer.valueOf(textState.a()));
                if (i11 != textState.a()) {
                    continue;
                } else {
                    if (iA == textState.b()) {
                        if (strC.equalsIgnoreCase(new Locale(textState.c()).getLanguage())) {
                            strD = textState.d();
                            break;
                        }
                        if (1 == textState.e()) {
                            strD2 = textState.d();
                        }
                    }
                    if (textState.b() == 0) {
                        strD3 = textState.d();
                    }
                }
            }
        }
        if (!TextUtils.isEmpty(strD)) {
            strD2 = strD;
        }
        if (!TextUtils.isEmpty(strD2)) {
            strD3 = strD2;
        }
        return de.e(strD3);
    }

    private String a(Context context, AppStatus appStatus) {
        if (context == null || appStatus == null || this.f18885e == null) {
            return "";
        }
        switch (AnonymousClass4.f18912a[appStatus.ordinal()]) {
            case 1:
                return o.a(context, this.f18885e);
            case 2:
                return context.getString(R.string.hiad_download_resume);
            case 3:
                if (this.f18895p == 11) {
                    return context.getString(R.string.hiad_download_downloading);
                }
                return NumberFormat.getPercentInstance().format((this.f18892m * 1.0f) / 100.0f);
            case 4:
                return o.a(context, this.f18885e, this.F);
            case 5:
                return context.getString(R.string.hiad_download_install);
            case 6:
                return context.getString(R.string.hiad_download_installing);
            default:
                return null;
        }
    }

    private void a(Context context) {
        a(context, this.f18895p, AppStatus.INSTALLED);
    }

    private void a(Context context, int i10, AppStatus appStatus) {
        String strA = a(i10, appStatus);
        lw.a(f18883c, "configtext " + strA);
        if (TextUtils.isEmpty(strA)) {
            a((CharSequence) a(context, appStatus), true, appStatus);
        } else {
            a((CharSequence) strA, false, appStatus);
        }
    }

    private void a(AppLocalDownloadTask appLocalDownloadTask, Context context) {
        if (appLocalDownloadTask != null) {
            a(context, this.f18895p, AppStatus.INSTALL);
        }
    }

    private void b(int i10) {
        long jG;
        int iH;
        if (this.f18893n != null) {
            if ((getContext() instanceof LandingDetailsActivity) || this.f18884d == 4) {
                lw.b(f18883c, "rpt show for missing imp.");
                if (this.f18893n.d() != null) {
                    jG = this.f18893n.d().g();
                    iH = this.f18893n.d().h();
                } else {
                    jG = 500;
                    iH = 50;
                }
                th.a(getContext(), this.f18893n, Long.valueOf(jG), Integer.valueOf(iH), (Integer) 2, com.huawei.openalliance.ad.ppskit.utils.d.a(getContext()), "0,0");
            }
        }
    }

    private void b(AppStatus appStatus) {
        com.huawei.openalliance.ad.ppskit.views.a.C0174a c0174aA = this.f18886f.a(getContext(), appStatus, this.f18895p);
        setTextColor(c0174aA.f19574b);
        setProgressDrawable(c0174aA.f19573a);
        a(getContext(), this.f18895p, appStatus);
    }

    private void b(AppLocalDownloadTask appLocalDownloadTask, Context context) {
        if (appLocalDownloadTask != null) {
            a(context, this.f18895p, AppStatus.INSTALLING);
        }
    }

    private void b(String str, int i10) {
        if (c(i10)) {
            b(i10);
            ul.a aVar = new ul.a();
            aVar.a(str).a(Integer.valueOf(i10)).b(com.huawei.openalliance.ad.ppskit.utils.d.a(getContext())).a(this.G);
            th.a(getContext(), this.f18893n, dh.a(this), aVar.a());
            this.G = null;
        }
    }

    private void b(boolean z10) {
        if (!cf.e(getContext())) {
            Toast.makeText(getContext(), R.string.hiad_network_no_available, 0).show();
        } else if (this.f18885e.u() && this.f18894o && z10) {
            com.huawei.openalliance.ad.ppskit.download.app.k.a(getContext(), this.f18885e, new com.huawei.openalliance.ad.ppskit.download.app.k.a() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.7
                @Override // com.huawei.openalliance.ad.ppskit.download.app.k.a
                public void a() {
                    AppDownloadButton.this.setNeedShowConfirmDialog(false);
                    AppDownloadButton.this.z();
                }
            });
        } else {
            z();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(AppLocalDownloadTask appLocalDownloadTask) {
        if (lw.a()) {
            AppStatus appStatus = this.f18890k;
            AppStatus appStatus2 = this.f18891l;
            AppInfo appInfo = this.f18885e;
            lw.a(f18883c, "processStatus, status:%s, preStatus:%s, packageName:%s", appStatus, appStatus2, appInfo == null ? null : appInfo.getPackageName());
        }
        if (l() && this.f18890k != AppStatus.INSTALLED) {
            b(AppStatus.DOWNLOAD);
        }
        Context context = getContext();
        AppStatus appStatus3 = this.f18890k;
        if (appStatus3 == null) {
            appStatus3 = AppStatus.DOWNLOAD;
        }
        com.huawei.openalliance.ad.ppskit.views.a.C0174a c0174aA = this.f18886f.a(getContext(), appStatus3, this.f18895p);
        setTextColor(c0174aA.f19574b);
        int i10 = this.f18892m;
        Drawable drawable = c0174aA.f19573a;
        if (i10 != -1) {
            a(drawable, i10);
        } else {
            setProgressDrawable(drawable);
        }
        a(appStatus3);
        switch (AnonymousClass4.f18912a[appStatus3.ordinal()]) {
            case 1:
                a(context, this.f18895p, AppStatus.DOWNLOAD);
                break;
            case 2:
                a(context, this.f18895p, AppStatus.PAUSE);
                if (this.f18895p != 11) {
                    setProgress(this.f18892m);
                }
                break;
            case 3:
                a(context, this.f18895p, AppStatus.DOWNLOADING);
                if (this.f18895p != 11) {
                    setProgress(this.f18892m);
                }
                break;
            case 4:
                a(context);
                break;
            case 5:
                if (appLocalDownloadTask != null) {
                    a(appLocalDownloadTask, context);
                }
                break;
            case 6:
                if (appLocalDownloadTask != null) {
                    b(appLocalDownloadTask, context);
                }
                break;
        }
    }

    private boolean c(int i10) {
        if (this.f18893n == null) {
            return false;
        }
        if (i10 == 1 || (getContext() instanceof LandingDetailsActivity) || this.f18893n.a() == 7) {
            return true;
        }
        return this.f18893n.a() == 12 && (getContext() instanceof InterstitialAdActivity);
    }

    private void d(AppLocalDownloadTask appLocalDownloadTask) {
        if (this.f18885e == null || this.f18893n == null) {
            lw.c(f18883c, "installApk, appinfo or content record is null");
        } else {
            com.huawei.openalliance.ad.ppskit.download.local.d.a().a(appLocalDownloadTask);
        }
    }

    private long getLeftSize() {
        if (this.f18885e == null) {
            return 0L;
        }
        AppLocalDownloadTask task = getTask();
        long fileSize = this.f18885e.getFileSize();
        if (task != null) {
            lw.a(f18883c, " filesize=%s", Long.valueOf(task.u()));
            long fileSize2 = this.f18885e.getFileSize() - task.getDownloadedSize();
            if (fileSize2 > 0) {
                return fileSize2;
            }
        }
        return fileSize;
    }

    private AppLocalDownloadTask getTask() {
        AppLocalDownloadTask appLocalDownloadTaskB = com.huawei.openalliance.ad.ppskit.download.local.d.a().b(this.f18885e);
        if (appLocalDownloadTaskB != null) {
            ContentRecord contentRecord = this.f18893n;
            if (contentRecord != null) {
                appLocalDownloadTaskB.d(contentRecord.g());
                appLocalDownloadTaskB.e(this.f18893n.W());
                appLocalDownloadTaskB.h(this.f18893n.h());
                appLocalDownloadTaskB.b(this.f18893n.f());
                appLocalDownloadTaskB.a(this.f18893n.aE());
                appLocalDownloadTaskB.i(this.f18893n.aG());
                appLocalDownloadTaskB.j(this.f18893n.aH());
                appLocalDownloadTaskB.c(this.f18893n.ak());
                appLocalDownloadTaskB.b(this.f18893n.aV());
                appLocalDownloadTaskB.k(this.f18893n.aU());
            }
            lw.a(f18883c, "task.getCallerPackageName()=%s", appLocalDownloadTaskB.h());
            lw.a(f18883c, "callerPackageName %s", this.f18900v);
            if (!TextUtils.isEmpty(appLocalDownloadTaskB.h())) {
                if (!appLocalDownloadTaskB.h().equalsIgnoreCase(this.f18900v)) {
                    lw.b(f18883c, "change caller package");
                }
            }
            appLocalDownloadTaskB.f(this.f18900v);
            appLocalDownloadTaskB.g(this.f18899t);
            return appLocalDownloadTaskB;
        }
        return appLocalDownloadTaskB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AppLocalDownloadTask k() {
        AppStatus appStatusA;
        AppStatus appStatus = AppStatus.INSTALL;
        AppInfo appInfo = this.f18885e;
        AppLocalDownloadTask task = null;
        if (appInfo == null) {
            this.f18891l = this.f18890k;
            this.f18890k = appStatus;
            return null;
        }
        String packageName = appInfo.getPackageName();
        if (com.huawei.openalliance.ad.ppskit.utils.n.b(getContext(), this.f18885e.getPackageName()) != null) {
            appStatusA = AppStatus.INSTALLED;
        } else {
            task = getTask();
            appStatusA = task != null ? a(task, packageName, false) : AppStatus.DOWNLOAD;
        }
        this.f18891l = this.f18890k;
        this.f18890k = appStatusA;
        lw.a(f18883c, "refreshAppStatus, status:%s, packageName:%s", appStatusA, packageName);
        return task;
    }

    private boolean l() {
        AppInfo appInfo = this.f18885e;
        if (appInfo == null) {
            return false;
        }
        String strH = appInfo.h(this.f18895p);
        return (TextUtils.isEmpty(strH) || TextUtils.isEmpty(this.f18885e.getPackageName()) || !strH.equals("6")) ? false : true;
    }

    private boolean m() {
        AppInfo appInfo = this.f18885e;
        if (appInfo == null) {
            v();
            lw.b(f18883c, "appInfo is empty");
            return false;
        }
        if (this.f18890k == AppStatus.INSTALLED || !TextUtils.isEmpty(appInfo.getDownloadUrl()) || this.f18885e.a(Integer.valueOf(this.f18895p))) {
            return true;
        }
        String strH = this.f18885e.h(this.f18895p);
        if (!TextUtils.isEmpty(strH)) {
            if (strH.equals("7") && !TextUtils.isEmpty(this.f18885e.l())) {
                return true;
            }
            if (strH.equals("9") && !TextUtils.isEmpty(this.f18885e.getPackageName()) && !TextUtils.isEmpty(this.f18885e.B())) {
                return true;
            }
        }
        v();
        return false;
    }

    private boolean n() {
        String strH = this.f18885e.h(this.f18895p);
        if (TextUtils.isEmpty(strH) || TextUtils.isEmpty(this.f18885e.l()) || !strH.equals("7")) {
            return false;
        }
        if (new com.huawei.openalliance.ad.ppskit.uriaction.b(getContext(), this.f18893n).a()) {
            b("appmarket", this.f18895p);
            return true;
        }
        v();
        return false;
    }

    private boolean o() {
        String strH = this.f18885e.h(this.f18895p);
        if (TextUtils.isEmpty(strH) || TextUtils.isEmpty(this.f18885e.getPackageName()) || !strH.equals("6")) {
            return false;
        }
        com.huawei.openalliance.ad.ppskit.uriaction.m mVar = new com.huawei.openalliance.ad.ppskit.uriaction.m(getContext(), this.f18893n);
        mVar.a(this.f18895p);
        mVar.a(this.C);
        mVar.a();
        b("appminimarket", this.f18895p);
        return true;
    }

    private boolean p() {
        if (!"9".equals(this.f18885e.h(this.f18895p)) || TextUtils.isEmpty(this.f18885e.getPackageName()) || TextUtils.isEmpty(this.f18885e.B())) {
            return false;
        }
        com.huawei.openalliance.ad.ppskit.uriaction.h hVar = new com.huawei.openalliance.ad.ppskit.uriaction.h(getContext(), this.f18893n);
        hVar.b(true);
        if (hVar.a()) {
            b(hVar.d(), this.f18895p);
            return true;
        }
        v();
        return false;
    }

    private boolean q() {
        List<Integer> listC;
        if (this.f18885e != null && ay.b(getContext()) && (listC = this.f18885e.C()) != null && listC.contains(14)) {
            if (com.huawei.openalliance.ad.ppskit.uriaction.d.a(getContext(), this.f18893n, this.u, false, listC).a()) {
                b("web", this.f18895p);
                return true;
            }
            v();
        }
        return false;
    }

    private void r() {
        AppLocalDownloadTask task;
        AppStatus status = getStatus();
        lw.b(f18883c, "onClick, status:" + status);
        int i10 = AnonymousClass4.f18912a[status.ordinal()];
        if (i10 == 1) {
            if (com.huawei.openalliance.ad.ppskit.utils.n.a() || !x()) {
                b(this.f18898s);
                if (this.f18901w) {
                    return;
                }
                b("download", this.f18895p);
                this.f18901w = true;
                return;
            }
            return;
        }
        if (i10 == 2) {
            b(false);
            return;
        }
        if (i10 == 3) {
            AppLocalDownloadTask task2 = getTask();
            if (task2 != null) {
                com.huawei.openalliance.ad.ppskit.download.local.d.a().b(task2);
                return;
            }
            return;
        }
        if (i10 == 4) {
            s();
        } else if (i10 == 5 && (task = getTask()) != null) {
            d(task);
        }
    }

    private void s() {
        if (!u() || this.F == 1) {
            x();
        } else {
            t();
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.6
                @Override // java.lang.Runnable
                public void run() {
                    AppDownloadButton.this.x();
                }
            }, 600L);
        }
    }

    private void t() {
        Context context = getContext();
        AppLocalDownloadTask appLocalDownloadTaskC = C();
        if (context == null || appLocalDownloadTaskC == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.download.local.f.a(context).a(appLocalDownloadTaskC);
    }

    private boolean u() {
        return tf.E(this.f18893n.T()) && o.a(this.f18885e);
    }

    private void v() {
        yr yrVar = this.f18902x;
        if (yrVar != null) {
            yrVar.a(this);
        }
    }

    private void w() {
        yr yrVar = this.f18902x;
        if (yrVar != null) {
            yrVar.b(this);
        }
        View.OnClickListener onClickListener = this.f18903y;
        if (onClickListener != null) {
            onClickListener.onClick(this);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean x() {
        boolean z10 = false;
        if (this.f18893n == null) {
            return false;
        }
        AppInfo appInfo = this.f18885e;
        if ((aw.c(getContext(), appInfo != null ? appInfo.getPackageName() : null) ? new com.huawei.openalliance.ad.ppskit.download.app.n() : new com.huawei.openalliance.ad.ppskit.download.app.b()).a(getContext(), this.f18885e, this.f18893n, Integer.valueOf(this.f18895p))) {
            z10 = true;
            if (!this.f18901w) {
                b("app", this.f18895p);
                this.f18901w = true;
            }
            PersistentMessageCenter.getInstance().notifyMessage(getContext().getPackageName(), com.huawei.openalliance.ad.ppskit.download.app.d.f15301h, new Intent(com.huawei.openalliance.ad.ppskit.download.app.d.f15301h));
        }
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void y() {
        String str;
        if (m()) {
            w();
            if (p()) {
                str = "open harmony service";
            } else {
                if (this.f18890k == AppStatus.INSTALLED) {
                    r();
                    return;
                }
                if (n()) {
                    str = "open Ag detail";
                } else if (o()) {
                    str = "open Ag mini detail";
                } else {
                    if (!this.D || !q()) {
                        z();
                        return;
                    }
                    str = "open Gp detail";
                }
            }
        } else {
            str = "click action invalid.";
        }
        lw.b(f18883c, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z() {
        if (!cf.e(getContext())) {
            Toast.makeText(getContext(), R.string.hiad_network_no_available, 0).show();
            return;
        }
        if (cf.c(getContext())) {
            A();
            return;
        }
        long leftSize = getLeftSize();
        d dVar = this.f18889i;
        if (dVar == null) {
            g();
        } else if (dVar.a(this.f18885e, leftSize)) {
            A();
        }
    }

    public void a(long j) {
        ContentRecord contentRecord = this.f18893n;
        if (contentRecord != null) {
            contentRecord.g(j);
        }
    }

    public void a(Context context, AttributeSet attributeSet, int i10, int i11) {
        this.f18886f = new com.huawei.openalliance.ad.ppskit.views.a(context);
        super.setPadding(0, 0, 0, 0);
        setOnClickListener(this);
        setCancelBtnClickListener(new b(this));
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(AppLocalDownloadTask appLocalDownloadTask) {
        if (lw.a()) {
            String strG = appLocalDownloadTask.g();
            AppInfo appInfo = this.f18885e;
            lw.a(f18883c, "onProgressChanged, taskId:%s, packageName %s, progress:%s", strG, appInfo == null ? null : appInfo.getPackageName(), Integer.valueOf(appLocalDownloadTask.getProgress()));
        }
        AppInfo appInfo2 = this.f18885e;
        if (appInfo2 == null || !appInfo2.getPackageName().equals(appLocalDownloadTask.g())) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.12
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.e();
                if (AppDownloadButton.this.f18888h == null || AppDownloadButton.this.f18891l == AppDownloadButton.this.f18890k) {
                    return;
                }
                AppDownloadButton.this.f18888h.a(AppDownloadButton.this.f18890k);
            }
        });
    }

    public void a(final e eVar) {
        c((AppLocalDownloadTask) null);
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.5
            @Override // java.lang.Runnable
            public void run() {
                final AppLocalDownloadTask appLocalDownloadTaskK = AppDownloadButton.this.k();
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.5.1
                    @Override // java.lang.Runnable
                    public void run() {
                        AppDownloadButton.this.c(appLocalDownloadTaskK);
                        AnonymousClass5 anonymousClass5 = AnonymousClass5.this;
                        e eVar2 = eVar;
                        if (eVar2 != null) {
                            eVar2.a(AppDownloadButton.this.f18890k);
                        }
                    }
                });
            }
        });
    }

    public void a(CharSequence charSequence, boolean z10, AppStatus appStatus) {
        a aVar = this.j;
        if (aVar == null || !z10) {
            super.setText(charSequence);
        } else {
            super.setText(aVar.a(charSequence, appStatus));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(String str) {
        if (lw.a()) {
            AppInfo appInfo = this.f18885e;
            lw.a(f18883c, "onStatusChanged, packageName:%s, packageName %s", str, appInfo == null ? null : appInfo.getPackageName());
        }
        AppInfo appInfo2 = this.f18885e;
        if (appInfo2 == null || !appInfo2.getPackageName().equals(str)) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.11
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.e();
                if (AppDownloadButton.this.f18888h != null) {
                    AppDownloadButton.this.f18888h.a(AppDownloadButton.this.f18890k);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(String str, final int i10) {
        if (lw.a()) {
            lw.a(f18883c, "status %s, packageName:%s", Integer.valueOf(i10), str);
        }
        if (o.a(this.f18885e)) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.3
                @Override // java.lang.Runnable
                public void run() {
                    AppDownloadButton.this.F = i10;
                    AppDownloadButton.this.e();
                }
            });
        }
    }

    public void a(boolean z10) {
        if (!cf.e(getContext())) {
            Toast.makeText(getContext(), R.string.hiad_network_no_available, 0).show();
        } else if (this.f18885e.u() && this.f18894o && z10) {
            com.huawei.openalliance.ad.ppskit.download.app.k.a(getContext(), this.f18885e, new com.huawei.openalliance.ad.ppskit.download.app.k.a() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.1
                @Override // com.huawei.openalliance.ad.ppskit.download.app.k.a
                public void a() {
                    AppDownloadButton.this.setNeedShowConfirmDialog(false);
                    AppDownloadButton.this.y();
                }
            });
        } else {
            y();
        }
    }

    public void a(boolean z10, Map<String, String> map) {
        this.D = z10;
        this.u = map;
    }

    public void b() {
        i();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void b(AppLocalDownloadTask appLocalDownloadTask) {
        if (lw.a()) {
            String strG = appLocalDownloadTask.g();
            AppInfo appInfo = this.f18885e;
            lw.a(f18883c, "onStatusChanged, taskId:%s, packageName %s, status:%s", strG, appInfo == null ? null : appInfo.getPackageName(), Integer.valueOf(appLocalDownloadTask.getStatus()));
        }
        AppInfo appInfo2 = this.f18885e;
        if (appInfo2 == null || !appInfo2.getPackageName().equals(appLocalDownloadTask.g())) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.10
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.e();
                if (AppDownloadButton.this.f18888h != null) {
                    AppDownloadButton.this.f18888h.a(AppDownloadButton.this.f18890k);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void b(String str) {
        AppInfo appInfo = this.f18885e;
        if (appInfo == null || str == null || !str.equals(appInfo.getPackageName())) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.2
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton.this.e();
                if (AppDownloadButton.this.f18888h != null) {
                    AppDownloadButton.this.f18888h.a(AppDownloadButton.this.f18890k);
                }
            }
        });
    }

    public void c() {
        com.huawei.openalliance.ad.ppskit.download.local.d.a().a(this.f18885e);
        e();
        setOnNonWifiDownloadListener(null);
        setNeedShowConfirmDialog(true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void c(String str) {
        b(str);
    }

    public void d() {
        lw.b(f18883c, "on user cancel download.");
        com.huawei.openalliance.ad.ppskit.download.local.d.a().a(this.f18893n);
        c();
    }

    public void d(String str) {
        ContentRecord contentRecord = this.f18893n;
        if (contentRecord != null) {
            contentRecord.c(str);
        }
    }

    public AppStatus e() {
        c(k());
        return this.f18890k;
    }

    public void f() {
        b("download", this.f18895p);
    }

    public void g() {
        if (B()) {
            A();
            return;
        }
        iv ivVar = new iv(getContext());
        ivVar.a(new it.a() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.8
            @Override // com.huawei.openalliance.ad.ppskit.it.a
            public void a(AppInfo appInfo) {
                AppDownloadButton.this.setAllowedNonWifiNetwork(true);
                AppDownloadButton.this.setNeedShowConfirmDialog(false);
                AppDownloadButton.this.A();
            }

            @Override // com.huawei.openalliance.ad.ppskit.it.a
            public void b(AppInfo appInfo) {
            }
        });
        ivVar.a(this.f18885e, this.f18893n, getLeftSize());
    }

    public String getCallerPackageName() {
        return this.f18900v;
    }

    public yr getClickActionListener() {
        return this.f18902x;
    }

    public MaterialClickInfo getClickInfo() {
        return this.G;
    }

    public int getRoundRadius() {
        return getStyle().f();
    }

    public String getSdkVersion() {
        return this.f18899t;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.AppDownBtnContainer, com.huawei.openalliance.ad.ppskit.yj
    public AppStatus getStatus() {
        AppStatus appStatus = this.f18890k;
        return appStatus == null ? AppStatus.DOWNLOAD : appStatus;
    }

    public com.huawei.openalliance.ad.ppskit.views.a getStyle() {
        return this.f18886f;
    }

    public boolean h() {
        return this.B;
    }

    public void i() {
        if (lw.a()) {
            lw.a(f18883c, "downloadApp, status:%s", this.f18890k);
        }
        AppStatus appStatus = this.f18890k;
        if ((appStatus == AppStatus.DOWNLOAD || appStatus == AppStatus.PAUSE) && this.f18885e != null) {
            AppLocalDownloadTask task = getTask();
            if (task == null) {
                com.huawei.openalliance.ad.ppskit.download.local.d.a().a(C());
                return;
            }
            task.a(Integer.valueOf(this.f18895p));
            task.c(Integer.valueOf(this.f18896q));
            task.a(this.C);
            task.setAllowedMobileNetowrk(this.f18887g);
            com.huawei.openalliance.ad.ppskit.download.local.d.a().c(task);
            lw.a(f18883c, " allowedNonWifiNetwork= %s", Boolean.valueOf(task.w()));
        }
    }

    public boolean j() {
        return this.f18898s;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        String str;
        super.onAttachedToWindow();
        this.E = true;
        try {
            if (lw.a()) {
                AppInfo appInfo = this.f18885e;
                lw.a(f18883c, "onAttachedToWindow, packageName:%s", appInfo == null ? null : appInfo.getPackageName());
            } else {
                lw.b(f18883c, "onAttachedToWindow appinfo is " + de.c(this.f18885e));
            }
            com.huawei.openalliance.ad.ppskit.download.local.d.a().a(this.f18885e, this);
            a((e) null);
        } catch (RuntimeException unused) {
            str = "onAttachedToWindow RuntimeException";
            lw.c(f18883c, str);
        } catch (Exception unused2) {
            str = "onAttachedToWindow Exception";
            lw.c(f18883c, str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.AppDownBtnContainer, android.view.View.OnClickListener
    public void onClick(View view) {
        String str;
        if (a()) {
            str = "fast click";
        } else if (m()) {
            w();
            if (p()) {
                str = "open harmony service";
            } else {
                if (this.f18890k == AppStatus.INSTALLED) {
                    r();
                    return;
                }
                if (n()) {
                    str = "open Ag detail";
                } else if (o()) {
                    str = "open Ag mini detail";
                } else {
                    if (!this.D || !q()) {
                        r();
                        return;
                    }
                    str = "open Gp detail";
                }
            }
        } else {
            str = "click action invalid.";
        }
        lw.b(f18883c, str);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        String str;
        super.onDetachedFromWindow();
        this.E = false;
        try {
            if (lw.a()) {
                AppInfo appInfo = this.f18885e;
                lw.a(f18883c, "onDetachedFromWindow, packageName:%s", appInfo == null ? null : appInfo.getPackageName());
            } else {
                lw.b(f18883c, "onDetachedFromWindow appinfo is " + de.c(this.f18885e));
            }
            com.huawei.openalliance.ad.ppskit.download.local.d.a().b(this.f18885e, this);
        } catch (RuntimeException unused) {
            str = "onDetachedFromWindow RuntimeException";
            lw.c(f18883c, str);
        } catch (Exception unused2) {
            str = "onDetachedFromWindow Exception";
            lw.c(f18883c, str);
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        lw.a(f18883c, "onVisibilityChanged, status:%s", this.f18890k);
        super.onVisibilityChanged(view, i10);
        if (this.E) {
            a((e) null);
        } else {
            lw.c(f18883c, "not attached to window, return.");
        }
    }

    public void setAllowedNonWifiNetwork(boolean z10) {
        this.f18887g = z10;
    }

    public void setAppDownloadButtonStyle(com.huawei.openalliance.ad.ppskit.views.a aVar) {
        this.f18886f = aVar;
        a((e) null);
    }

    public void setAppInfo(AppInfo appInfo) {
        lw.b(f18883c, "setAppInfo appInfo is " + de.c(appInfo));
        this.f18885e = appInfo;
        if (appInfo != null) {
            com.huawei.openalliance.ad.ppskit.download.local.d.a().a(appInfo, this);
        }
    }

    public void setButtonTextWatcher(a aVar) {
        this.j = aVar;
    }

    public void setCallerPackageName(String str) {
        this.f18900v = str;
    }

    public void setClickActionListener(yr yrVar) {
        this.f18902x = yrVar;
    }

    public void setClickInfo(MaterialClickInfo materialClickInfo) {
        this.G = materialClickInfo;
    }

    public void setContentRecord(ContentRecord contentRecord) {
        String str;
        try {
            if (contentRecord == null) {
                setAppInfo(null);
                this.f18893n = null;
                return;
            }
            this.f18893n = contentRecord;
            AppInfo appInfoP = contentRecord.P();
            if (appInfoP != null) {
                setAppInfo(appInfoP);
                setShowPermissionDialog(appInfoP.isPermPromptForLanding());
            }
            d(contentRecord.f());
            this.f18895p = 2;
            this.f18897r = contentRecord.U();
            this.f18904z = tf.k(this.f18893n.T());
        } catch (IllegalArgumentException unused) {
            str = "setAdLandingPageData IllegalArgumentException";
            lw.c(f18883c, str);
        } catch (Exception unused2) {
            str = "setAdLandingPageData error";
            lw.c(f18883c, str);
        }
    }

    public void setLinkedCoverClickListener(View.OnClickListener onClickListener) {
        this.f18903y = onClickListener;
    }

    public void setNeedShowConfirmDialog(boolean z10) {
        this.A = z10;
    }

    public void setNeedShowPermision(boolean z10) {
        this.f18898s = z10;
    }

    public void setOnDownloadStatusChangedListener(c cVar) {
        this.f18888h = cVar;
    }

    public void setOnNonWifiDownloadListener(d dVar) {
        this.f18889i = dVar;
    }

    @Override // android.view.View
    public void setPadding(int i10, int i11, int i12, int i13) {
        super.a(i10, i11, i12, i13);
    }

    @Override // android.view.View
    public void setPaddingRelative(int i10, int i11, int i12, int i13) {
        super.b(i10, i11, i12, i13);
    }

    public void setPosition(int i10) {
        this.f18884d = i10;
    }

    public void setSdkVersion(String str) {
        this.f18899t = str;
    }

    public void setShowPermissionDialog(boolean z10) {
        this.f18894o = z10;
    }

    public void setSource(int i10) {
        this.f18895p = i10;
    }

    public void setVenusExt(String str) {
        this.C = str;
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        super.setVisibilityInner(i10);
    }
}
