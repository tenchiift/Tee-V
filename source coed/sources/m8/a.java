package m8;

import android.accounts.Account;
import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.internal.p0;
import com.google.android.gms.common.api.internal.q0;
import com.google.android.gms.common.internal.zat;
import com.google.android.gms.signin.internal.zai;
import com.google.android.gms.signin.internal.zak;
import java.util.concurrent.locks.ReentrantLock;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
public final class a extends t7.c implements l8.f {
    public final boolean A;
    public final t7.b B;
    public final Bundle C;
    public final Integer D;

    public a(Context context, Looper looper, t7.b bVar, Bundle bundle, r7.d.a aVar, r7.d.b bVar2) {
        super(context, looper, 44, bVar, aVar, bVar2);
        this.A = true;
        this.B = bVar;
        this.C = bundle;
        this.D = bVar.f34323g;
    }

    @Override // t7.a, r7.a.e
    public final boolean f() {
        return this.A;
    }

    @Override // l8.f
    public final void g() {
        b(new t7.a.d(this));
    }

    @Override // l8.f
    public final void h(q0 q0Var) {
        GoogleSignInAccount googleSignInAccountG;
        try {
            Account account = this.B.f34317a;
            if (account == null) {
                account = new Account("<<default account>>", "com.google");
            }
            if ("<<default account>>".equals(account.name)) {
                Context context = this.f34296c;
                ReentrantLock reentrantLock = h7.a.f23851c;
                t7.g.f(context);
                ReentrantLock reentrantLock2 = h7.a.f23851c;
                reentrantLock2.lock();
                try {
                    if (h7.a.f23852d == null) {
                        h7.a.f23852d = new h7.a(context.getApplicationContext());
                    }
                    h7.a aVar = h7.a.f23852d;
                    reentrantLock2.unlock();
                    String strA = aVar.a("defaultGoogleSignInAccount");
                    if (!TextUtils.isEmpty(strA)) {
                        StringBuilder sb2 = new StringBuilder(20 + String.valueOf(strA).length());
                        sb2.append("googleSignInAccount:");
                        sb2.append(strA);
                        String strA2 = aVar.a(sb2.toString());
                        if (strA2 != null) {
                            try {
                                googleSignInAccountG = GoogleSignInAccount.g(strA2);
                            } catch (JSONException unused) {
                                googleSignInAccountG = null;
                            }
                        }
                    }
                    googleSignInAccountG = null;
                } catch (Throwable th2) {
                    reentrantLock2.unlock();
                    throw th2;
                }
            } else {
                googleSignInAccountG = null;
            }
            Integer num = this.D;
            t7.g.f(num);
            zat zatVar = new zat(2, account, num.intValue(), googleSignInAccountG);
            e eVar = (e) v();
            zai zaiVar = new zai(1, zatVar);
            Parcel parcelObtain = Parcel.obtain();
            parcelObtain.writeInterfaceToken(eVar.f22777b);
            int i10 = f8.c.f22778a;
            parcelObtain.writeInt(1);
            zaiVar.writeToParcel(parcelObtain, 0);
            parcelObtain.writeStrongBinder(q0Var);
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                eVar.f22776a.transact(12, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
            } finally {
                parcelObtain.recycle();
                parcelObtain2.recycle();
            }
        } catch (RemoteException e10) {
            Log.w("SignInClientImpl", "Remote service probably died when signIn is called");
            try {
                q0Var.f10779b.post(new p0(q0Var, new zak(1, new ConnectionResult(8, null), null)));
            } catch (RemoteException unused2) {
                Log.wtf("SignInClientImpl", "ISignInCallbacks#onSignInComplete should be executed from the same process, unexpected RemoteException.", e10);
            }
        }
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 12451000;
    }

    @Override // t7.a
    public final IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.signin.internal.ISignInService");
        return iInterfaceQueryLocalInterface instanceof e ? (e) iInterfaceQueryLocalInterface : new e(iBinder, "com.google.android.gms.signin.internal.ISignInService");
    }

    @Override // t7.a
    public final Bundle u() {
        t7.b bVar = this.B;
        boolean zEquals = this.f34296c.getPackageName().equals(bVar.f34320d);
        Bundle bundle = this.C;
        if (!zEquals) {
            bundle.putString("com.google.android.gms.signin.internal.realClientPackageName", bVar.f34320d);
        }
        return bundle;
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.signin.internal.ISignInService";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.signin.service.START";
    }
}
