package com.applovin.impl;

import android.view.View;
import android.widget.TextView;
import java.util.concurrent.Semaphore;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e9 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6534a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6535b;

    public /* synthetic */ e9(Object obj, int i10) {
        this.f6534a = i10;
        this.f6535b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f6534a;
        Object obj = this.f6535b;
        switch (i10) {
            case 0:
                ((f1) obj).a(view);
                break;
            case 1:
                PlayerHud playerHud = (PlayerHud) obj;
                nh.u uVar = playerHud.f33769t;
                if (!(uVar == null ? null : uVar).f29205r) {
                    Semaphore semaphore = vh.h0.f35876a;
                    if (uVar == null) {
                        uVar = null;
                    }
                    PlayerActivity playerActivity = playerHud.f33768s;
                    vh.h0.n(uVar, playerActivity != null ? playerActivity : null);
                } else {
                    boolean z10 = vh.m1.f35931a;
                    PlayerActivity playerActivity2 = playerHud.f33768s;
                    if (playerActivity2 == null) {
                        playerActivity2 = null;
                    }
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(playerActivity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                }
                break;
            case 2:
                sh.v vVar = (sh.v) obj;
                TextView textView = vVar.f33312f;
                if (textView == null) {
                    textView = null;
                }
                if (textView.getText().length() > 0) {
                    TextView textView2 = vVar.f33312f;
                    (textView2 != null ? textView2 : null).setText("");
                    vVar.a(false);
                }
                break;
            case 3:
                ((sh.r2) obj).c("dirs", true);
                break;
            default:
                ((uh.g) obj).f();
                break;
        }
    }
}
