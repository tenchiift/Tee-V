package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.de;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class CustomEmuiActionBar extends RelativeLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private TextView f18943a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ImageView f18944b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ImageView f18945c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f18946d;

    public interface a {
        void g();

        void onMenuBtnClick(View view);
    }

    public CustomEmuiActionBar(Context context, boolean z10) {
        super(context);
        setBackgroundColor(Color.rgb(0, 151, 168));
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.hiad_8_dp);
        setPadding(dimensionPixelSize, ay.a(context) + dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
        a(context, z10);
        a();
    }

    private void a() {
        ImageView imageView = this.f18945c;
        if (imageView != null) {
            imageView.setOnClickListener(this);
        }
        ImageView imageView2 = this.f18944b;
        if (imageView2 != null) {
            imageView2.setOnClickListener(this);
        }
    }

    private void a(Context context, boolean z10) {
        LayoutInflater.from(context).inflate(R.layout.hiad_custom_emui_action_bar, this);
        this.f18945c = (ImageView) findViewById(R.id.hiad_id_back_btn);
        this.f18943a = (TextView) findViewById(R.id.hiad_id_title_tv);
        ImageView imageView = (ImageView) findViewById(R.id.hiad_id_menu_btn);
        this.f18944b = imageView;
        if (imageView != null) {
            imageView.setVisibility(z10 ? 0 : 4);
        }
    }

    public void a(boolean z10) {
        TextView textView = this.f18943a;
        if (textView != null) {
            textView.setVisibility(z10 ? 0 : 4);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        a aVar = this.f18946d;
        if (aVar != null) {
            if (view == this.f18945c) {
                aVar.g();
                return;
            }
            ImageView imageView = this.f18944b;
            if (view == imageView) {
                aVar.onMenuBtnClick(imageView);
            }
        }
    }

    public void setCallBack(a aVar) {
        this.f18946d = aVar;
    }

    public void setTitle(String str) {
        if (this.f18943a == null || de.a(str)) {
            return;
        }
        this.f18943a.setText(str);
    }
}
