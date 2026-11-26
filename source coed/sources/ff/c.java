package ff;

import android.os.Parcel;
import android.os.RemoteException;
import androidx.lifecycle.s;
import com.google.android.gms.common.api.internal.l;
import com.google.android.gms.internal.cast.c0;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Serializable;
import o7.a0;
import o7.x;
import o7.z;

/* JADX INFO: loaded from: classes.dex */
public final class c implements i, l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Serializable f22839a;

    public c(File file) {
        this.f22839a = file;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public /* synthetic */ c(z zVar, String[] strArr) {
        this.f22839a = strArr;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        String[] strArr = (String[]) this.f22839a;
        x xVar = new x((TaskCompletionSource) obj2);
        o7.h hVar = (o7.h) ((a0) obj).v();
        Parcel parcelU0 = hVar.U0();
        c0.c(parcelU0, xVar);
        parcelU0.writeStringArray(strArr);
        hVar.u1(parcelU0, 6);
    }

    @Override // ff.i
    public long getContentLength() {
        return ((File) this.f22839a).length();
    }

    @Override // ff.i
    public String getContentType() {
        return "application/octet-stream";
    }

    @Override // ff.i
    public void writeTo(OutputStream outputStream) throws IOException {
        FileInputStream fileInputStream = new FileInputStream((File) this.f22839a);
        try {
            s.g(fileInputStream, outputStream);
            fileInputStream.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(fileInputStream, th2);
                throw th3;
            }
        }
    }
}
