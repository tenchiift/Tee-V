package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.views.ProgressButton;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedWifiAlertPlayButton extends ProgressButton {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f16637d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private c f16638e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private a f16639f;

    public interface a {
        void a();
    }

    public LinkedWifiAlertPlayButton(Context context) {
        super(context);
        a(context);
    }

    public LinkedWifiAlertPlayButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        a(context);
    }

    public LinkedWifiAlertPlayButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        a(context);
    }

    public LinkedWifiAlertPlayButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        a(context);
    }

    private void a(Context context) {
        this.f16637d = context;
        this.f16638e = new c(context);
    }

    public c getStyle() {
        return this.f16638e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.ProgressButton, android.view.View.OnClickListener
    public void onClick(View view) {
        a aVar = this.f16639f;
        if (aVar != null) {
            aVar.a();
        }
    }

    public void setCoverListener(a aVar) {
        this.f16639f = aVar;
    }

    public void setText(int i10) {
        super.setText(this.f16637d.getResources().getString(i10));
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.ProgressButton, com.huawei.openalliance.ad.ppskit.yj
    public void setTextColor(int i10) {
        super.setTextColor(i10);
    }
}
