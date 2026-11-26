package com.huawei.openalliance.ad.ppskit.views;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.ai;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.ch;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.utils.y;
import com.huawei.openalliance.ad.ppskit.yu;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRewardPopUpView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19247a = "PPSRewardPopUpView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f19248b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ContentRecord f19249c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AppInfo f19250d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f19251e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private View f19252f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private TextView f19253g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ImageView f19254h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private SixElementsView f19255i;
    private TextView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private yu f19256k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private AlertDialog f19257l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private MaterialClickInfo f19258m;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$4, reason: invalid class name */
    public class AnonymousClass4 implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f19262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f19263b;

        public AnonymousClass4(String str, ImageView imageView) {
            this.f19262a = str;
            this.f19263b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            SourceParam sourceParam = new SourceParam();
            sourceParam.b(false);
            sourceParam.c(true);
            sourceParam.a("icon");
            sourceParam.c(this.f19262a);
            com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(PPSRewardPopUpView.this.f19248b, sourceParam).a();
            if (dVarA != null) {
                String strA = dVarA.a();
                if (TextUtils.isEmpty(strA)) {
                    return;
                }
                String strC = im.a(PPSRewardPopUpView.this.f19248b, aw.hr).c(PPSRewardPopUpView.this.f19248b, strA);
                if (TextUtils.isEmpty(strC)) {
                    return;
                }
                SourceParam sourceParam2 = new SourceParam();
                sourceParam2.c(strC);
                bk.a(PPSRewardPopUpView.this.f19248b, sourceParam2, new ch() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.4.1
                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a() {
                    }

                    @Override // com.huawei.openalliance.ad.ppskit.utils.ch
                    public void a(String str, final Drawable drawable) {
                        if (drawable != null) {
                            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.4.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass4.this.f19263b.setImageDrawable(drawable);
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    public static class a implements com.huawei.openalliance.ad.ppskit.download.local.base.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final String f19268a = "PopupStatusListener";

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private WeakReference<PPSRewardPopUpView> f19269b;

        public a(PPSRewardPopUpView pPSRewardPopUpView) {
            this.f19269b = new WeakReference<>(pPSRewardPopUpView);
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void a(AppLocalDownloadTask appLocalDownloadTask) {
            PPSRewardPopUpView pPSRewardPopUpView;
            if (appLocalDownloadTask == null || (pPSRewardPopUpView = this.f19269b.get()) == null || pPSRewardPopUpView.f19257l == null || appLocalDownloadTask.getStatus() != 2) {
                return;
            }
            lw.b(f19268a, "download start, dismissView");
            pPSRewardPopUpView.b();
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void a(String str) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void a(String str, int i10) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void b(AppLocalDownloadTask appLocalDownloadTask) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void b(String str) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
        public void c(String str) {
        }
    }

    public PPSRewardPopUpView(Context context, int i10) {
        super(context);
        a(context, i10);
    }

    private void a(Context context, int i10) {
        this.f19248b = context;
        View viewInflate = View.inflate(context, R.layout.hiad_reward_popup, this);
        this.f19252f = viewInflate;
        viewInflate.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PPSRewardPopUpView.this.f19256k != null) {
                    PPSRewardPopUpView.this.f19256k.c();
                }
            }
        });
        this.f19254h = (ImageView) this.f19252f.findViewById(R.id.popup_icon);
        this.f19255i = (SixElementsView) this.f19252f.findViewById(R.id.popup_icon_six_elements);
        this.f19253g = (TextView) this.f19252f.findViewById(R.id.popup_download_btn);
        this.j = (TextView) this.f19252f.findViewById(R.id.abort_downlaod_btn);
        e();
    }

    public static void a(Context context, String str, ContentRecord contentRecord) {
        lw.b(f19247a, "report Type is " + str);
        new com.huawei.openalliance.ad.ppskit.aw(context).a(contentRecord, str);
    }

    private void a(ImageView imageView, String str) {
        if (TextUtils.isEmpty(str) || imageView == null) {
            return;
        }
        lw.b(f19247a, "load app icon:" + de.b(str));
        r.c(new AnonymousClass4(str, imageView));
    }

    private boolean c() {
        String str;
        Context context = this.f19248b;
        if (context instanceof Activity) {
            Activity activity = (Activity) context;
            if (!activity.isFinishing() && !activity.isDestroyed()) {
                return true;
            }
            str = "can't show dialog due to activity status!";
        } else {
            str = "context not activity";
        }
        lw.b(f19247a, str);
        return false;
    }

    private void d() {
        lw.b(f19247a, "refresh UI");
        this.f19255i.a(this.f19249c);
        if (ay.h(this.f19248b)) {
            this.f19253g.setTextSize(1, 30.0f);
            this.j.setTextSize(1, 30.0f);
        }
        this.f19251e = this.f19250d.getIconUrl();
        this.f19253g.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSRewardPopUpView.this.f19256k.a();
            }
        });
        this.j.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSRewardPopUpView.this.f19256k.b();
            }
        });
    }

    private void e() {
        AlertDialog alertDialogCreate = ai.a(this.f19248b).create();
        this.f19257l = alertDialogCreate;
        alertDialogCreate.setView(this.f19252f);
        this.f19257l.setCanceledOnTouchOutside(false);
        this.f19257l.getWindow().setDimAmount(0.2f);
    }

    public void a() {
        AlertDialog alertDialog;
        if (c()) {
            a(this.f19254h, this.f19251e);
            if (this.f19252f != null && (alertDialog = this.f19257l) != null) {
                alertDialog.show();
            }
            SixElementsView sixElementsView = this.f19255i;
            if (sixElementsView != null) {
                sixElementsView.a();
            }
        }
    }

    public void b() {
        if (this.f19252f == null || this.f19257l == null) {
            return;
        }
        lw.b(f19247a, "Dialog has been dismissed");
        if (this.f19257l.isShowing()) {
            this.f19257l.dismiss();
        }
        this.f19257l = null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iA = y.a(motionEvent);
            if (iA == 0) {
                this.f19258m = y.a(this, motionEvent);
            }
            if (1 == iA) {
                y.a(this, motionEvent, null, this.f19258m);
            }
        } catch (Throwable th2) {
            lw.c(f19247a, "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public MaterialClickInfo getClickInfo() {
        return this.f19258m;
    }

    public AlertDialog getDialog() {
        return this.f19257l;
    }

    public void setAdPopupData(ContentRecord contentRecord) {
        String str;
        if (contentRecord == null) {
            return;
        }
        try {
            lw.b(f19247a, "set popup data");
            this.f19249c = contentRecord;
            this.f19250d = contentRecord.P();
            d();
            com.huawei.openalliance.ad.ppskit.download.local.d.a().a(this.f19250d, new a(this));
        } catch (RuntimeException unused) {
            str = "setAdPopupData RuntimeException.";
            lw.c(f19247a, str);
        } catch (Exception unused2) {
            str = "setAdPopupData error.";
            lw.c(f19247a, str);
        }
    }

    public void setPopUpClickListener(yu yuVar) {
        this.f19256k = yuVar;
    }
}
