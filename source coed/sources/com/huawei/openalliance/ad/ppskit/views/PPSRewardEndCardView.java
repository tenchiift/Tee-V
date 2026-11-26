package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.o;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.yb;
import com.huawei.openalliance.ad.ppskit.yr;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRewardEndCardView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19216a = "PPSRewardEndCardView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f19217b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private kl f19218c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ContentRecord f19219d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AppInfo f19220e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f19221f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private MetaData f19222g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private View f19223h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private AppDownloadButton f19224i;
    private com.huawei.openalliance.ad.ppskit.inter.listeners.d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ImageView f19225k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private TextView f19226l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private TextView f19227m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f19228n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private String f19229o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f19230p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private yb f19231q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private aj f19232r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19233s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f19234t;
    private SixElementsView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private View.OnTouchListener f19235v;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView$5, reason: invalid class name */
    public class AnonymousClass5 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f19240a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f19241b;

        public AnonymousClass5(String str, ImageView imageView) {
            this.f19240a = str;
            this.f19241b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            SourceParam sourceParam = new SourceParam();
            sourceParam.b(false);
            sourceParam.c(true);
            sourceParam.a("icon");
            sourceParam.c(this.f19240a);
            if (!PPSRewardEndCardView.this.f19228n) {
                sourceParam.a(PPSRewardEndCardView.this.f19218c.c(PPSRewardEndCardView.this.f19230p));
            }
            com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(PPSRewardEndCardView.this.f19217b, sourceParam).a();
            if (dVarA != null) {
                String strA = dVarA.a();
                if (TextUtils.isEmpty(strA)) {
                    return;
                }
                String strC = im.a(PPSRewardEndCardView.this.f19217b, aw.hr).c(PPSRewardEndCardView.this.f19217b, strA);
                if (TextUtils.isEmpty(strC)) {
                    return;
                }
                SourceParam sourceParam2 = new SourceParam();
                sourceParam2.c(strC);
                bk.a(PPSRewardEndCardView.this.f19217b, sourceParam2, new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.5.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a() {
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a(String str, final Drawable drawable) {
                        if (drawable != null) {
                            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.5.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass5.this.f19241b.setImageDrawable(drawable);
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    public PPSRewardEndCardView(Context context, int i10) {
        super(context);
        this.f19228n = true;
        this.f19234t = true;
        this.f19235v = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSRewardEndCardView.f19216a, "action:" + motionEvent.getAction());
                if (PPSRewardEndCardView.this.f19224i != null && motionEvent.getAction() == 1) {
                    if (PPSRewardEndCardView.this.f19228n) {
                        PPSRewardEndCardView.this.f19231q.a(PPSRewardEndCardView.this.f19228n, true, AppStatus.INSTALLED == PPSRewardEndCardView.this.f19224i.getStatus() ? "app" : "", false);
                    } else if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(false, false, PPSRewardEndCardView.this.f19233s == 9 ? "harmonyService" : "web", false);
                    }
                }
                return true;
            }
        };
        a(context, i10);
    }

    public PPSRewardEndCardView(Context context, int i10, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19228n = true;
        this.f19234t = true;
        this.f19235v = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSRewardEndCardView.f19216a, "action:" + motionEvent.getAction());
                if (PPSRewardEndCardView.this.f19224i != null && motionEvent.getAction() == 1) {
                    if (PPSRewardEndCardView.this.f19228n) {
                        PPSRewardEndCardView.this.f19231q.a(PPSRewardEndCardView.this.f19228n, true, AppStatus.INSTALLED == PPSRewardEndCardView.this.f19224i.getStatus() ? "app" : "", false);
                    } else if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(false, false, PPSRewardEndCardView.this.f19233s == 9 ? "harmonyService" : "web", false);
                    }
                }
                return true;
            }
        };
        a(context, i10);
    }

    public PPSRewardEndCardView(Context context, int i10, AttributeSet attributeSet, int i11) {
        super(context, attributeSet, i11);
        this.f19228n = true;
        this.f19234t = true;
        this.f19235v = new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                lw.b(PPSRewardEndCardView.f19216a, "action:" + motionEvent.getAction());
                if (PPSRewardEndCardView.this.f19224i != null && motionEvent.getAction() == 1) {
                    if (PPSRewardEndCardView.this.f19228n) {
                        PPSRewardEndCardView.this.f19231q.a(PPSRewardEndCardView.this.f19228n, true, AppStatus.INSTALLED == PPSRewardEndCardView.this.f19224i.getStatus() ? "app" : "", false);
                    } else if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(false, false, PPSRewardEndCardView.this.f19233s == 9 ? "harmonyService" : "web", false);
                    }
                }
                return true;
            }
        };
        a(context, i10);
    }

    private void a(Context context, int i10) {
        this.f19217b = context;
        this.f19218c = af.a(context);
        this.f19223h = View.inflate(context, 1 == i10 ? R.layout.hiad_reward_endcard : R.layout.hiad_reward_land_endcard, this);
        this.f19225k = (ImageView) this.f19223h.findViewById(R.id.endcard_icon);
        this.f19226l = (TextView) this.f19223h.findViewById(R.id.endcard_title);
        this.f19227m = (TextView) this.f19223h.findViewById(R.id.endcard_desc);
        this.f19224i = (AppDownloadButton) this.f19223h.findViewById(R.id.endcard_download_btn);
        this.u = (SixElementsView) this.f19223h.findViewById(R.id.reward_end_card_six_elements);
        if (ay.h(context)) {
            this.f19226l.setTextSize(1, 36.0f);
            this.f19227m.setTextSize(1, 28.0f);
        }
        this.f19232r = s.a(this.f19217b.getApplicationContext());
    }

    private void a(ImageView imageView, String str) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f19216a, "load app icon:" + de.b(str));
        r.c(new AnonymousClass5(str, imageView));
    }

    private void a(TextView textView, String str) {
        if (TextUtils.isEmpty(str)) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0087  */
    /* JADX WARN: Code duplicated, block: B:14:0x0094  */
    private void f() {
        AppDownloadButton appDownloadButton;
        a cVar;
        lw.b(f19216a, "refresh UI, isAppRelated: %s", Boolean.valueOf(this.f19228n));
        if (this.f19228n) {
            a(this.f19226l, this.f19220e.getAppName());
            a(this.f19227m, this.f19220e.getAppDesc());
            String iconUrl = this.f19220e.getIconUrl();
            this.f19221f = iconUrl;
            if (TextUtils.isEmpty(iconUrl)) {
            }
            this.u.setTitleTextVisibility(8);
            this.u.a(this.f19219d);
            this.f19223h.setOnTouchListener(this.f19235v);
            this.f19224i.setContentRecord(this.f19219d);
            if (this.f19232r.f()) {
                appDownloadButton = this.f19224i;
                cVar = new d(this.f19217b);
            } else {
                appDownloadButton = this.f19224i;
                cVar = new c(this.f19217b);
            }
            appDownloadButton.setAppDownloadButtonStyle(cVar);
            this.f19224i.setButtonTextWatcher(new AppDownloadButton.a() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.1
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.a
                public CharSequence a(CharSequence charSequence, AppStatus appStatus) {
                    return !PPSRewardEndCardView.this.f19228n ? o.a(PPSRewardEndCardView.this.f19229o, PPSRewardEndCardView.this.f19217b.getString(R.string.hiad_download_open)) : charSequence;
                }
            });
            this.f19224i.setOnNonWifiDownloadListener(new AppDownloadButton.d() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.2
                @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.d
                public boolean a(AppInfo appInfo, long j) {
                    if (!(PPSRewardEndCardView.this.j != null ? PPSRewardEndCardView.this.j.a(appInfo, j) : false) && PPSRewardEndCardView.this.f19218c.z(PPSRewardEndCardView.this.f19230p) && PPSRewardEndCardView.this.f19234t) {
                        PPSRewardEndCardView.this.f19224i.g();
                        return false;
                    }
                    PPSRewardEndCardView.this.f19224i.setAllowedNonWifiNetwork(true);
                    return true;
                }
            });
            this.f19224i.setSource(5);
            g();
        }
        MetaData metaData = this.f19222g;
        if (metaData != null) {
            a(this.f19226l, de.e(metaData.c()));
            a(this.f19227m, de.e(this.f19222g.d()));
        }
        this.f19221f = getImageUrl();
        this.u.setTitleTextVisibility(8);
        this.u.a(this.f19219d);
        this.f19223h.setOnTouchListener(this.f19235v);
        this.f19224i.setContentRecord(this.f19219d);
        if (this.f19232r.f()) {
            appDownloadButton = this.f19224i;
            cVar = new d(this.f19217b);
        } else {
            appDownloadButton = this.f19224i;
            cVar = new c(this.f19217b);
        }
        appDownloadButton.setAppDownloadButtonStyle(cVar);
        this.f19224i.setButtonTextWatcher(new AppDownloadButton.a() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.1
            @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.a
            public CharSequence a(CharSequence charSequence, AppStatus appStatus) {
                return !PPSRewardEndCardView.this.f19228n ? o.a(PPSRewardEndCardView.this.f19229o, PPSRewardEndCardView.this.f19217b.getString(R.string.hiad_download_open)) : charSequence;
            }
        });
        this.f19224i.setOnNonWifiDownloadListener(new AppDownloadButton.d() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.2
            @Override // com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.d
            public boolean a(AppInfo appInfo, long j) {
                if (!(PPSRewardEndCardView.this.j != null ? PPSRewardEndCardView.this.j.a(appInfo, j) : false) && PPSRewardEndCardView.this.f19218c.z(PPSRewardEndCardView.this.f19230p) && PPSRewardEndCardView.this.f19234t) {
                    PPSRewardEndCardView.this.f19224i.g();
                    return false;
                }
                PPSRewardEndCardView.this.f19224i.setAllowedNonWifiNetwork(true);
                return true;
            }
        });
        this.f19224i.setSource(5);
        g();
    }

    private void g() {
        if (this.f19228n) {
            this.f19224i.setClickActionListener(new yr() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.4
                @Override // com.huawei.openalliance.ad.ppskit.yr
                public void a(AppDownloadButton appDownloadButton) {
                    if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(PPSRewardEndCardView.this.f19228n, false, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : "", true);
                    }
                }

                @Override // com.huawei.openalliance.ad.ppskit.yr
                public void b(AppDownloadButton appDownloadButton) {
                    if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(PPSRewardEndCardView.this.f19228n, true, AppStatus.INSTALLED == appDownloadButton.getStatus() ? "app" : "", true);
                    }
                }
            });
        } else {
            this.f19224i.setClickListenerInner(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardEndCardView.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (PPSRewardEndCardView.this.f19231q != null) {
                        PPSRewardEndCardView.this.f19231q.a(false, false, PPSRewardEndCardView.this.f19233s == 9 ? "harmonyService" : "web", false);
                    }
                }
            });
        }
    }

    private String getImageUrl() {
        MetaData metaData = this.f19222g;
        if (metaData == null) {
            return null;
        }
        List<ImageInfo> listE = metaData.e();
        if (br.a(listE) || TextUtils.isEmpty(listE.get(0).c())) {
            listE = this.f19222g.m();
            if (br.a(listE)) {
                return null;
            }
        }
        return listE.get(0).c();
    }

    public void a() {
        a(this.f19225k, this.f19221f);
        View view = this.f19223h;
        if (view != null) {
            view.setVisibility(0);
        }
        SixElementsView sixElementsView = this.u;
        if (sixElementsView != null) {
            sixElementsView.a();
        }
    }

    public void a(long j) {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.a(j);
        }
    }

    public void a(String str) {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.d(str);
        }
    }

    public void b() {
        View view = this.f19223h;
        if (view != null) {
            view.setVisibility(8);
        }
    }

    public void c() {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.setClickable(false);
        }
    }

    public void d() {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.performClick();
        }
    }

    public void e() {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.setVisibility(8);
        }
    }

    public AppDownloadButton getDownloadButton() {
        return this.f19224i;
    }

    public void setAdLandingPageData(ContentRecord contentRecord) {
        String str;
        if (contentRecord == null) {
            return;
        }
        try {
            lw.b(f19216a, "set ad landing data.");
            this.f19219d = contentRecord;
            this.f19230p = contentRecord.ac();
            this.f19220e = contentRecord.P();
            MetaData metaData = (MetaData) bq.b(contentRecord.c(), MetaData.class, new Class[0]);
            this.f19222g = metaData;
            if (metaData != null) {
                this.f19229o = de.e(metaData.a());
            }
            this.f19234t = contentRecord.aF();
            f();
        } catch (RuntimeException unused) {
            str = "setAdLandingPageData RuntimeException.";
            lw.c(f19216a, str);
        } catch (Exception unused2) {
            str = "setAdLandingPageDate error.";
            lw.c(f19216a, str);
        }
    }

    public void setAppRelated(boolean z10) {
        this.f19228n = z10;
        c();
    }

    public void setButtonClickInfo(MaterialClickInfo materialClickInfo) {
        AppDownloadButton appDownloadButton = this.f19224i;
        if (appDownloadButton != null) {
            appDownloadButton.setClickInfo(materialClickInfo);
        }
    }

    public void setEndCardClickListener(yb ybVar) {
        this.f19231q = ybVar;
    }

    public void setInterType(int i10) {
        this.f19233s = i10;
    }

    public void setMobileDataNeedRemind(boolean z10) {
        this.f19234t = z10;
    }

    public void setOnNonWifiDownloadListener(com.huawei.openalliance.ad.ppskit.inter.listeners.d dVar) {
        this.j = dVar;
    }
}
