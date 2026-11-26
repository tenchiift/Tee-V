package com.huawei.openalliance.ad.ppskit.views.web;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PureNetworkLoadStatusView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f19828a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19829b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f19830c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f19831d = -2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19832g = "PureNetworkLoadStatusView";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final float f19833h = 0.4f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final float f19834i = 0.5f;
    private static final float j = 0.5f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final float f19835k = 0.33f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    String f19836e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View.OnClickListener f19837f;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f19838l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private b f19839m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ImageView f19840n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private TextView f19841o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private TextView f19842p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f19843q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19844r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f19845s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private a f19846t;
    private Integer u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private Integer f19847v;

    public interface a {
        void a(PureNetworkLoadStatusView pureNetworkLoadStatusView);
    }

    public interface b {
        void a(View view);
    }

    @OuterVisible
    public PureNetworkLoadStatusView(Context context) {
        super(context);
        this.f19838l = 1;
        this.f19837f = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PureNetworkLoadStatusView.this.f19839m == null) {
                    return;
                }
                PureNetworkLoadStatusView.this.f19839m.a(view);
            }
        };
        a();
    }

    @OuterVisible
    public PureNetworkLoadStatusView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19838l = 1;
        this.f19837f = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PureNetworkLoadStatusView.this.f19839m == null) {
                    return;
                }
                PureNetworkLoadStatusView.this.f19839m.a(view);
            }
        };
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23385c);
        try {
            this.f19836e = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
            a();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    private int a(View view, float f10) {
        int i10 = getContext().getResources().getDisplayMetrics().heightPixels;
        int height = (view.getHeight() + (((int) (i10 * f10)) - i10)) - (this.f19840n.getLayoutParams().height / 2);
        lw.a(f19832g, "topMargin:%s", Integer.valueOf(height));
        return height;
    }

    private void a() {
        lw.a(f19832g, "initView");
        boolean z10 = true;
        if (getChildCount() > 1) {
            throw new IllegalStateException("StatusView can host only one direct child");
        }
        Context context = getContext();
        boolean zK = ah.k(context);
        this.f19844r = zK;
        boolean z11 = !zK && ah.z(context);
        this.f19843q = z11;
        if (z11 && !ay.b(context)) {
            z10 = false;
        }
        this.f19845s = z10;
        final View viewInflate = LayoutInflater.from(context).inflate(R.layout.pure_webview_status_view, this);
        this.f19840n = (ImageView) viewInflate.findViewById(R.id.error_icon);
        this.f19841o = (TextView) viewInflate.findViewById(R.id.error_msg);
        this.f19842p = (TextView) viewInflate.findViewById(R.id.privacy_set_network);
        viewInflate.setOnClickListener(this.f19837f);
        viewInflate.post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.1
            @Override // java.lang.Runnable
            public void run() {
                PureNetworkLoadStatusView.this.a(viewInflate);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(View view) {
        if (getResources().getConfiguration().orientation == 1) {
            a(view, true);
            setButtonOnDeviceReDraw(true);
        } else {
            if (!this.f19844r) {
                a(view, false);
            }
            setButtonOnDeviceReDraw(false);
        }
    }

    private void a(View view, boolean z10) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f19840n.getLayoutParams();
        layoutParams.addRule(10);
        layoutParams.topMargin = z10 ? b(view) : c(view);
        this.f19840n.setLayoutParams(layoutParams);
    }

    private int b(View view) {
        if (this.u == null) {
            this.u = Integer.valueOf(a(view, f19833h));
        }
        return this.u.intValue();
    }

    private void b() {
        lw.a(f19832g, "displayError");
        this.f19838l = -1;
        setIconRes(false);
        this.f19840n.setVisibility(0);
        this.f19841o.setText(getResources().getString(this.f19843q ? R.string.hiad_net_error : R.string.hiad_page_load_failed));
        this.f19841o.setVisibility(0);
        this.f19842p.setVisibility(8);
    }

    private int c(View view) {
        if (this.f19847v == null) {
            this.f19847v = Integer.valueOf(a(view, 0.5f));
        }
        return this.f19847v.intValue();
    }

    private void c() {
        TextView textView;
        lw.a(f19832g, "displayNotNetwork");
        this.f19838l = -2;
        setIconRes(true);
        int i10 = 0;
        this.f19840n.setVisibility(0);
        this.f19841o.setText(this.f19836e);
        this.f19841o.setVisibility(0);
        if (this.f19845s) {
            this.f19842p.setOnClickListener(this.f19837f);
            this.f19842p.requestFocus();
            textView = this.f19842p;
        } else {
            textView = this.f19842p;
            i10 = 8;
        }
        textView.setVisibility(i10);
    }

    private void setButtonOnDeviceReDraw(boolean z10) {
        float f10;
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f19842p.getLayoutParams();
        if (!this.f19844r || !z10) {
            if (this.f19843q) {
                layoutParams.width = -2;
            } else {
                f10 = f19835k;
            }
            this.f19842p.setLayoutParams(layoutParams);
        }
        f10 = 0.5f;
        layoutParams.weight = f10;
        layoutParams.width = 0;
        this.f19842p.setLayoutParams(layoutParams);
    }

    private void setChildViewVisibility(int i10) {
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getId() == R.id.status_layout_main) {
                childAt.setVisibility(i10 == 0 ? 8 : 0);
            } else {
                childAt.setVisibility(i10);
            }
        }
    }

    private void setIconRes(boolean z10) {
        if (this.f19843q) {
            this.f19840n.setImageResource(R.drawable.hiad_network_error_tv);
        } else if (ah.e()) {
            this.f19840n.setImageResource(z10 ? R.drawable.opendevice_ic_search_network_emui10 : R.drawable.opendevice_ic_loading_failed_emui10);
        } else {
            this.f19840n.setImageResource(z10 ? R.drawable.opendevice_ic_search_network : R.drawable.opendevice_ic_loading_failed);
        }
    }

    public int getCurrentState() {
        return this.f19838l;
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        lw.a(f19832g, "onConfigurationChanged");
        if (this.f19838l == 0) {
            return;
        }
        removeAllViews();
        a();
        a aVar = this.f19846t;
        if (aVar != null) {
            aVar.a(this);
        }
        setState(this.f19838l);
    }

    public void setErrorText(String str) {
        this.f19836e = str;
    }

    public void setOnConfigurationChangedListener(a aVar) {
        this.f19846t = aVar;
    }

    public void setOnEmptyClickListener(b bVar) {
        this.f19839m = bVar;
    }

    public void setState(int i10) {
        lw.a(f19832g, "setState:%s", Integer.valueOf(i10));
        this.f19838l = i10;
        if (i10 == -2) {
            c();
        } else {
            if (i10 != -1) {
                if (i10 == 0 || i10 == 1) {
                    setChildViewVisibility(0);
                    return;
                }
                return;
            }
            b();
        }
        setChildViewVisibility(8);
    }
}
