package l7;

import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.RemoteException;
import com.google.android.gms.internal.cast.a4;
import com.google.android.gms.internal.cast.e7;
import j7.x;

/* JADX INFO: loaded from: classes.dex */
public final class d extends AsyncTask {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final o7.b f27506c = new o7.b("FetchBitmapTask");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f27507a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f27508b;

    public d(Context context, int i10, int i11, b bVar) {
        g gVarL;
        this.f27508b = bVar;
        Context applicationContext = context.getApplicationContext();
        c cVar = new c(this);
        o7.b bVar2 = a4.f10897a;
        try {
            gVarL = a4.a(applicationContext.getApplicationContext()).L(new z7.b(this), cVar, i10, i11);
        } catch (RemoteException | x unused) {
            a4.f10897a.b("Unable to call %s on %s.", "newFetchBitmapTaskImpl", e7.class.getSimpleName());
            gVarL = null;
        }
        this.f27507a = gVarL;
    }

    @Override // android.os.AsyncTask
    public final /* bridge */ /* synthetic */ Object doInBackground(Object[] objArr) {
        Uri uri;
        g gVar;
        Uri[] uriArr = (Uri[]) objArr;
        if (uriArr.length == 1 && (uri = uriArr[0]) != null && (gVar = this.f27507a) != null) {
            try {
                return gVar.d(uri);
            } catch (RemoteException unused) {
                f27506c.b("Unable to call %s on %s.", "doFetch", g.class.getSimpleName());
            }
        }
        return null;
    }

    @Override // android.os.AsyncTask
    public final void onPostExecute(Object obj) {
        Bitmap bitmap = (Bitmap) obj;
        b bVar = this.f27508b;
        if (bVar != null) {
            a aVar = bVar.f27504e;
            if (aVar != null) {
                aVar.f(bitmap);
            }
            bVar.f27503d = null;
        }
    }
}
