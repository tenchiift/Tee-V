package lb;

import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c implements b {

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final lb.a f27664a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g4.c f27665b;

        public a(lb.a aVar, g4.c cVar) {
            this.f27664a = aVar;
            this.f27665b = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            HashMap map = (HashMap) this.f27665b.f23118b;
            int size = map.size();
            lb.a aVar = this.f27664a;
            if (size > 0) {
                aVar.onSignalsCollected(new JSONObject(map).toString());
            } else {
                aVar.onSignalsCollected("");
            }
        }
    }
}
