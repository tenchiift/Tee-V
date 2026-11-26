package j7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.LaunchOptions;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 extends com.google.android.gms.internal.cast.o {
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 == 1) {
            final String string = parcel.readString();
            final String string2 = parcel.readString();
            d0 d0Var = (d0) this;
            final i7.c0 c0Var = d0Var.f25592a.f25588h;
            if (c0Var != null) {
                com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
                aVarA.f10763a = new com.google.android.gms.common.api.internal.l() { // from class: i7.t
                    @Override // com.google.android.gms.common.api.internal.l
                    public final void accept(Object obj, Object obj2) throws RemoteException {
                        c0 c0Var2 = c0Var;
                        String str = string;
                        String str2 = string2;
                        TaskCompletionSource<a.InterfaceC0246a> taskCompletionSource = (TaskCompletionSource) obj2;
                        c0Var2.g();
                        o7.e eVar = (o7.e) ((o7.h0) obj).v();
                        Parcel parcelU0 = eVar.U0();
                        parcelU0.writeString(str);
                        parcelU0.writeString(str2);
                        int i11 = com.google.android.gms.internal.cast.c0.f10932a;
                        parcelU0.writeInt(0);
                        eVar.u1(parcelU0, 14);
                        synchronized (c0Var2.f24435q) {
                            try {
                                if (c0Var2.f24432n != null) {
                                    c0Var2.i(2477);
                                }
                                c0Var2.f24432n = taskCompletionSource;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                };
                aVarA.f10766d = 8407;
                c0Var.c(1, aVarA.a()).addOnCompleteListener(new ag.l(d0Var));
            }
            parcel2.writeNoException();
            return true;
        }
        if (i10 == 2) {
            final String string3 = parcel.readString();
            final LaunchOptions launchOptions = (LaunchOptions) com.google.android.gms.internal.cast.c0.a(parcel, LaunchOptions.CREATOR);
            d0 d0Var2 = (d0) this;
            final i7.c0 c0Var2 = d0Var2.f25592a.f25588h;
            if (c0Var2 != null) {
                com.google.android.gms.common.api.internal.m.a aVarA2 = com.google.android.gms.common.api.internal.m.a();
                aVarA2.f10763a = new com.google.android.gms.common.api.internal.l() { // from class: i7.s
                    @Override // com.google.android.gms.common.api.internal.l
                    public final void accept(Object obj, Object obj2) throws RemoteException {
                        c0 c0Var3 = c0Var2;
                        String str = string3;
                        LaunchOptions launchOptions2 = launchOptions;
                        TaskCompletionSource<a.InterfaceC0246a> taskCompletionSource = (TaskCompletionSource) obj2;
                        c0Var3.g();
                        o7.e eVar = (o7.e) ((o7.h0) obj).v();
                        Parcel parcelU0 = eVar.U0();
                        parcelU0.writeString(str);
                        com.google.android.gms.internal.cast.c0.b(parcelU0, launchOptions2);
                        eVar.u1(parcelU0, 13);
                        synchronized (c0Var3.f24435q) {
                            try {
                                if (c0Var3.f24432n != null) {
                                    c0Var3.i(2477);
                                }
                                c0Var3.f24432n = taskCompletionSource;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                };
                aVarA2.f10766d = 8406;
                c0Var2.c(1, aVarA2.a()).addOnCompleteListener(new com.google.android.gms.internal.cast.m(d0Var2));
            }
            parcel2.writeNoException();
            return true;
        }
        if (i10 == 3) {
            String string4 = parcel.readString();
            i7.c0 c0Var3 = ((d0) this).f25592a.f25588h;
            if (c0Var3 != null) {
                com.google.android.gms.common.api.internal.m.a aVarA3 = com.google.android.gms.common.api.internal.m.a();
                aVarA3.f10763a = new androidx.appcompat.widget.g(c0Var3, string4);
                aVarA3.f10766d = 8409;
                c0Var3.c(1, aVarA3.a());
            }
            parcel2.writeNoException();
            return true;
        }
        if (i10 == 4) {
            c.k(((d0) this).f25592a, parcel.readInt());
            parcel2.writeNoException();
            return true;
        }
        if (i10 != 5) {
            return false;
        }
        parcel2.writeNoException();
        parcel2.writeInt(12451000);
        return true;
    }
}
