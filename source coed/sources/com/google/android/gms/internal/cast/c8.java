package com.google.android.gms.internal.cast;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class c8 extends o {
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        v8 u8Var = null;
        Bundle bundle = null;
        int i11 = 0;
        switch (i10) {
            case 1:
                Bundle bundle2 = (Bundle) c0.a(parcel, Bundle.CREATOR);
                IBinder strongBinder = parcel.readStrongBinder();
                if (strongBinder != null) {
                    IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.cast.framework.internal.IMediaRouterCallback");
                    u8Var = iInterfaceQueryLocalInterface instanceof v8 ? (v8) iInterfaceQueryLocalInterface : new u8(strongBinder, "com.google.android.gms.cast.framework.internal.IMediaRouterCallback");
                }
                androidx.mediarouter.media.v vVarB = androidx.mediarouter.media.v.b(bundle2);
                HashMap map = ((g) this).f10999b;
                if (!map.containsKey(vVarB)) {
                    map.put(vVarB, new HashSet());
                }
                ((Set) map.get(vVarB)).add(new b(u8Var));
                parcel2.writeNoException();
                return true;
            case 2:
                Bundle bundle3 = (Bundle) c0.a(parcel, Bundle.CREATOR);
                final int i12 = parcel.readInt();
                final g gVar = (g) this;
                final androidx.mediarouter.media.v vVarB2 = androidx.mediarouter.media.v.b(bundle3);
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    gVar.t1(vVarB2, i12);
                } else {
                    new i0(Looper.getMainLooper()).post(new Runnable() { // from class: com.google.android.gms.internal.cast.f
                        @Override // java.lang.Runnable
                        public final void run() {
                            g gVar2 = gVar;
                            androidx.mediarouter.media.v vVar = vVarB2;
                            int i13 = i12;
                            synchronized (gVar2.f10999b) {
                                gVar2.t1(vVar, i13);
                            }
                        }
                    });
                }
                parcel2.writeNoException();
                return true;
            case 3:
                Bundle bundle4 = (Bundle) c0.a(parcel, Bundle.CREATOR);
                final g gVar2 = (g) this;
                final androidx.mediarouter.media.v vVarB3 = androidx.mediarouter.media.v.b(bundle4);
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    gVar2.u1(vVarB3);
                } else {
                    new i0(Looper.getMainLooper()).post(new Runnable() { // from class: com.google.android.gms.internal.cast.e
                        @Override // java.lang.Runnable
                        public final void run() {
                            gVar2.u1(vVarB3);
                        }
                    });
                }
                parcel2.writeNoException();
                return true;
            case 4:
                Bundle bundle5 = (Bundle) c0.a(parcel, Bundle.CREATOR);
                int i13 = parcel.readInt();
                androidx.mediarouter.media.v vVarB4 = androidx.mediarouter.media.v.b(bundle5);
                ((g) this).f10998a.getClass();
                boolean zF = androidx.mediarouter.media.w.f(vVarB4, i13);
                parcel2.writeNoException();
                parcel2.writeInt(zF ? 1 : 0);
                return true;
            case 5:
                String string = parcel.readString();
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.b();
                ArrayList<androidx.mediarouter.media.w.g> arrayList = androidx.mediarouter.media.w.f3556d.f3567e;
                int size = arrayList.size();
                while (i11 < size) {
                    androidx.mediarouter.media.w.g gVar3 = arrayList.get(i11);
                    i11++;
                    androidx.mediarouter.media.w.g gVar4 = gVar3;
                    if (gVar4.f3612c.equals(string)) {
                        androidx.mediarouter.media.w.b();
                        if (androidx.mediarouter.media.w.f3555c) {
                            gVar4.toString();
                        }
                        androidx.mediarouter.media.w.f3556d.h(gVar4, 3);
                        break;
                    }
                }
                parcel2.writeNoException();
                return true;
            case 6:
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.b();
                androidx.mediarouter.media.w.g gVar5 = androidx.mediarouter.media.w.f3556d.f3576o;
                if (gVar5 == null) {
                    throw new IllegalStateException("There is no default route.  The media router has not yet been fully initialized.");
                }
                androidx.mediarouter.media.w.b();
                if (androidx.mediarouter.media.w.f3555c) {
                    gVar5.toString();
                }
                androidx.mediarouter.media.w.f3556d.h(gVar5, 3);
                parcel2.writeNoException();
                return true;
            case 7:
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.b();
                androidx.mediarouter.media.w.g gVar6 = androidx.mediarouter.media.w.f3556d.f3576o;
                if (gVar6 == null) {
                    throw new IllegalStateException("There is no default route.  The media router has not yet been fully initialized.");
                }
                boolean zEquals = androidx.mediarouter.media.w.e().f3612c.equals(gVar6.f3612c);
                parcel2.writeNoException();
                int i14 = c0.f10932a;
                parcel2.writeInt(zEquals ? 1 : 0);
                return true;
            case 8:
                String string2 = parcel.readString();
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.b();
                ArrayList<androidx.mediarouter.media.w.g> arrayList2 = androidx.mediarouter.media.w.f3556d.f3567e;
                int size2 = arrayList2.size();
                int i15 = 0;
                while (i15 < size2) {
                    androidx.mediarouter.media.w.g gVar7 = arrayList2.get(i15);
                    i15++;
                    androidx.mediarouter.media.w.g gVar8 = gVar7;
                    if (gVar8.f3612c.equals(string2)) {
                        bundle = gVar8.f3626r;
                        break;
                    }
                }
                parcel2.writeNoException();
                int i16 = c0.f10932a;
                if (bundle == null) {
                    parcel2.writeInt(0);
                    return true;
                }
                parcel2.writeInt(1);
                bundle.writeToParcel(parcel2, 1);
                return true;
            case 9:
                ((g) this).f10998a.getClass();
                String str = androidx.mediarouter.media.w.e().f3612c;
                parcel2.writeNoException();
                parcel2.writeString(str);
                return true;
            case 10:
                parcel2.writeNoException();
                parcel2.writeInt(12451000);
                return true;
            case 11:
                g gVar9 = (g) this;
                HashMap map2 = gVar9.f10999b;
                Iterator it = map2.values().iterator();
                while (it.hasNext()) {
                    Iterator it2 = ((Set) it.next()).iterator();
                    while (it2.hasNext()) {
                        gVar9.f10998a.g((androidx.mediarouter.media.w.a) it2.next());
                    }
                }
                map2.clear();
                parcel2.writeNoException();
                return true;
            case 12:
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.b();
                androidx.mediarouter.media.w.g gVar10 = androidx.mediarouter.media.w.f3556d.f3577p;
                if (gVar10 != null && androidx.mediarouter.media.w.e().f3612c.equals(gVar10.f3612c)) {
                    i11 = 1;
                }
                parcel2.writeNoException();
                int i17 = c0.f10932a;
                parcel2.writeInt(i11);
                return true;
            case 13:
                int i18 = parcel.readInt();
                ((g) this).f10998a.getClass();
                androidx.mediarouter.media.w.h(i18);
                parcel2.writeNoException();
                return true;
            default:
                return false;
        }
    }
}
