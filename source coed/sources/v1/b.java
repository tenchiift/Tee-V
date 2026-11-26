package v1;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends k {
    public abstract void d(a2.e eVar, T t10);

    public final void e(T t10) {
        a2.e eVarA = a();
        try {
            d(eVarA, t10);
            eVarA.f277b.executeInsert();
        } finally {
            c(eVarA);
        }
    }
}
