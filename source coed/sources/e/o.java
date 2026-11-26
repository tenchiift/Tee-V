package e;

import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class o extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ u f21894a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(u uVar) {
        super(1);
        this.f21894a = uVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        Object objPrevious;
        u uVar = this.f21894a;
        dc.i<n> iVar = uVar.f21904b;
        ListIterator listIterator = iVar.listIterator(iVar.v());
        do {
            if (!listIterator.hasPrevious()) {
                objPrevious = null;
                break;
            }
            objPrevious = listIterator.previous();
        } while (!((n) objPrevious).f21891a);
        n nVar = (n) objPrevious;
        if (uVar.f21905c != null) {
            uVar.b();
        }
        uVar.f21905c = nVar;
        if (nVar != null) {
            nVar.d();
        }
        return cc.r.f5602a;
    }
}
