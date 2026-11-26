package com.google.android.material.textfield;

import android.text.Editable;
import android.view.View;
import android.widget.EditText;
import kg.g3;
import oh.b0;
import oh.d4;
import sh.i4;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12196a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f12197b;

    public /* synthetic */ a(Object obj, int i10) {
        this.f12196a = i10;
        this.f12197b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f12196a) {
            case 0:
                g gVar = (g) this.f12197b;
                EditText editText = gVar.f12207i;
                if (editText != null) {
                    Editable text = editText.getText();
                    if (text != null) {
                        text.clear();
                    }
                    gVar.p();
                    break;
                }
                break;
            case 1:
                ((b0) this.f12197b).d();
                break;
            case 2:
                ((d4) this.f12197b).T();
                break;
            case 3:
                PlayerHud playerHud = (PlayerHud) this.f12197b;
                PlayerActivity playerActivity = playerHud.f33768s;
                if (playerActivity == null) {
                    playerActivity = null;
                }
                nh.l lVar = playerActivity.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(g3.f26647a1.u(), null);
                PlayerActivity playerActivity2 = playerHud.f33768s;
                (playerActivity2 != null ? playerActivity2 : null).w(false);
                break;
            case 4:
                ((i4) this.f12197b).d();
                break;
            default:
                ((uh.g) this.f12197b).l();
                break;
        }
    }
}
