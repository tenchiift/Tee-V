package va;

import android.os.AsyncTask;
import t3.h;

/* JADX INFO: loaded from: classes3.dex */
public abstract class b extends AsyncTask<Object, Void, String> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h f35369a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f35370b;

    public interface a {
    }

    public b(a aVar) {
        this.f35370b = aVar;
    }

    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(String str) {
        h hVar = this.f35369a;
        if (hVar != null) {
            hVar.f34108c = null;
            hVar.a();
        }
    }
}
