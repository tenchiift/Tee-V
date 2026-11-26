package j7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends com.google.android.gms.internal.cast.o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i f25569a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(i iVar) {
        super("com.google.android.gms.cast.framework.ISessionProvider");
        this.f25569a = iVar;
    }

    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        i iVar = this.f25569a;
        if (i10 == 1) {
            s sVar = iVar.a(parcel.readString()).f25596a;
            z7.a aVarG = null;
            if (sVar != null) {
                try {
                    aVarG = sVar.g();
                } catch (RemoteException unused) {
                    f.f25595b.b("Unable to call %s on %s.", "getWrappedObject", s.class.getSimpleName());
                }
            }
            parcel2.writeNoException();
            com.google.android.gms.internal.cast.c0.c(parcel2, aVarG);
            return true;
        }
        if (i10 == 2) {
            boolean zB = iVar.b();
            parcel2.writeNoException();
            int i11 = com.google.android.gms.internal.cast.c0.f10932a;
            parcel2.writeInt(zB ? 1 : 0);
            return true;
        }
        if (i10 == 3) {
            String str = iVar.f25605b;
            parcel2.writeNoException();
            parcel2.writeString(str);
            return true;
        }
        if (i10 != 4) {
            return false;
        }
        parcel2.writeNoException();
        parcel2.writeInt(12451000);
        return true;
    }
}
