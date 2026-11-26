package com.applovin.impl;

import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class s2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public TextView f8084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public TextView f8085b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ImageView f8086c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ImageView f8087d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private t2 f8088e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f8089f;

    public int a() {
        return this.f8089f;
    }

    public void a(int i10) {
        this.f8089f = i10;
    }

    public void a(t2 t2Var) {
        this.f8088e = t2Var;
        this.f8084a.setText(t2Var.k());
        this.f8084a.setTextColor(t2Var.l());
        if (this.f8085b != null) {
            if (TextUtils.isEmpty(t2Var.f())) {
                this.f8085b.setVisibility(8);
            } else {
                this.f8085b.setTypeface(null, 0);
                this.f8085b.setVisibility(0);
                this.f8085b.setText(t2Var.f());
                this.f8085b.setTextColor(t2Var.g());
                if (t2Var.p()) {
                    this.f8085b.setTypeface(null, 1);
                }
            }
        }
        if (this.f8086c != null) {
            if (t2Var.h() > 0) {
                this.f8086c.setImageResource(t2Var.h());
                this.f8086c.setColorFilter(t2Var.i());
                this.f8086c.setVisibility(0);
            } else {
                this.f8086c.setVisibility(8);
            }
        }
        if (this.f8087d != null) {
            if (t2Var.d() <= 0) {
                this.f8087d.setVisibility(8);
                return;
            }
            this.f8087d.setImageResource(t2Var.d());
            this.f8087d.setColorFilter(t2Var.e());
            this.f8087d.setVisibility(0);
        }
    }

    public t2 b() {
        return this.f8088e;
    }
}
