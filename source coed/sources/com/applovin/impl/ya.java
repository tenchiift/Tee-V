package com.applovin.impl;

import android.app.Activity;
import android.view.View;
import java.util.Arrays;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import studio.scillarium.ottnavigator.ui.views.FollowingShowView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ya implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8969b;

    public /* synthetic */ ya(Object obj, int i10) {
        this.f8968a = i10;
        this.f8969b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f8968a;
        boolean z10 = true;
        Object obj = this.f8969b;
        switch (i10) {
            case 0:
                ((r) obj).a(view);
                break;
            case 1:
                ((ag.e) obj).invoke(view);
                break;
            case 2:
                new sh.a((og.a0.a) dc.s.b0(og.a0.f29884c), null, null, 12).m((Activity) obj);
                break;
            case 3:
                FollowingShowView followingShowView = (FollowingShowView) obj;
                nh.u uVar = followingShowView.f33702d;
                if (!(uVar == null ? null : uVar).f29205r) {
                    nh.u uVar2 = uVar == null ? null : uVar;
                    if (uVar == null) {
                        uVar = null;
                    }
                    sh.o0 o0Var = new sh.o0(uVar2, 5, null, uVar.f29190b, 12);
                    nh.u uVar3 = followingShowView.f33702d;
                    if (uVar3 == null) {
                        uVar3 = null;
                    }
                    o0Var.a(uVar3.f29189a);
                    nh.u uVar4 = followingShowView.f33702d;
                    (uVar4 != null ? uVar4 : null).f29189a.w(false);
                } else {
                    boolean z11 = vh.m1.f35931a;
                    if (uVar == null) {
                        uVar = null;
                    }
                    PlayerActivity playerActivity = uVar.f29189a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(playerActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                }
                break;
            case 4:
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = ((sh.i0) obj).f32898a.f29189a.u;
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = channelInfoQuickSwitchView != null ? channelInfoQuickSwitchView : null;
                channelInfoQuickSwitchView2.getClass();
                ag.g0.d(new rh.c(channelInfoQuickSwitchView2, z10));
                break;
            case 5:
                int i11 = 13;
                new kg.s2(false, new kg.b2(14), null, null, null, null, null, null, null, null, null, null, null, Arrays.asList(new kg.z0(false, new kg.u1(16), null, null, null, null, null, kg.g3.f26719n3, null, null, null, null, null, null, null, null, false, null, false, false, false, false, 8388477), new kg.z0(false, new kg.y1(15), null, null, new ah.g4(26), null, null, kg.g3.f26713m3, null, new kg.j2(11), null, null, null, null, null, null, false, null, false, false, false, false, 8387949), new kg.z0(false, new kg.m2(10), null, null, null, null, null, null, kg.f3.f26636x, null, null, null, null, null, null, null, false, null, false, false, false, false, 8388349), new kg.z0(false, new kg.v1(15), null, null, null, null, null, kg.g3.f26707l3, null, null, null, null, null, null, new kg.c2(i11), null, false, null, false, false, false, false, 8372093), new kg.z0(false, new kg.i2(i11), null, null, null, null, null, null, kg.f3.f26635w, null, null, null, null, null, null, null, false, null, false, false, false, false, 8388349)), null, null, false, null, false, false, false, false, 8380413).a(((sh.r2) obj).f33215a, null);
                break;
            default:
                ((th.m) obj).f34518b.f34529a.invoke();
                break;
        }
    }
}
