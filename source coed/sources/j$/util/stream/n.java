package j$.util.stream;

import java.util.HashSet;
import java.util.Set;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.ToDoubleFunction;
import java.util.function.ToIntFunction;
import java.util.function.ToLongFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends i5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25212b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f25213c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(a aVar, m5 m5Var, int i10) {
        super(m5Var);
        this.f25212b = i10;
        this.f25213c = aVar;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(m5 m5Var) {
        super(m5Var);
        this.f25212b = 0;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        switch (this.f25212b) {
            case 0:
                if (!((Set) this.f25213c).contains(obj)) {
                    ((Set) this.f25213c).add(obj);
                    this.f25141a.accept(obj);
                }
                break;
            case 1:
                ((Consumer) ((s) this.f25213c).f25272t).accept(obj);
                this.f25141a.accept(obj);
                break;
            case 2:
                if (((Predicate) ((s) this.f25213c).f25272t).test(obj)) {
                    this.f25141a.accept(obj);
                }
                break;
            case 3:
                this.f25141a.accept(((Function) ((s) this.f25213c).f25272t).apply(obj));
                break;
            case 4:
                this.f25141a.accept(((ToIntFunction) ((v0) this.f25213c).f25333t).applyAsInt(obj));
                break;
            case 5:
                this.f25141a.accept(((ToLongFunction) ((g1) this.f25213c).f25117t).applyAsLong(obj));
                break;
            default:
                this.f25141a.accept(((ToDoubleFunction) ((x) this.f25213c).f25366t).applyAsDouble(obj));
                break;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public void c(long j) {
        switch (this.f25212b) {
            case 0:
                this.f25213c = new HashSet();
                this.f25141a.c(-1L);
                break;
            case 1:
            default:
                super.c(j);
                break;
            case 2:
                this.f25141a.c(-1L);
                break;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public void end() {
        switch (this.f25212b) {
            case 0:
                this.f25213c = null;
                this.f25141a.end();
                break;
            default:
                super.end();
                break;
        }
    }
}
