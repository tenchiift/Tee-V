package j$.util.stream;

import j$.util.Spliterator;

/* JADX INFO: loaded from: classes2.dex */
public final class d4 extends w3 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25086h;

    public /* synthetic */ d4(int i10) {
        this.f25086h = i10;
    }

    @Override // j$.util.stream.w3
    public final r4 E0() {
        switch (this.f25086h) {
            case 0:
                return new v4();
            case 1:
                return new t4();
            case 2:
                return new w4();
            default:
                return new u4();
        }
    }

    @Override // j$.util.stream.w3, j$.util.stream.g8
    public final Object f(a aVar, Spliterator spliterator) {
        switch (this.f25086h) {
            case 0:
                return z6.SIZED.l(aVar.f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.f(aVar, spliterator);
            case 1:
                return z6.SIZED.l(aVar.f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.f(aVar, spliterator);
            case 2:
                return z6.SIZED.l(aVar.f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.f(aVar, spliterator);
            default:
                return z6.SIZED.l(aVar.f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.f(aVar, spliterator);
        }
    }

    @Override // j$.util.stream.w3, j$.util.stream.g8
    public final Object i(w3 w3Var, Spliterator spliterator) {
        switch (this.f25086h) {
            case 0:
                return z6.SIZED.l(((a) w3Var).f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.i(w3Var, spliterator);
            case 1:
                return z6.SIZED.l(((a) w3Var).f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.i(w3Var, spliterator);
            case 2:
                return z6.SIZED.l(((a) w3Var).f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.i(w3Var, spliterator);
            default:
                return z6.SIZED.l(((a) w3Var).f25024m) ? Long.valueOf(spliterator.getExactSizeIfKnown()) : (Long) super.i(w3Var, spliterator);
        }
    }

    @Override // j$.util.stream.w3, j$.util.stream.g8
    public final int v() {
        switch (this.f25086h) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
        }
        return z6.f25405r;
    }
}
