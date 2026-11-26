package com.huawei.openalliance.ad.ppskit.views.web;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class NetworkLoadStatusView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f19816a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19817b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f19818c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f19819d = -2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19820g = "NetworkLoadStatusView";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    String f19821e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View.OnClickListener f19822f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f19823h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private a f19824i;
    private ImageView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private TextView f19825k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Button f19826l;

    public interface a {
        void onClick(View view);
    }

    @OuterVisible
    public NetworkLoadStatusView(Context context) {
        super(context);
        this.f19823h = 1;
        this.f19822f = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (NetworkLoadStatusView.this.f19824i == null) {
                    return;
                }
                NetworkLoadStatusView.this.f19824i.onClick(view);
            }
        };
        a();
    }

    @OuterVisible
    public NetworkLoadStatusView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19823h = 1;
        this.f19822f = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (NetworkLoadStatusView.this.f19824i == null) {
                    return;
                }
                NetworkLoadStatusView.this.f19824i.onClick(view);
            }
        };
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23385c);
        try {
            this.f19821e = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
            a();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    private void a() {
        ImageView imageView;
        int i10;
        if (getChildCount() > 1) {
            throw new IllegalStateException("StatusView can host only one direct child");
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.webview_status_view, this);
        this.j = (ImageView) viewInflate.findViewById(R.id.nonwifi);
        if (ah.e()) {
            imageView = this.j;
            i10 = R.drawable.opendevice_ic_wlan_emui10;
        } else {
            imageView = this.j;
            i10 = R.drawable.opendevice_ic_wlan;
        }
        imageView.setImageResource(i10);
        this.f19825k = (TextView) viewInflate.findViewById(R.id.network_tip);
        Button button = (Button) viewInflate.findViewById(R.id.privacy_set_network);
        this.f19826l = button;
        button.requestFocus();
        viewInflate.setOnClickListener(this.f19822f);
    }

    private void b() {
        lw.a(f19820g, "displayError");
        this.f19823h = -1;
        this.j.setVisibility(0);
        this.f19825k.setVisibility(0);
        this.f19825k.setText(this.f19821e);
        this.f19826l.setVisibility(8);
    }

    private void c() {
        lw.a(f19820g, "displayNotNetwork");
        this.f19823h = -2;
        this.j.setVisibility(0);
        this.f19825k.setVisibility(0);
        this.f19826l.setVisibility(0);
        this.f19826l.setOnClickListener(this.f19822f);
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

    public int getCurrentState() {
        return this.f19823h;
    }

    public void setErrorText(String str) {
        this.f19821e = str;
    }

    public void setOnEmptyClickListener(a aVar) {
        this.f19824i = aVar;
    }

    public void setState(int i10) {
        lw.a(f19820g, "setState:%s", Integer.valueOf(i10));
        this.f19823h = i10;
        if (i10 == -2) {
            c();
        } else {
            if (i10 != -1) {
                if (i10 != 0) {
                    return;
                }
                setChildViewVisibility(0);
                return;
            }
            b();
        }
        setChildViewVisibility(8);
    }
}
