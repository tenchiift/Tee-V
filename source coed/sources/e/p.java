package e;

import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class p extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ u f21895a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(u uVar) {
        super(1);
        this.f21895a = uVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        Object objPrevious;
        b bVar = (b) obj;
        u uVar = this.f21895a;
        n nVar = uVar.f21905c;
        if (nVar == null) {
            dc.i<n> iVar = uVar.f21904b;
            ListIterator listIterator = iVar.listIterator(iVar.v());
            do {
                if (!listIterator.hasPrevious()) {
                    objPrevious = null;
                    break;
                }
                objPrevious = listIterator.previous();
            } while (!((n) objPrevious).f21891a);
            nVar = (n) objPrevious;
        }
        if (nVar != null) {
            nVar.c(bVar);
        }
        return cc.r.f5602a;
    }
}
