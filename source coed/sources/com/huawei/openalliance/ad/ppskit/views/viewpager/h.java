package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes3.dex */
public class h extends ViewGroup.LayoutParams {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final int[] f19808a = {R.attr.layout_gravity};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f19809b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f19810c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    float f19811d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f19812e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f19813f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f19814g;

    public h() {
        super(-1, -1);
        this.f19811d = 0.0f;
    }

    public h(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19811d = 0.0f;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f19808a);
        this.f19810c = typedArrayObtainStyledAttributes.getInteger(0, 48);
        typedArrayObtainStyledAttributes.recycle();
    }
}
