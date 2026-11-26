package b;

import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import androidx.browser.customtabs.CustomTabsService;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.NoSuchElementException;
import s.j;
import s.k;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final String f4330v = "android$support$customtabs$ICustomTabsService".replace('$', '.');

    public static abstract class a extends Binder implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int f4331a = 0;

        /* JADX INFO: renamed from: b.d$a$a, reason: collision with other inner class name */
        public static class C0046a implements d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f4332a;

            @Override // b.d
            public final boolean V0(c cVar, int i10, Uri uri, Bundle bundle) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(d.f4330v);
                    parcelObtain.writeStrongInterface(cVar);
                    parcelObtain.writeInt(i10);
                    b.b(parcelObtain, uri, 0);
                    b.b(parcelObtain, bundle, 0);
                    this.f4332a.transact(9, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f4332a;
            }

            @Override // b.d
            public final boolean b(s.c cVar) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(d.f4330v);
                    parcelObtain.writeStrongInterface(cVar);
                    this.f4332a.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // b.d
            public final boolean k0(c cVar, Uri uri, Bundle bundle, ArrayList arrayList) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(d.f4330v);
                    parcelObtain.writeStrongInterface(cVar);
                    b.b(parcelObtain, uri, 0);
                    b.b(parcelObtain, bundle, 0);
                    int size = arrayList.size();
                    parcelObtain.writeInt(size);
                    for (int i10 = 0; i10 < size; i10++) {
                        b.b(parcelObtain, (Parcelable) arrayList.get(i10), 0);
                    }
                    this.f4332a.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // b.d
            public final boolean p1() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(d.f4330v);
                    parcelObtain.writeLong(0L);
                    this.f4332a.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public final boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) throws RemoteException {
            IInterface iInterfaceQueryLocalInterface;
            String str = d.f4330v;
            if (i10 >= 1 && i10 <= 16777215) {
                parcel.enforceInterface(str);
            }
            if (i10 == 1598968902) {
                parcel2.writeString(str);
                return true;
            }
            b.b bVar = null;
            switch (i10) {
                case 2:
                    parcel.readLong();
                    boolean zI = CustomTabsService.this.i();
                    parcel2.writeNoException();
                    parcel2.writeInt(zI ? 1 : 0);
                    return true;
                case 3:
                    boolean zE1 = ((CustomTabsService.a) this).e1(c.a.U0(parcel.readStrongBinder()), null);
                    parcel2.writeNoException();
                    parcel2.writeInt(zE1 ? 1 : 0);
                    return true;
                case 4:
                    c cVarU0 = c.a.U0(parcel.readStrongBinder());
                    Uri uri = (Uri) b.a(parcel, Uri.CREATOR);
                    Parcelable.Creator creator = Bundle.CREATOR;
                    boolean zK0 = ((CustomTabsService.a) this).k0(cVarU0, uri, (Bundle) b.a(parcel, creator), parcel.createTypedArrayList(creator));
                    parcel2.writeNoException();
                    parcel2.writeInt(zK0 ? 1 : 0);
                    return true;
                case 5:
                    parcel.readString();
                    Bundle bundleA = CustomTabsService.this.a();
                    parcel2.writeNoException();
                    b.b(parcel2, bundleA, 1);
                    return true;
                case 6:
                    c cVarU1 = c.a.U0(parcel.readStrongBinder());
                    Bundle bundle = (Bundle) b.a(parcel, Bundle.CREATOR);
                    CustomTabsService customTabsService = CustomTabsService.this;
                    new j(cVarU1, CustomTabsService.a.U0(bundle));
                    boolean zG = customTabsService.g();
                    parcel2.writeNoException();
                    parcel2.writeInt(zG ? 1 : 0);
                    return true;
                case 7:
                    c cVarU2 = c.a.U0(parcel.readStrongBinder());
                    CustomTabsService customTabsService2 = CustomTabsService.this;
                    new j(cVarU2, null);
                    new Bundle();
                    boolean zF = customTabsService2.f();
                    parcel2.writeNoException();
                    parcel2.writeInt(zF ? 1 : 0);
                    return true;
                case 8:
                    c cVarU3 = c.a.U0(parcel.readStrongBinder());
                    parcel.readString();
                    Bundle bundle2 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    CustomTabsService customTabsService3 = CustomTabsService.this;
                    new j(cVarU3, CustomTabsService.a.U0(bundle2));
                    int iD = customTabsService3.d();
                    parcel2.writeNoException();
                    parcel2.writeInt(iD);
                    return true;
                case 9:
                    boolean zV0 = ((CustomTabsService.a) this).V0(c.a.U0(parcel.readStrongBinder()), parcel.readInt(), (Uri) b.a(parcel, Uri.CREATOR), (Bundle) b.a(parcel, Bundle.CREATOR));
                    parcel2.writeNoException();
                    parcel2.writeInt(zV0 ? 1 : 0);
                    return true;
                case 10:
                    boolean zE2 = ((CustomTabsService.a) this).e1(c.a.U0(parcel.readStrongBinder()), CustomTabsService.a.U0((Bundle) b.a(parcel, Bundle.CREATOR)));
                    parcel2.writeNoException();
                    parcel2.writeInt(zE2 ? 1 : 0);
                    return true;
                case 11:
                    c cVarU4 = c.a.U0(parcel.readStrongBinder());
                    Bundle bundle3 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    CustomTabsService customTabsService4 = CustomTabsService.this;
                    new j(cVarU4, CustomTabsService.a.U0(bundle3));
                    if (bundle3 != null) {
                        if (Build.VERSION.SDK_INT >= 33) {
                        }
                    }
                    boolean zF2 = customTabsService4.f();
                    parcel2.writeNoException();
                    parcel2.writeInt(zF2 ? 1 : 0);
                    return true;
                case 12:
                    c cVarU5 = c.a.U0(parcel.readStrongBinder());
                    parcel.readInt();
                    Bundle bundle4 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    CustomTabsService customTabsService5 = CustomTabsService.this;
                    new j(cVarU5, CustomTabsService.a.U0(bundle4));
                    boolean zE = customTabsService5.e();
                    parcel2.writeNoException();
                    parcel2.writeInt(zE ? 1 : 0);
                    return true;
                case 13:
                    new j(c.a.U0(parcel.readStrongBinder()), CustomTabsService.a.U0((Bundle) b.a(parcel, Bundle.CREATOR)));
                    parcel2.writeNoException();
                    parcel2.writeInt(0);
                    return true;
                case 14:
                    c cVarU6 = c.a.U0(parcel.readStrongBinder());
                    IBinder strongBinder = parcel.readStrongBinder();
                    Bundle bundle5 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    if (strongBinder != null && (iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface(e.f4333w)) != null && (iInterfaceQueryLocalInterface instanceof e)) {
                    }
                    new j(cVarU6, CustomTabsService.a.U0(bundle5));
                    parcel2.writeNoException();
                    parcel2.writeInt(0);
                    return true;
                case 15:
                    c cVarU7 = c.a.U0(parcel.readStrongBinder());
                    Uri uri2 = (Uri) b.a(parcel, Uri.CREATOR);
                    Bundle bundle6 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    new j(cVarU7, CustomTabsService.a.U0(bundle6));
                    Object[] objArr = {uri2};
                    ArrayList arrayList = new ArrayList(1);
                    Object obj = objArr[0];
                    Objects.requireNonNull(obj);
                    arrayList.add(obj);
                    DesugarCollections.unmodifiableList(arrayList);
                    k.a(bundle6);
                    parcel2.writeNoException();
                    return true;
                case 16:
                    c cVarU8 = c.a.U0(parcel.readStrongBinder());
                    parcel.createTypedArrayList(Uri.CREATOR);
                    Bundle bundle7 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    new j(cVarU8, CustomTabsService.a.U0(bundle7));
                    k.a(bundle7);
                    parcel2.writeNoException();
                    return true;
                case 17:
                default:
                    return super.onTransact(i10, parcel, parcel2, i11);
                case 18:
                    IBinder strongBinder2 = parcel.readStrongBinder();
                    if (strongBinder2 != null) {
                        IInterface iInterfaceQueryLocalInterface2 = strongBinder2.queryLocalInterface(b.b.f4328t);
                        if (iInterfaceQueryLocalInterface2 == null || !(iInterfaceQueryLocalInterface2 instanceof b.b)) {
                            b.a aVar = new b.a();
                            aVar.f4327a = strongBinder2;
                            bVar = aVar;
                        } else {
                            bVar = (b.b) iInterfaceQueryLocalInterface2;
                        }
                    }
                    Bundle bundle8 = (Bundle) b.a(parcel, Bundle.CREATOR);
                    final CustomTabsService.a aVar2 = (CustomTabsService.a) this;
                    final r.a aVar3 = new r.a(bVar, CustomTabsService.a.U0(bundle8));
                    try {
                        IBinder.DeathRecipient deathRecipient = new IBinder.DeathRecipient() { // from class: s.g
                            @Override // android.os.IBinder.DeathRecipient
                            public final void binderDied() {
                                CustomTabsService.a aVar4 = aVar2;
                                r.a aVar5 = aVar3;
                                CustomTabsService customTabsService6 = CustomTabsService.this;
                                customTabsService6.getClass();
                                try {
                                    synchronized (customTabsService6.f2193a) {
                                        try {
                                            b.b bVar2 = aVar5.f31834a;
                                            IBinder iBinderAsBinder = bVar2 == null ? null : bVar2.asBinder();
                                            if (iBinderAsBinder == null) {
                                                return;
                                            }
                                            iBinderAsBinder.unlinkToDeath((IBinder.DeathRecipient) customTabsService6.f2193a.get(iBinderAsBinder), 0);
                                            customTabsService6.f2193a.remove(iBinderAsBinder);
                                        } catch (Throwable th2) {
                                            throw th2;
                                        }
                                    }
                                } catch (NoSuchElementException unused) {
                                }
                            }
                        };
                        synchronized (CustomTabsService.this.f2193a) {
                            bVar.asBinder().linkToDeath(deathRecipient, 0);
                            CustomTabsService.this.f2193a.put(bVar.asBinder(), deathRecipient);
                            break;
                        }
                    } catch (RemoteException unused) {
                    }
                    parcel2.writeNoException();
                    parcel2.writeInt(0);
                    return true;
            }
        }
    }

    public static class b {
        public static Object a(Parcel parcel, Parcelable.Creator creator) {
            if (parcel.readInt() != 0) {
                return creator.createFromParcel(parcel);
            }
            return null;
        }

        public static <T extends Parcelable> void b(Parcel parcel, T t10, int i10) {
            if (t10 == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(1);
                t10.writeToParcel(parcel, i10);
            }
        }
    }

    boolean V0(c cVar, int i10, Uri uri, Bundle bundle) throws RemoteException;

    boolean b(s.c cVar) throws RemoteException;

    boolean k0(c cVar, Uri uri, Bundle bundle, ArrayList arrayList) throws RemoteException;

    boolean p1() throws RemoteException;
}
