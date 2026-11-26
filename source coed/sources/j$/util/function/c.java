package j$.util.function;

import java.util.function.Function;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements Function {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24945a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Function f24946b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Function f24947c;

    public /* synthetic */ c(Function function, Function function2, int i10) {
        this.f24945a = i10;
        this.f24946b = function;
        this.f24947c = function2;
    }

    public final /* synthetic */ Function andThen(Function function) {
        switch (this.f24945a) {
            case 0:
                break;
        }
        return Function$CC.$default$andThen(this, function);
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        switch (this.f24945a) {
            case 0:
                return this.f24947c.apply(this.f24946b.apply(obj));
            default:
                return this.f24946b.apply(this.f24947c.apply(obj));
        }
    }

    public final /* synthetic */ Function compose(Function function) {
        switch (this.f24945a) {
            case 0:
                break;
        }
        return Function$CC.$default$compose(this, function);
    }
}
