package jg;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.FragmentActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends lh.b {
    public th.m V;

    @Override // lh.b
    public final String P() {
        return "browse";
    }

    @Override // lh.b
    public final int R() {
        boolean z10 = vh.m1.f35931a;
        return vh.m1.y(K()) ? R.layout.d_list_browser_vertical : R.layout.d_list_browser;
    }

    @Override // lh.b
    public final boolean S() {
        th.m mVar = this.V;
        if (mVar == null) {
            mVar = null;
        }
        mVar.f34518b.d();
        return true;
    }

    @Override // lh.b, androidx.fragment.app.c
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewX = super.x(layoutInflater, viewGroup, bundle);
        FragmentActivity fragmentActivityK = K();
        th.c cVar = new th.c(K(), new eg.a(this, 1));
        cVar.f34531c = new ch.m(this, 1);
        this.V = new th.m((ViewGroup) viewX, fragmentActivityK, cVar, false);
        return viewX;
    }
}
