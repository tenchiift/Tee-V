package com.huawei.openalliance.ad.ppskit;

import android.view.MotionEvent;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zg implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f20293e = 255;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f20294f = "RewardCLOTL";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    float f20295a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    float f20296b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    float f20297c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    float f20298d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final PPSRewardView f20299g;

    public zg(PPSRewardView pPSRewardView) {
        this.f20299g = pPSRewardView;
    }

    private int a(MotionEvent motionEvent) {
        return motionEvent.getAction() & 255;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int iA = a(motionEvent);
        if (iA == 0) {
            this.f20295a = motionEvent.getX();
            this.f20296b = motionEvent.getY();
        }
        if (iA != 1) {
            return false;
        }
        this.f20297c = Math.abs(motionEvent.getX() - this.f20295a);
        float fAbs = Math.abs(motionEvent.getY() - this.f20296b);
        this.f20298d = fAbs;
        if (this.f20297c >= 30.0f || fAbs >= 30.0f) {
            return false;
        }
        lw.b(f20294f, "click action");
        if (this.f20299g.B() || !this.f20299g.o()) {
            return false;
        }
        this.f20299g.r();
        return false;
    }
}
