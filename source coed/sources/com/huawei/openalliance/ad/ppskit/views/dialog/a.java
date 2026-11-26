package com.huawei.openalliance.ad.ppskit.views.dialog;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowManager;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class a extends AlertDialog {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final long f19608b = 500;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f19609a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f19610c;

    public a(Context context) {
        super(context);
        this.f19609a = true;
        this.f19610c = 0L;
    }

    public a(Context context, int i10) {
        super(context, i10);
        this.f19609a = true;
        this.f19610c = 0L;
    }

    public a(Context context, boolean z10, DialogInterface.OnCancelListener onCancelListener) {
        super(context, z10, onCancelListener);
        this.f19609a = true;
        this.f19610c = 0L;
        setCancelable(z10);
    }

    public void a() {
        this.f19609a = false;
    }

    public boolean b() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f19610c < 500) {
            return true;
        }
        this.f19610c = jCurrentTimeMillis;
        return false;
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Window window = getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.gravity = 80;
        window.setAttributes(attributes);
        window.setBackgroundDrawableResource(R.color.hiad_0_percent_black);
        setCancelable(false);
    }

    @Override // android.app.Dialog
    public void show() {
        if (!isShowing() && this.f19609a) {
            super.show();
        }
    }
}
