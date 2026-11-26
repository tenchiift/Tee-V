package zc;

/* JADX INFO: loaded from: classes3.dex */
public class k0 extends a implements j0 {
    /* JADX WARN: Type inference failed for: r0v4, types: [T, java.lang.Object] */
    @Override // zc.j0
    public final T p() throws Throwable {
        Object objR = R();
        if (objR instanceof d1) {
            throw new IllegalStateException("This job has not completed yet");
        }
        if (objR instanceof s) {
            throw ((s) objR).f37558a;
        }
        return j.a(objR);
    }
}
