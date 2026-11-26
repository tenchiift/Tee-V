package i7;

import android.os.RemoteException;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n implements com.google.android.gms.common.api.internal.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ n f24456a = new n();

    @Override // com.google.android.gms.common.api.internal.l
    public final void accept(Object obj, Object obj2) throws RemoteException {
        o7.b bVar = c0.F;
        o7.e eVar = (o7.e) ((o7.h0) obj).v();
        eVar.u1(eVar.U0(), 19);
        ((TaskCompletionSource) obj2).setResult(Boolean.TRUE);
    }
}
