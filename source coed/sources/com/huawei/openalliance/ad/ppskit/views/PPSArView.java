package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.RelativeLayout;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.IArSceneView;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.IModel;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.IModelListener;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView;
import com.huawei.openalliance.ad.ppskit.ay;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.hr;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.by;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSArView extends AutoScaleSizeRelativeLayout implements IModelListener, VideoView.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19029a = "PPSArView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19030b = "file:///android_asset/ar/sceneBackground.png";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final long f19031v = 500;
    private Handler A;
    private Runnable B;
    private ay C;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private RadioGroup f19032c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private RadioButton f19033d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private RadioButton f19034e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private IArSceneView f19035f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSArHorizontalScrollView f19036g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private hr f19037h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ImageView f19038i;
    private com.huawei.openalliance.ad.ppskit.inter.listeners.i j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f19039k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f19040l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ContentRecord f19041m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Context f19042n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private RelativeLayout f19043o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private View f19044p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private IModel f19045q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f19046r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f19047s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private List<com.huawei.openalliance.ad.ppskit.augreality.view.a> f19048t;
    private final String u;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f19049w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f19050x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f19051y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int f19052z;

    public PPSArView(Context context) {
        super(context);
        this.f19040l = false;
        this.f19048t = new ArrayList();
        this.u = "AR_LOAD_" + hashCode();
        this.f19052z = 0;
        this.A = new Handler() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.1
        };
        this.B = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.2
            @Override // java.lang.Runnable
            public void run() {
                int size = PPSArView.this.f19049w;
                if (PPSArView.this.e()) {
                    size = (PPSArView.this.f19048t.size() - PPSArView.this.f19049w) - 1;
                }
                if (size == 0) {
                    PPSArView.this.f19036g.scrollTo(0, 0);
                } else if (size > 0 && size < PPSArView.this.f19048t.size() - 1) {
                    PPSArView.this.f19036g.scrollTo((PPSArView.this.f19036g.getmChildViewWidth() * size) - ((PPSArView.this.f19036g.getmScreenWitdh() - PPSArView.this.f19036g.getmChildViewWidth()) / 2), 0);
                } else {
                    PPSArView.this.f19036g.scrollTo(((size + 1) * PPSArView.this.f19036g.getmChildViewWidth()) - PPSArView.this.f19036g.getmScreenWitdh(), 0);
                }
            }
        };
        a(context);
    }

    public PPSArView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19040l = false;
        this.f19048t = new ArrayList();
        this.u = "AR_LOAD_" + hashCode();
        this.f19052z = 0;
        this.A = new Handler() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.1
        };
        this.B = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.2
            @Override // java.lang.Runnable
            public void run() {
                int size = PPSArView.this.f19049w;
                if (PPSArView.this.e()) {
                    size = (PPSArView.this.f19048t.size() - PPSArView.this.f19049w) - 1;
                }
                if (size == 0) {
                    PPSArView.this.f19036g.scrollTo(0, 0);
                } else if (size > 0 && size < PPSArView.this.f19048t.size() - 1) {
                    PPSArView.this.f19036g.scrollTo((PPSArView.this.f19036g.getmChildViewWidth() * size) - ((PPSArView.this.f19036g.getmScreenWitdh() - PPSArView.this.f19036g.getmChildViewWidth()) / 2), 0);
                } else {
                    PPSArView.this.f19036g.scrollTo(((size + 1) * PPSArView.this.f19036g.getmChildViewWidth()) - PPSArView.this.f19036g.getmScreenWitdh(), 0);
                }
            }
        };
        a(context);
    }

    public PPSArView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19040l = false;
        this.f19048t = new ArrayList();
        this.u = "AR_LOAD_" + hashCode();
        this.f19052z = 0;
        this.A = new Handler() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.1
        };
        this.B = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.2
            @Override // java.lang.Runnable
            public void run() {
                int size = PPSArView.this.f19049w;
                if (PPSArView.this.e()) {
                    size = (PPSArView.this.f19048t.size() - PPSArView.this.f19049w) - 1;
                }
                if (size == 0) {
                    PPSArView.this.f19036g.scrollTo(0, 0);
                } else if (size > 0 && size < PPSArView.this.f19048t.size() - 1) {
                    PPSArView.this.f19036g.scrollTo((PPSArView.this.f19036g.getmChildViewWidth() * size) - ((PPSArView.this.f19036g.getmScreenWitdh() - PPSArView.this.f19036g.getmChildViewWidth()) / 2), 0);
                } else {
                    PPSArView.this.f19036g.scrollTo(((size + 1) * PPSArView.this.f19036g.getmChildViewWidth()) - PPSArView.this.f19036g.getmScreenWitdh(), 0);
                }
            }
        };
        a(context);
    }

    public PPSArView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19040l = false;
        this.f19048t = new ArrayList();
        this.u = "AR_LOAD_" + hashCode();
        this.f19052z = 0;
        this.A = new Handler() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.1
        };
        this.B = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.2
            @Override // java.lang.Runnable
            public void run() {
                int size = PPSArView.this.f19049w;
                if (PPSArView.this.e()) {
                    size = (PPSArView.this.f19048t.size() - PPSArView.this.f19049w) - 1;
                }
                if (size == 0) {
                    PPSArView.this.f19036g.scrollTo(0, 0);
                } else if (size > 0 && size < PPSArView.this.f19048t.size() - 1) {
                    PPSArView.this.f19036g.scrollTo((PPSArView.this.f19036g.getmChildViewWidth() * size) - ((PPSArView.this.f19036g.getmScreenWitdh() - PPSArView.this.f19036g.getmChildViewWidth()) / 2), 0);
                } else {
                    PPSArView.this.f19036g.scrollTo(((size + 1) * PPSArView.this.f19036g.getmChildViewWidth()) - PPSArView.this.f19036g.getmScreenWitdh(), 0);
                }
            }
        };
        a(context);
    }

    private void a() {
        if (lw.a()) {
            lw.a(f19029a, "init radio listener");
        }
        this.f19032c.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.4
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public void onCheckedChanged(RadioGroup radioGroup, int i10) {
                if (PPSArView.this.j == null) {
                    PPSArView.this.f19033d.setChecked(true);
                    PPSArView.this.f19034e.setChecked(false);
                    return;
                }
                if (i10 == PPSArView.this.f19033d.getId()) {
                    lw.b(PPSArView.f19029a, "3D selected");
                    StringBuilder sb2 = new StringBuilder("mArViewLitener:");
                    sb2.append(PPSArView.this.j == null);
                    lw.b(PPSArView.f19029a, sb2.toString());
                    lw.b(PPSArView.f19029a, "mArViewLitener:" + PPSArView.this.j.hashCode());
                    PPSArView.this.j.a("1");
                    if (PPSArView.this.f19035f != null) {
                        PPSArView.this.f19035f.setArMode(false);
                        PPSArView.this.f19040l = false;
                        if (PPSArView.this.f19046r.isEmpty()) {
                            return;
                        }
                        lw.b(PPSArView.f19029a, "model 3d");
                        PPSArView.this.b();
                        return;
                    }
                    return;
                }
                if (i10 != PPSArView.this.f19034e.getId()) {
                    lw.c(PPSArView.f19029a, "wrong button clicked");
                    return;
                }
                lw.b(PPSArView.f19029a, "AR selected");
                lw.b(PPSArView.f19029a, "mArViewLitener:" + PPSArView.this.j.hashCode());
                PPSArView.this.j.a("2");
                if (PPSArView.this.f19035f == null || PPSArView.this.f19040l) {
                    return;
                }
                PPSArView.this.f19035f.setArMode(true);
                PPSArView.this.f19040l = true;
                if (PPSArView.this.f19046r.isEmpty()) {
                    return;
                }
                lw.b(PPSArView.f19029a, "model ar");
                PPSArView.this.b();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10) {
        if (this.f19039k != i10) {
            this.f19039k = i10;
            b();
        }
    }

    private void a(Context context) {
        View.inflate(context, R.layout.hiad_ar_layout, this);
        this.f19042n = context;
        this.f19043o = (RelativeLayout) findViewById(R.id.arScenceLayout);
        this.f19032c = (RadioGroup) findViewById(R.id.arBtnGroup);
        this.f19033d = (RadioButton) findViewById(R.id.ar_btn_3d);
        this.f19034e = (RadioButton) findViewById(R.id.ar_btn_ar);
        this.f19038i = (ImageView) findViewById(R.id.ar_ad_close);
        this.f19036g = (PPSArHorizontalScrollView) findViewById(R.id.scrollItemLayout);
        this.f19038i.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSArView.this.d();
            }
        });
        this.C = new ao(this.f19042n);
        a();
        c();
    }

    private void a(IArSceneView iArSceneView, List<com.huawei.openalliance.ad.ppskit.augreality.view.a> list, Map<String, String> map, boolean z10) {
        iArSceneView.setModelListener(this);
        iArSceneView.setPlaneVisible(true);
        for (int i10 = 0; i10 < list.size(); i10++) {
            if ("1".equals(this.f19048t.get(i10).h())) {
                this.f19052z = i10;
                break;
            }
        }
        int i11 = this.f19049w;
        if (i11 == 0) {
            i11 = this.f19052z;
        }
        this.f19049w = i11;
        this.f19051y = i11;
        this.f19039k = i11;
        this.f19046r = this.f19048t.size() == 0 ? "" : this.f19048t.get(this.f19049w).a();
        String strG = this.f19048t.size() == 0 ? f19030b : this.f19048t.get(this.f19049w).g();
        this.f19047s = strG;
        if (!com.huawei.openalliance.ad.ppskit.utils.ao.c(com.huawei.openalliance.ad.ppskit.utils.ao.a(Uri.parse(strG)))) {
            this.f19047s = f19030b;
        }
        iArSceneView.loadModel(this.f19046r, (Object) null);
        iArSceneView.setBackground(this.f19047s);
        this.f19044p = iArSceneView.getView();
        IArSceneView iArSceneView2 = this.f19035f;
        if (z10) {
            iArSceneView2.setArMode(this.f19040l);
        } else {
            iArSceneView2.setArMode(false);
        }
        this.f19043o.addView(this.f19044p, 0);
        a(list, map);
    }

    private void a(List<com.huawei.openalliance.ad.ppskit.augreality.view.a> list, Map<String, String> map) {
        com.huawei.openalliance.ad.ppskit.augreality.view.b bVar = new com.huawei.openalliance.ad.ppskit.augreality.view.b(getContext(), list, this.f19041m, map);
        if (Build.VERSION.SDK_INT >= 23) {
            this.f19036g.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.6
                @Override // android.view.View.OnScrollChangeListener
                public void onScrollChange(View view, int i10, int i11, int i12, int i13) {
                    if (PPSArView.this.e()) {
                        PPSArView pPSArView = PPSArView.this;
                        pPSArView.f19050x = ((pPSArView.f19036g.getmScreenWitdh() / 2) + i10) / PPSArView.this.f19036g.getmChildViewWidth();
                        PPSArView pPSArView2 = PPSArView.this;
                        pPSArView2.f19049w = (pPSArView2.f19048t.size() - PPSArView.this.f19050x) - 1;
                        if (PPSArView.this.f19049w == PPSArView.this.f19051y) {
                            return;
                        }
                    } else {
                        PPSArView pPSArView3 = PPSArView.this;
                        pPSArView3.f19050x = ((pPSArView3.f19036g.getmScreenWitdh() / 2) + i10) / PPSArView.this.f19036g.getmChildViewWidth();
                        PPSArView pPSArView4 = PPSArView.this;
                        pPSArView4.f19049w = pPSArView4.f19050x;
                        if (PPSArView.this.f19049w == PPSArView.this.f19051y) {
                            return;
                        }
                    }
                    PPSArView pPSArView5 = PPSArView.this;
                    pPSArView5.f19051y = pPSArView5.f19049w;
                    PPSArView pPSArView6 = PPSArView.this;
                    pPSArView6.a(pPSArView6.f19049w);
                }
            });
        }
        this.f19036g.a(bVar);
        this.f19036g.setClickItemKListener(new PPSArHorizontalScrollView.a() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.7
            @Override // com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView.a
            public void a(int i10) {
                if (PPSArView.this.f19039k != i10) {
                    PPSArView.this.f19039k = i10;
                    PPSArView.this.b();
                }
            }
        });
        this.A.postDelayed(this.B, 300L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (this.f19048t.size() == 0) {
            return;
        }
        by.a(this.u);
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSArView.5
            @Override // java.lang.Runnable
            public void run() {
                PPSArView.this.f19035f.removeModel(PPSArView.this.f19045q);
                PPSArView.this.f19045q = null;
                lw.a(PPSArView.f19029a, "load model, position:%s", Integer.valueOf(PPSArView.this.f19039k));
                PPSArView pPSArView = PPSArView.this;
                pPSArView.f19046r = ((com.huawei.openalliance.ad.ppskit.augreality.view.a) pPSArView.f19048t.get(PPSArView.this.f19039k)).a();
                PPSArView pPSArView2 = PPSArView.this;
                pPSArView2.f19047s = ((com.huawei.openalliance.ad.ppskit.augreality.view.a) pPSArView2.f19048t.get(PPSArView.this.f19039k)).g();
                if (!com.huawei.openalliance.ad.ppskit.utils.ao.c(com.huawei.openalliance.ad.ppskit.utils.ao.a(Uri.parse(PPSArView.this.f19047s)))) {
                    PPSArView.this.f19047s = PPSArView.f19030b;
                }
                PPSArView.this.f19035f.loadModel(PPSArView.this.f19046r, (Object) null);
                PPSArView.this.f19035f.setBackground(PPSArView.this.f19047s);
            }
        }, this.u, 500L);
    }

    private void c() {
        this.f19037h = new hr(this.f19042n, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        if (this.j != null) {
            lw.b(f19029a, "handleCloseAd");
            this.j.g();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean e() {
        return TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1;
    }

    public void a(ContentRecord contentRecord, IArSceneView iArSceneView, List<com.huawei.openalliance.ad.ppskit.augreality.view.a> list, int i10, Map<String, String> map, boolean z10) {
        this.f19041m = contentRecord;
        this.f19037h.a(contentRecord);
        this.f19048t = list;
        this.f19035f = iArSceneView;
        this.f19049w = i10;
        a(iArSceneView, list, map, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void b(boolean z10) {
        if (z10) {
            return;
        }
        lw.b(f19029a, "WIFI NOT CONNECTED");
    }

    public int getmCurrentIndex() {
        return this.f19049w;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.VideoView.f
    public void l() {
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        lw.b(f19029a, "onAttachedToWindow");
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f19029a, "onDetechedFromWindow");
    }

    public void onModelError(int i10, String str) {
        lw.c(f19029a, "model error, msg:" + str);
        this.C.d(this.f19041m.ac(), this.f19041m, str);
    }

    public void onModelLoaded(IModel iModel) {
        this.f19045q = iModel;
    }

    public void onModelPlacedOnArPlane(IModel iModel) {
        lw.b(f19029a, "onModelPlaced() called.");
    }

    public void onModelSelected(IModel iModel) {
        lw.b(f19029a, "model is selected");
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
    }

    public void setOnArViewLitener(com.huawei.openalliance.ad.ppskit.inter.listeners.i iVar) {
        lw.b(f19029a, "arViewLitener:" + iVar.hashCode());
        this.j = iVar;
    }

    public void setmCurrentIndex(int i10) {
        this.f19049w = i10;
    }
}
