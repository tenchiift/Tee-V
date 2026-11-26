package j$.util.stream;

import java.util.function.IntFunction;
import java.util.function.LongFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 implements IntFunction, LongFunction {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public IntFunction f25205a;

    @Override // java.util.function.IntFunction
    public Object apply(int i10) {
        Object objApply = this.f25205a.apply(i10);
        if (objApply == null) {
            return null;
        }
        if (objApply instanceof IntStream) {
            return IntStream.Wrapper.convert((IntStream) objApply);
        }
        if (objApply instanceof java.util.stream.IntStream) {
            return IntStream.VivifiedWrapper.convert((java.util.stream.IntStream) objApply);
        }
        j$.util.g.a(objApply.getClass(), "java.util.stream.IntStream");
        throw null;
    }

    @Override // java.util.function.LongFunction
    public Object apply(long j) {
        return w3.Y(j, this.f25205a);
    }
}
