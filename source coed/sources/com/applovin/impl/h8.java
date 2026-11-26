package com.applovin.impl;

import android.app.Activity;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.View;
import android.view.animation.Animation;
import com.applovin.sdk.AppLovinSdkUtils;

/* JADX INFO: loaded from: classes.dex */
public class h8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6833a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6834b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final View f6835c;

    public h8(View view, com.applovin.impl.sdk.l lVar) {
        this.f6833a = lVar;
        this.f6834b = lVar.Q();
        this.f6835c = view;
    }

    public long a(j3 j3Var) {
        long j;
        if (com.applovin.impl.sdk.p.a()) {
            this.f6834b.a("ViewabilityTracker", "Checking visibility...");
        }
        Point pointB = p0.b(this.f6835c.getContext());
        if (this.f6835c.isShown()) {
            j = 0;
        } else {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View is hidden");
            }
            j = 2;
        }
        if (this.f6835c.getAlpha() < j3Var.m0()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View is transparent");
            }
            j |= 4;
        }
        Animation animation = this.f6835c.getAnimation();
        if (animation != null && animation.hasStarted() && !animation.hasEnded()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View is animating");
            }
            j |= 8;
        }
        if (this.f6835c.getParent() == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "No parent view found");
            }
            j |= 16;
        }
        int iPxToDp = AppLovinSdkUtils.pxToDp(this.f6835c.getContext(), this.f6835c.getWidth());
        if (iPxToDp < Math.min(j3Var.s0(), pointB.x)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View has width (" + iPxToDp + ") below threshold");
            }
            j |= 32;
        }
        int iPxToDp2 = AppLovinSdkUtils.pxToDp(this.f6835c.getContext(), this.f6835c.getHeight());
        if (iPxToDp2 < j3Var.o0()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View has height (" + iPxToDp2 + ") below threshold");
            }
            j |= 64;
        }
        Rect rect = new Rect(0, 0, pointB.x, pointB.y);
        int[] iArr = {-1, -1};
        this.f6835c.getLocationOnScreen(iArr);
        int i10 = iArr[0];
        Rect rect2 = new Rect(i10, iArr[1], this.f6835c.getWidth() + i10, this.f6835c.getHeight() + iArr[1]);
        if (!Rect.intersects(rect, rect2)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "Rect (" + rect2 + ") outside of screen's bounds (" + rect + ")");
            }
            j |= 128;
        }
        Activity activityB = this.f6833a.e().b();
        if (activityB != null && !g8.a(this.f6835c, activityB)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6834b.b("ViewabilityTracker", "View is not in top activity's view hierarchy");
            }
            j |= 256;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6834b.a("ViewabilityTracker", "Returning flags: " + Long.toBinaryString(j));
        }
        return j;
    }
}
