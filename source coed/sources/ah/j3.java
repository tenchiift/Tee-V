package ah;

import androidx.fragment.app.FragmentActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class j3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f860b;

    public /* synthetic */ j3(Object obj, int i10) {
        this.f859a = i10;
        this.f860b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f859a;
        Object obj = this.f860b;
        switch (i10) {
            case 0:
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = vh.m1.o((FragmentActivity) obj);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.k0(cVarO, false, true, 1);
                }
                return cc.r.f5602a;
            case 1:
                return (String) obj;
            default:
                ((oh.h3) obj).r();
                return cc.r.f5602a;
        }
    }
}
