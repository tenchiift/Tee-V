package com.applovin.impl;

import android.content.Context;
import android.text.SpannableStringBuilder;
import android.text.SpannedString;
import com.applovin.sdk.R;

/* JADX INFO: loaded from: classes.dex */
public class q1 extends t2 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final r1 f7882n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final Context f7883o;

    public q1(r1 r1Var, Context context) {
        super(t2.c.DETAIL);
        this.f7882n = r1Var;
        this.f7883o = context;
        this.f8599c = r();
        this.f8600d = q();
    }

    private SpannedString q() {
        return new SpannedString("Displayed " + q7.a(this.f7882n.b(), true));
    }

    private SpannedString r() {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        spannableStringBuilder.append((CharSequence) this.f7882n.d());
        spannableStringBuilder.append((CharSequence) " - ");
        spannableStringBuilder.append((CharSequence) this.f7882n.f());
        return new SpannedString(spannableStringBuilder);
    }

    @Override // com.applovin.impl.t2
    public int d() {
        return o() ? R.drawable.applovin_ic_disclosure_arrow : super.h();
    }

    @Override // com.applovin.impl.t2
    public int e() {
        return this.f7883o.getColor(R.color.applovin_sdk_disclosureButtonColor);
    }

    @Override // com.applovin.impl.t2
    public boolean o() {
        return true;
    }
}
