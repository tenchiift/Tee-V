package lh;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes4.dex */
public abstract class b extends androidx.fragment.app.c {
    @Override // androidx.fragment.app.c
    public void C() {
        this.E = true;
        og.b0.m("pause_frg", P());
    }

    @Override // androidx.fragment.app.c
    public void D() {
        View view;
        this.E = true;
        if (Q() && (view = this.G) != null) {
            view.requestFocus();
        }
        og.b0.m("resume_frg", P());
    }

    public abstract String P();

    public boolean Q() {
        return !(this instanceof studio.scillarium.ottnavigator.c);
    }

    public int R() {
        return 0;
    }

    public boolean S() {
        return false;
    }

    @Override // androidx.fragment.app.c
    public View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        if (R() != 0) {
            return layoutInflater.inflate(R(), viewGroup, false);
        }
        return null;
    }
}
