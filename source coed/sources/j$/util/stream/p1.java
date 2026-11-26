package j$.util.stream;

import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public final class p1 extends t1 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ u1 f25245c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Predicate f25246d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p1(u1 u1Var, Predicate predicate) {
        super(u1Var);
        this.f25245c = u1Var;
        this.f25246d = predicate;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        if (this.f25296a) {
            return;
        }
        boolean zTest = this.f25246d.test(obj);
        u1 u1Var = this.f25245c;
        if (zTest == u1Var.f25311a) {
            this.f25296a = true;
            this.f25297b = u1Var.f25312b;
        }
    }
}
