package q4;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class n implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ IOException f31257a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p f31258b;

    public n(p pVar, IOException iOException) {
        this.f31258b = pVar;
        this.f31257a = iOException;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p pVar = this.f31258b;
        pVar.f31269h.p(pVar.f31266e, this.f31257a);
    }
}
