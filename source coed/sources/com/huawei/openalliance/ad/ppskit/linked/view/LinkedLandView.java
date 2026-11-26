package com.huawei.openalliance.ad.ppskit.linked.view;

import android.annotation.SuppressLint;
import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.activity.PPSActivity;
import com.huawei.openalliance.ad.ppskit.ll;
import com.huawei.openalliance.ad.ppskit.lm;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedLandView extends RelativeLayout implements com.huawei.openalliance.ad.ppskit.linked.view.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16604a = "LinkedLandView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ll f16605b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b f16606c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private List<View> f16607d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private LinkedAppDetailView f16608e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private LinkScrollView f16609f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private CustomEmuiActionBar f16610g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f16611h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final View.OnClickListener f16612i;
    private a j;

    public interface a {
        void a();

        void a(mh mhVar, int i10, int i11, int i12);
    }

    public LinkedLandView(Context context) {
        super(context);
        this.f16612i = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        };
        this.j = new a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a() {
                lw.a(LinkedLandView.f16604a, "onVideoComplete");
                if (LinkedLandView.this.f16605b == null || LinkedLandView.this.f16605b.R() != 1 || LinkedLandView.this.f16606c == null) {
                    return;
                }
                LinkedLandView.this.f16606c.e();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a(mh mhVar, int i10, int i11, int i12) {
                lw.c(LinkedLandView.f16604a, "onError");
                if (LinkedLandView.this.f16606c != null) {
                    LinkedLandView.this.f16606c.e();
                }
            }
        };
        b(context);
    }

    public LinkedLandView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f16612i = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        };
        this.j = new a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a() {
                lw.a(LinkedLandView.f16604a, "onVideoComplete");
                if (LinkedLandView.this.f16605b == null || LinkedLandView.this.f16605b.R() != 1 || LinkedLandView.this.f16606c == null) {
                    return;
                }
                LinkedLandView.this.f16606c.e();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a(mh mhVar, int i10, int i11, int i12) {
                lw.c(LinkedLandView.f16604a, "onError");
                if (LinkedLandView.this.f16606c != null) {
                    LinkedLandView.this.f16606c.e();
                }
            }
        };
        b(context);
    }

    public LinkedLandView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f16612i = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        };
        this.j = new a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a() {
                lw.a(LinkedLandView.f16604a, "onVideoComplete");
                if (LinkedLandView.this.f16605b == null || LinkedLandView.this.f16605b.R() != 1 || LinkedLandView.this.f16606c == null) {
                    return;
                }
                LinkedLandView.this.f16606c.e();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a(mh mhVar, int i11, int i12, int i13) {
                lw.c(LinkedLandView.f16604a, "onError");
                if (LinkedLandView.this.f16606c != null) {
                    LinkedLandView.this.f16606c.e();
                }
            }
        };
        b(context);
    }

    @SuppressLint({"NewApi"})
    public LinkedLandView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f16612i = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        };
        this.j = new a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a() {
                lw.a(LinkedLandView.f16604a, "onVideoComplete");
                if (LinkedLandView.this.f16605b == null || LinkedLandView.this.f16605b.R() != 1 || LinkedLandView.this.f16606c == null) {
                    return;
                }
                LinkedLandView.this.f16606c.e();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a
            public void a(mh mhVar, int i12, int i13, int i14) {
                lw.c(LinkedLandView.f16604a, "onError");
                if (LinkedLandView.this.f16606c != null) {
                    LinkedLandView.this.f16606c.e();
                }
            }
        };
        b(context);
    }

    private void a(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : list) {
            if (view instanceof LinkedLandVideoView) {
                ((LinkedLandVideoView) view).setCoverClickListener(this.f16612i);
            } else if (view != null) {
                view.setOnClickListener(this.f16612i);
            }
        }
    }

    private void b(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_linked_land_view, this);
        this.f16609f = (LinkScrollView) findViewById(R.id.hiad_landpage_scroll_view);
    }

    private void d() {
        this.f16605b = null;
        b bVar = this.f16606c;
        if (bVar != null) {
            bVar.a();
            this.f16606c.setLinkedLandView(null);
            this.f16606c.setLinkedNativeAd(null);
        }
        this.f16606c = null;
        e();
    }

    private void e() {
        List<View> list = this.f16607d;
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : this.f16607d) {
            if (view != null) {
                view.setOnClickListener(null);
            }
        }
        setOnClickListener(null);
    }

    private void f() {
        ArrayList arrayList = new ArrayList();
        b bVar = this.f16606c;
        if (bVar instanceof LinkedLandVideoView) {
            arrayList.add((LinkedLandVideoView) bVar);
        }
        this.f16607d = arrayList;
        a(arrayList);
    }

    private void setNativeVideoViewClickable(b bVar) {
        if (bVar instanceof LinkedLandVideoView) {
            ArrayList arrayList = new ArrayList();
            arrayList.add((LinkedLandVideoView) bVar);
            a(arrayList);
        }
    }

    public void a() {
        d();
    }

    public void a(Context context) {
        this.f16606c = new LinkedLandVideoView(context);
        ViewGroup viewGroup = (ViewGroup) findViewById(R.id.linked_native_view);
        b bVar = this.f16606c;
        if (bVar instanceof LinkedLandVideoView) {
            viewGroup.addView((LinkedLandVideoView) bVar);
            ((LinkedLandVideoView) this.f16606c).setVideoReleaseListener(this.j);
            this.f16606c.setLinkedLandView(this);
            this.f16606c.setLinkedNativeAd(this.f16605b);
            setNativeVideoViewClickable(this.f16606c);
            this.f16608e = this.f16606c.b();
        }
        f();
    }

    public void a(lm lmVar) {
        lw.a(f16604a, "registerLinkedAd");
        if (lmVar instanceof ll) {
            this.f16605b = (ll) lmVar;
            String strT = lmVar.t();
            b bVar = this.f16606c;
            if (bVar != null) {
                bVar.a(strT);
            }
            LinkedAppDetailView linkedAppDetailView = this.f16608e;
            if (linkedAppDetailView != null) {
                linkedAppDetailView.a(strT);
            }
        }
        a(getContext());
    }

    public void a(PPSWebView pPSWebView) {
        lw.a(f16604a, "registerPPSWebView");
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.linked_pps_web_view);
        if (pPSWebView != null && pPSWebView.getCustomEmuiActionBar() != null) {
            try {
                this.f16610g = pPSWebView.getCustomEmuiActionBar();
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
                layoutParams.addRule(10, -1);
                layoutParams.addRule(2, R.id.linked_native_view);
                addView(this.f16610g, layoutParams);
                this.f16610g.post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.2
                    @Override // java.lang.Runnable
                    public void run() {
                        LinkedLandView linkedLandView = LinkedLandView.this;
                        linkedLandView.f16611h = linkedLandView.f16610g.getHeight();
                        if (LinkedLandView.this.f16611h > 0) {
                            LinkedLandView.this.f16609f.setPaddingRelative(0, LinkedLandView.this.f16611h, 0, 0);
                        }
                    }
                });
            } catch (Throwable th2) {
                lw.c(f16604a, "setCustomActionBar error: %s", th2.getClass().getSimpleName());
            }
        }
        frameLayout.addView(pPSWebView);
        this.f16609f.setWebView(pPSWebView.findViewById(R.id.hiad_webview));
    }

    public void b() {
        b bVar = this.f16606c;
        if (bVar instanceof LinkedLandVideoView) {
            ((LinkedLandVideoView) bVar).o();
        }
    }

    public void c() {
        b bVar = this.f16606c;
        if (bVar != null) {
            ((LinkedLandVideoView) bVar).n();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f16604a, "onDetechedFromWindow");
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
    }

    public void setPlayModeChangeListener(PPSActivity.c cVar) {
        b bVar = this.f16606c;
        if (bVar instanceof LinkedLandVideoView) {
            ((LinkedLandVideoView) bVar).setPlayModeChangeListener(cVar);
        }
    }
}
