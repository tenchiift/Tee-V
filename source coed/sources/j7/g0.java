package j7;

import android.os.Parcel;
import android.os.RemoteException;
import studio.scillarium.ottnavigator.ui.CastProxy;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends com.google.android.gms.internal.cast.o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c5.o f25601a;

    public g0(c5.o oVar) {
        super("com.google.android.gms.cast.framework.ICastStateListener");
        this.f25601a = oVar;
    }

    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        c5.o oVar = this.f25601a;
        if (i10 == 1) {
            z7.b bVar = new z7.b(oVar);
            parcel2.writeNoException();
            com.google.android.gms.internal.cast.c0.c(parcel2, bVar);
            return true;
        }
        if (i10 != 2) {
            if (i10 != 3) {
                return false;
            }
            parcel2.writeNoException();
            parcel2.writeInt(12451000);
            return true;
        }
        int i11 = parcel.readInt();
        CastProxy castProxy = (CastProxy) oVar.f5194a;
        if (i11 == 1) {
            castProxy.setVisibility(8);
        } else {
            castProxy.setVisibility(0);
        }
        parcel2.writeNoException();
        return true;
    }
}
