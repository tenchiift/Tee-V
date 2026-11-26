package q0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g implements s0.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f31108a;

    public g(String str) {
        this.f31108a = str;
    }

    @Override // s0.b
    public final void accept(Object obj) {
        h.a aVar = (h.a) obj;
        synchronized (h.f31111c) {
            try {
                v.g<String, ArrayList<s0.b<h.a>>> gVar = h.f31112d;
                ArrayList arrayList = (ArrayList) gVar.get(this.f31108a);
                if (arrayList == null) {
                    return;
                }
                gVar.remove(this.f31108a);
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    ((s0.b) arrayList.get(i10)).accept(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
