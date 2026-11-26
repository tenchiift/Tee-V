package ka;

import android.content.Context;
import android.os.AsyncTask;
import cc.f;
import java.io.FileInputStream;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends AsyncTask {
    @Override // android.os.AsyncTask
    public final Object doInBackground(Object[] objArr) {
        FileInputStream fileInputStreamI;
        Context[] contextArr = (Context[]) objArr;
        System.currentTimeMillis();
        try {
            fileInputStreamI = a.i(contextArr[0]);
        } catch (Exception e10) {
            f.b("b", "doInBackground: exception : " + e10.getMessage());
            fileInputStreamI = null;
        }
        System.currentTimeMillis();
        if (fileInputStreamI == null) {
            return Boolean.FALSE;
        }
        k7.c.g(fileInputStreamI);
        return Boolean.TRUE;
    }

    @Override // android.os.AsyncTask
    public final void onPostExecute(Object obj) {
        if (((Boolean) obj).booleanValue()) {
            f.c("b", "onPostExecute: upate done");
        } else {
            f.b("b", "onPostExecute: upate failed");
        }
    }

    @Override // android.os.AsyncTask
    public final void onPreExecute() {
    }

    @Override // android.os.AsyncTask
    public final void onProgressUpdate(Object[] objArr) {
        f.c("b", "onProgressUpdate");
    }
}
