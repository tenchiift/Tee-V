package b8;

import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: loaded from: classes.dex */
public final class c implements a, IInterface {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final IBinder f4565a;

    public c(IBinder iBinder) {
        this.f4565a = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4565a;
    }
}
