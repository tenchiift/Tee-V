package com.huawei.openalliance.ad.ppskit.views.dialog;

import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.View;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.inter.listeners.j;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class c extends a implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private TextView f19616a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private TextView f19617b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private j f19618c;

    public c(Context context) {
        super(context);
    }

    public c(Context context, int i10) {
        super(context, i10);
    }

    public c(Context context, boolean z10, DialogInterface.OnCancelListener onCancelListener) {
        super(context, z10, onCancelListener);
    }

    private void c() {
        this.f19616a = (TextView) findViewById(R.id.permission_setting_cancel);
        this.f19617b = (TextView) findViewById(R.id.permission_setting_go);
    }

    private void d() {
        TextView textView = this.f19616a;
        if (textView != null) {
            textView.setOnClickListener(this);
        }
        TextView textView2 = this.f19617b;
        if (textView2 != null) {
            textView2.setOnClickListener(this);
        }
    }

    public void a(j jVar) {
        this.f19618c = jVar;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        j jVar = this.f19618c;
        if (jVar != null) {
            if (view == this.f19616a) {
                jVar.h();
            } else if (view != this.f19617b) {
                return;
            } else {
                jVar.i();
            }
            dismiss();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dialog.a, android.app.AlertDialog, android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.hiad_dialog_permission_setting);
        c();
        d();
    }
}
