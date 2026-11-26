package o7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements com.google.android.gms.common.api.internal.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f29728a;

    public /* synthetic */ u(z zVar, String[] strArr) {
        this.f29728a = strArr;
    }

    public u(qd.d dVar, Iterable iterable, ld.h hVar) {
        this.f29728a = a1.h.h(iterable, new pd.n(dVar, hVar), new pd.o(dVar, hVar));
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        String[] strArr = (String[]) this.f29728a;
        y yVar = new y((TaskCompletionSource) obj2);
        h hVar = (h) ((a0) obj).v();
        Parcel parcelU0 = hVar.U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, yVar);
        parcelU0.writeStringArray(strArr);
        hVar.u1(parcelU0, 7);
    }
}
