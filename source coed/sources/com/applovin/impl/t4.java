package com.applovin.impl;

import android.content.Context;
import android.text.SpannedString;

/* JADX INFO: loaded from: classes.dex */
public class t4 extends t2 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final q0.a f8656n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final Context f8657o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final boolean f8658p;

    public t4(q0.a aVar, boolean z10, Context context) {
        super(t2.c.RIGHT_DETAIL);
        this.f8656n = aVar;
        this.f8657o = context;
        this.f8599c = new SpannedString(aVar.a());
        this.f8658p = z10;
    }

    @Override // com.applovin.impl.t2
    public SpannedString f() {
        return new SpannedString(this.f8656n.a(this.f8657o));
    }

    @Override // com.applovin.impl.t2
    public boolean o() {
        return false;
    }

    @Override // com.applovin.impl.t2
    public boolean p() {
        Boolean boolB = this.f8656n.b(this.f8657o);
        if (boolB != null) {
            return boolB.equals(Boolean.valueOf(this.f8658p));
        }
        return false;
    }
}
