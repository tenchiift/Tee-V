package com.huawei.openalliance.ad.ppskit;

import android.widget.CompoundButton;

/* JADX INFO: loaded from: classes3.dex */
public class zs implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20319a = "OAIDOnCheckedChangeListener";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private CompoundButton.OnCheckedChangeListener f20320b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f20321c = false;

    public zs(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.f20320b = onCheckedChangeListener;
    }

    public void a(boolean z10) {
        this.f20321c = z10;
    }

    public boolean a() {
        return this.f20321c;
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public void onCheckedChanged(CompoundButton compoundButton, boolean z10) {
        if (this.f20321c) {
            this.f20320b.onCheckedChanged(compoundButton, z10);
        } else {
            lw.b(f20319a, "not click able");
        }
    }
}
