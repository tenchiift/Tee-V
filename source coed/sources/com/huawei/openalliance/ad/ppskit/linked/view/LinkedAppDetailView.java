package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.xz;
import com.huawei.openalliance.ad.ppskit.ya;
import com.huawei.openalliance.ad.ppskit.yr;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedAppDetailView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16552a = "LinkedPPSAppDetailView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f16553b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private AppDownloadButton f16554c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private TextView f16555d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ImageView f16556e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AppInfo f16557f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private kl f16558g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ContentRecord f16559h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private View f16560i;
    private aw j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f16561k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f16562l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ya f16563m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.d f16564n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f16565o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f16566p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private View.OnClickListener f16567q;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$5, reason: invalid class name */
    public class AnonymousClass5 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f16572a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f16573b;

        public AnonymousClass5(String str, ImageView imageView) {
            this.f16572a = str;
            this.f16573b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            SourceParam sourceParam = new SourceParam();
            sourceParam.b(false);
            sourceParam.c(true);
            sourceParam.a("icon");
            sourceParam.c(this.f16572a);
            if (!LinkedAppDetailView.this.f16562l) {
                sourceParam.a(LinkedAppDetailView.this.f16558g.c(LinkedAppDetailView.this.f16566p));
            }
            com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(LinkedAppDetailView.this.f16553b, sourceParam).a();
            if (dVarA != null) {
                String strA = dVarA.a();
                if (TextUtils.isEmpty(strA)) {
                    return;
                }
                String strC = im.a(LinkedAppDetailView.this.f16553b, com.huawei.openalliance.ad.ppskit.constant.aw.hr).c(LinkedAppDetailView.this.f16553b, strA);
                if (TextUtils.isEmpty(strC)) {
                    return;
                }
                SourceParam sourceParam2 = new SourceParam();
                sourceParam2.c(strC);
                bk.a(LinkedAppDetailView.this.f16553b, sourceParam2, new ch() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.5.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a() {
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a(String str, final Drawable drawable) {
                        if (drawable != null) {
                            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.5.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass5.this.f16573b.setBackground(null);
                                    AnonymousClass5.this.f16573b.setImageDrawable(drawable);
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    public LinkedAppDetailView(Context context) {
        super(context);
        this.f16562l = true;
        this.f16565o = false;
        a(context);
    }

    public LinkedAppDetailView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f16562l = true;
        this.f16565o = false;
        a(context);
    }

    public LinkedAppDetailView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f16562l = true;
        this.f16565o = false;
        a(context);
    }

    private void a(Context context) {
        String str;
        try {
            this.f16553b = context;
            this.f16558g = af.a(context);
            this.j = new aw(context);
            this.f16561k = ViewConfiguration.get(context).getScaledTouchSlop();
            this.f16560i = View.inflate(context, R.layout.hiad_linked_app_detail, this);
            this.f16555d = (TextView) findViewById(R.id.linked_app_name);
            this.f16556e = (ImageView) findViewById(R.id.linked_app_icon);
            this.f16554c = (AppDownloadButton) findViewById(R.id.linked_app_download_btn);
            if (ay.h(context)) {
                this.f16555d.setTextSize(1, 24.0f);
            }
        } catch (RuntimeException unused) {
            str = "init RuntimeException";
            lw.c(f16552a, str);
        } catch (Exception unused2) {
            str = "init error";
            lw.c(f16552a, str);
        }
    }

    private void a(ImageView imageView, String str) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f16552a, "load app icon:" + de.b(str));
        r.c(new AnonymousClass5(str, imageView));
    }

    private void a(TextView textView, String str) {
        int i10;
        if (TextUtils.isEmpty(str)) {
            i10 = 8;
        } else {
            textView.setText(str);
            i10 = 0;
        }
        textView.setVisibility(i10);
    }

    private void d() {
        this.f16554c.setSource(11);
        this.f16554c.setLinkedCoverClickListener(this.f16567q);
        if (this.f16562l) {
            this.f16554c.setClickActionListener(new yr() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.1
                @Override // com.huawei.openalliance.ad.ppskit.yr
                public void a(AppDownloadButton appDownloadButton) {
                    if (LinkedAppDetailView.this.f16563m != null) {
                        LinkedAppDetailView.this.f16563m.a(new xz(LinkedAppDetailView.this.f16562l, false, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : ""));
                    }
                }

                @Override // com.huawei.openalliance.ad.ppskit.yr
                public void b(AppDownloadButton appDownloadButton) {
                    if (LinkedAppDetailView.this.f16563m != null) {
                        String str = AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : "";
                        LinkedAppDetailView.this.j.a(0, 0, LinkedAppDetailView.this.f16559h);
                        LinkedAppDetailView.this.f16563m.a(new xz(LinkedAppDetailView.this.f16562l, true, str));
                    }
                }
            });
        }
    }

    private void e() {
        AppDownloadButton appDownloadButton;
        com.huawei.openalliance.ad.ppskit.views.a cVar;
        String appName = this.f16557f.getAppName();
        lw.a(f16552a, "appName is %s", appName);
        a(this.f16555d, appName);
        a(this.f16556e, this.f16557f.getIconUrl());
        this.f16554c.setContentRecord(this.f16559h);
        d();
        this.f16554c.setNeedShowPermision(this.f16565o);
        if (s.a(this.f16553b).f()) {
            appDownloadButton = this.f16554c;
            cVar = new com.huawei.openalliance.ad.ppskit.views.d(this.f16553b);
        } else {
            appDownloadButton = this.f16554c;
            cVar = new com.huawei.openalliance.ad.ppskit.views.c(this.f16553b);
        }
        appDownloadButton.setAppDownloadButtonStyle(cVar);
        this.f16554c.setOnDownloadStatusChangedListener(new AppDownloadButton.c() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.2
            @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.c
            public void a(AppStatus appStatus) {
                LinkedAppDetailView.this.setCancelDownloadButtonVisibility(appStatus);
            }
        });
        this.f16554c.setButtonTextWatcher(new AppDownloadButton.a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.3
            @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.a
            public CharSequence a(CharSequence charSequence, AppStatus appStatus) {
                return !LinkedAppDetailView.this.f16562l ? LinkedAppDetailView.this.f16553b.getString(R.string.hiad_download_open) : charSequence;
            }
        });
        this.f16554c.setOnNonWifiDownloadListener(new AppDownloadButton.d() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.4
            @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.d
            public boolean a(AppInfo appInfo, long j) {
                if (LinkedAppDetailView.this.f16564n != null ? LinkedAppDetailView.this.f16564n.a(appInfo, j) : false) {
                    LinkedAppDetailView.this.f16554c.setAllowedNonWifiNetwork(true);
                    return true;
                }
                LinkedAppDetailView.this.f16554c.g();
                return false;
            }
        });
        this.f16554c.setSource(11);
        setCancelDownloadButtonVisibility(this.f16554c.e());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCancelDownloadButtonVisibility(AppStatus appStatus) {
    }

    public void a() {
    }

    public void a(String str) {
        ContentRecord contentRecord = this.f16559h;
        if (contentRecord != null) {
            contentRecord.c(str);
        }
        AppDownloadButton appDownloadButton = this.f16554c;
        if (appDownloadButton != null) {
            appDownloadButton.d(str);
        }
    }

    public void b() {
        AppDownloadButton appDownloadButton = this.f16554c;
        if (appDownloadButton != null) {
            appDownloadButton.setClickable(false);
        }
    }

    public void c() {
        AppDownloadButton appDownloadButton = this.f16554c;
        if (appDownloadButton != null) {
            appDownloadButton.setVisibility(8);
        }
    }

    public AppDownloadButton getAppDownloadButton() {
        return this.f16554c;
    }

    public void setAdLandingData(ContentRecord contentRecord) {
        String str;
        if (contentRecord == null) {
            return;
        }
        try {
            lw.b(f16552a, "set ad landing data");
            this.f16559h = contentRecord;
            this.f16557f = contentRecord.P();
            String strAc = contentRecord.ac();
            this.f16566p = strAc;
            this.f16554c.setCallerPackageName(strAc);
            if (this.f16557f != null) {
                e();
            } else {
                lw.a(f16552a, "appInfo is null, hide appDetailView");
                this.f16560i.setVisibility(8);
            }
        } catch (RuntimeException unused) {
            str = "setAdLandingPageData RuntimeException";
            lw.c(f16552a, str);
        } catch (Exception unused2) {
            str = "setAdLandingPageData error";
            lw.c(f16552a, str);
        }
    }

    public void setAppDetailClickListener(ya yaVar) {
        this.f16563m = yaVar;
    }

    public void setAppRelated(boolean z10) {
        this.f16562l = z10;
        b();
    }

    public void setNeedPerBeforDownload(boolean z10) {
        this.f16565o = z10;
    }

    public void setOnNonWifiDownloadListener(com.huawei.openalliance.ad.ppskit.inter.listeners.d dVar) {
        this.f16564n = dVar;
    }

    public void setVideoCoverClickListener(View.OnClickListener onClickListener) {
        this.f16567q = onClickListener;
    }
}
