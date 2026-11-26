package o7;

import android.os.IInterface;
import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zza;
import com.google.android.gms.cast.internal.zzy;

/* JADX INFO: loaded from: classes.dex */
public interface g extends IInterface {
    void E0(String str, String str2) throws RemoteException;

    void F0() throws RemoteException;

    void I0(long j) throws RemoteException;

    void K(int i10) throws RemoteException;

    void L0(ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) throws RemoteException;

    void R0(zza zzaVar) throws RemoteException;

    void S(int i10) throws RemoteException;

    void a(int i10) throws RemoteException;

    void c(int i10) throws RemoteException;

    void d1(int i10) throws RemoteException;

    void e0(zzy zzyVar) throws RemoteException;

    void k1(int i10, long j) throws RemoteException;

    void n1(String str, byte[] bArr) throws RemoteException;

    void o(int i10) throws RemoteException;

    void r(int i10) throws RemoteException;
}
