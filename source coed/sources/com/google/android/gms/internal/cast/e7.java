package com.google.android.gms.internal.cast;

import android.os.IInterface;
import android.os.RemoteException;
import com.google.android.gms.cast.framework.CastOptions;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public interface e7 extends IInterface {
    j7.o0 A0(CastOptions castOptions, z7.a aVar, j7.d0 d0Var) throws RemoteException;

    j7.l0 D(z7.b bVar, CastOptions castOptions, g gVar, HashMap map) throws RemoteException;

    l7.g L(z7.b bVar, l7.c cVar, int i10, int i11) throws RemoteException;

    j7.p g0(z7.b bVar, z7.a aVar, z7.a aVar2) throws RemoteException;

    j7.s p0(String str, String str2, j7.y yVar) throws RemoteException;
}
