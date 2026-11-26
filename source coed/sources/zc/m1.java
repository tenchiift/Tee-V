package zc;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public class m1 extends p1 implements q {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f37530c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Code duplicated, block: B:27:0x0043  */
    public m1() {
        super(true);
        boolean z10 = true;
        U(null);
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = p1.f37536b;
        m mVar = (m) atomicReferenceFieldUpdater.get(this);
        n nVar = mVar instanceof n ? (n) mVar : null;
        if (nVar == null) {
            z10 = false;
            break;
        }
        p1 p1Var = nVar.f37533d;
        p1Var = p1Var == null ? null : p1Var;
        if (p1Var == null) {
            z10 = false;
            break;
        }
        while (!p1Var.O()) {
            m mVar2 = (m) atomicReferenceFieldUpdater.get(p1Var);
            n nVar2 = mVar2 instanceof n ? (n) mVar2 : null;
            if (nVar2 != null) {
                p1Var = nVar2.f37533d;
                if (p1Var == null) {
                    p1Var = null;
                }
                if (p1Var == null) {
                }
            }
            z10 = false;
        }
        this.f37530c = z10;
    }

    @Override // zc.p1
    public final boolean O() {
        return this.f37530c;
    }

    @Override // zc.p1
    public final boolean P() {
        return true;
    }
}
