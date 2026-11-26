package oh;

import android.view.KeyEvent;
import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w2 implements View.OnKeyListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30679a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30680b;

    public /* synthetic */ w2(Object obj, int i10) {
        this.f30679a = i10;
        this.f30680b = obj;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
        switch (this.f30679a) {
            case 0:
                return ((Boolean) ((c3) this.f30680b).invoke(view, Integer.valueOf(i10), keyEvent)).booleanValue();
            default:
                sh.h hVar = (sh.h) this.f30680b;
                if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0 || i10 != 19) {
                    return false;
                }
                mh.p<sh.h.c> pVar = hVar.f32810g;
                if (pVar == null) {
                    pVar = null;
                }
                int size = pVar.f28487h.size();
                Integer numValueOf = Integer.valueOf(size);
                if (size <= 0) {
                    numValueOf = null;
                }
                if (numValueOf == null) {
                    return true;
                }
                mh.p<sh.h.c> pVar2 = hVar.f32810g;
                mh.p<sh.h.c> pVar3 = pVar2 == null ? null : pVar2;
                if (pVar2 == null) {
                    pVar2 = null;
                }
                pVar3.g(pVar2.f28487h.size() - 1);
                mh.p<sh.h.c> pVar4 = hVar.f32810g;
                (pVar4 != null ? pVar4 : null).f28489k.requestFocus();
                return true;
        }
    }
}
