package j$.util.stream;

import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.BinaryOperator;
import java.util.function.ObjDoubleConsumer;
import java.util.function.ObjIntConsumer;
import java.util.function.ObjLongConsumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class b4 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25042h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25043i;
    public final /* synthetic */ Object j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f25044k;

    public /* synthetic */ b4(a7 a7Var, Object obj, Object obj2, Object obj3, int i10) {
        this.f25042h = i10;
        this.j = obj;
        this.f25044k = obj2;
        this.f25043i = obj3;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        switch (this.f25042h) {
            case 0:
                return new y3((Supplier) this.f25043i, (ObjLongConsumer) this.f25044k, (p) this.j);
            case 1:
                return new e4((Supplier) this.f25043i, (ObjDoubleConsumer) this.f25044k, (p) this.j);
            case 2:
                return new g4(this.f25043i, (BiFunction) this.f25044k, (BinaryOperator) this.j);
            case 3:
                return new k4((Supplier) this.f25043i, (BiConsumer) this.f25044k, (BiConsumer) this.j);
            default:
                return new o4((Supplier) this.f25043i, (ObjIntConsumer) this.f25044k, (p) this.j);
        }
    }
}
