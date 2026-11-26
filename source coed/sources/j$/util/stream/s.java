package j$.util.stream;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends d5 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25271s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Object f25272t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(a aVar, int i10, Object obj, int i11) {
        super(aVar, i10);
        this.f25271s = i11;
        this.f25272t = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(e5 e5Var, Consumer consumer) {
        super(e5Var, 0);
        this.f25271s = 3;
        this.f25272t = consumer;
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25271s) {
            case 0:
                return new r(this, m5Var, 0);
            case 1:
                return new u0(this, m5Var, 0);
            case 2:
                return new d1(this, m5Var, 0);
            case 3:
                return new n(this, m5Var, 1);
            case 4:
                return new n(this, m5Var, 2);
            case 5:
                return new n(this, m5Var, 3);
            default:
                return new m(this, m5Var);
        }
    }
}
