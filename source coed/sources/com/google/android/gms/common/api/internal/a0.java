package com.google.android.gms.common.api.internal;

import android.content.Context;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.util.Log;
import android.util.SparseIntArray;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.unity3d.services.UnityAdsConstants;
import com.unity3d.services.core.di.ServiceProvider;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Set;
import org.checkerframework.checker.initialization.qual.NotOnlyInitialized;

/* JADX INFO: loaded from: classes.dex */
public final class a0 implements r7.d.a, r7.d.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @NotOnlyInitialized
    public final r7.a.e f10681b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a<O> f10682c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final q f10683d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10686g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final q0 f10687h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10688i;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ e f10691m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedList f10680a = new LinkedList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashSet f10684e = new HashSet();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashMap f10685f = new HashMap();
    public final ArrayList j = new ArrayList();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ConnectionResult f10689k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10690l = 0;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public a0(e eVar, r7.c<O> cVar) {
        this.f10691m = eVar;
        Looper looper = eVar.f10724m.getLooper();
        t7.b.a aVarA = cVar.a();
        t7.b bVar = new t7.b(aVarA.f34324a, aVarA.f34325b, aVarA.f34326c, aVarA.f34327d);
        r7.a.AbstractC0328a<?, O> abstractC0328a = cVar.f32105c.f32099a;
        t7.g.f(abstractC0328a);
        r7.a.e eVarB = abstractC0328a.b(cVar.f32103a, looper, bVar, cVar.f32106d, this, this);
        String str = cVar.f32104b;
        if (str != null && (eVarB instanceof t7.a)) {
            ((t7.a) eVarB).f34311s = str;
        }
        this.f10681b = eVarB;
        this.f10682c = cVar.f32107e;
        this.f10683d = new q();
        this.f10686g = cVar.f32109g;
        if (!eVarB.f()) {
            this.f10687h = null;
            return;
        }
        Context context = eVar.f10717e;
        f8.f fVar = eVar.f10724m;
        t7.b.a aVarA2 = cVar.a();
        this.f10687h = new q0(context, fVar, new t7.b(aVarA2.f34324a, aVarA2.f34325b, aVarA2.f34326c, aVarA2.f34327d));
    }

    @Override // com.google.android.gms.common.api.internal.d
    public final void U0(int i10) {
        Looper looperMyLooper = Looper.myLooper();
        f8.f fVar = this.f10691m.f10724m;
        if (looperMyLooper == fVar.getLooper()) {
            g(i10);
        } else {
            fVar.post(new x(i10, 0, this));
        }
    }

    public final Feature a(Feature[] featureArr) {
        if (featureArr == null || featureArr.length == 0) {
            return null;
        }
        Feature[] featureArrO = this.f10681b.o();
        if (featureArrO == null) {
            featureArrO = new Feature[0];
        }
        v.a aVar = new v.a(featureArrO.length);
        for (Feature feature : featureArrO) {
            aVar.put(feature.f10648a, Long.valueOf(feature.f()));
        }
        for (Feature feature2 : featureArr) {
            Long l10 = (Long) aVar.get(feature2.f10648a);
            if (l10 == null || l10.longValue() < feature2.f()) {
                return feature2;
            }
        }
        return null;
    }

    public final void b(ConnectionResult connectionResult) {
        HashSet hashSet = this.f10684e;
        Iterator it = hashSet.iterator();
        if (!it.hasNext()) {
            hashSet.clear();
            return;
        }
        y0 y0Var = (y0) it.next();
        if (t7.f.a(connectionResult, ConnectionResult.f10643e)) {
            this.f10681b.d();
        }
        y0Var.getClass();
        throw null;
    }

    public final void c(Status status) {
        t7.g.a(this.f10691m.f10724m);
        d(status, null, false);
    }

    public final void d(Status status, Exception exc, boolean z10) {
        t7.g.a(this.f10691m.f10724m);
        if ((status == null) == (exc == null)) {
            throw new IllegalArgumentException("Status XOR exception should be null");
        }
        Iterator it = this.f10680a.iterator();
        while (it.hasNext()) {
            x0 x0Var = (x0) it.next();
            if (!z10 || x0Var.f10799a == 2) {
                if (status != null) {
                    x0Var.a(status);
                } else {
                    x0Var.b(exc);
                }
                it.remove();
            }
        }
    }

    public final void e() {
        LinkedList linkedList = this.f10680a;
        ArrayList arrayList = new ArrayList(linkedList);
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            x0 x0Var = (x0) arrayList.get(i10);
            if (!this.f10681b.m()) {
                return;
            }
            if (i(x0Var)) {
                linkedList.remove(x0Var);
            }
        }
    }

    @Override // com.google.android.gms.common.api.internal.i
    public final void e1(ConnectionResult connectionResult) {
        n(connectionResult, null);
    }

    public final void f() {
        r7.a.e eVar = this.f10681b;
        e eVar2 = this.f10691m;
        t7.g.a(eVar2.f10724m);
        this.f10689k = null;
        b(ConnectionResult.f10643e);
        f8.f fVar = eVar2.f10724m;
        if (this.f10688i) {
            Object obj = this.f10682c;
            fVar.removeMessages(11, obj);
            fVar.removeMessages(9, obj);
            this.f10688i = false;
        }
        Iterator it = this.f10685f.values().iterator();
        while (it.hasNext()) {
            k0 k0Var = (k0) it.next();
            if (a(k0Var.f10757a.f10748b) != null) {
                it.remove();
            } else {
                try {
                    m0 m0Var = k0Var.f10757a;
                    m0Var.f10767c.f10752a.accept(eVar, new TaskCompletionSource());
                } catch (DeadObjectException unused) {
                    U0(3);
                    eVar.a("DeadObjectException thrown while calling register listener method.");
                } catch (RemoteException unused2) {
                    it.remove();
                }
            }
        }
        e();
        h();
    }

    public final void g(int i10) {
        e eVar = this.f10691m;
        f8.f fVar = eVar.f10724m;
        t7.g.a(eVar.f10724m);
        this.f10689k = null;
        this.f10688i = true;
        String strP = this.f10681b.p();
        q qVar = this.f10683d;
        qVar.getClass();
        StringBuilder sb2 = new StringBuilder("The connection to Google Play services was lost");
        if (i10 == 1) {
            sb2.append(" due to service disconnection.");
        } else if (i10 == 3) {
            sb2.append(" due to dead object exception.");
        }
        if (strP != null) {
            sb2.append(" Last reason for disconnect: ");
            sb2.append(strP);
        }
        qVar.a(true, new Status(20, sb2.toString()));
        Object obj = this.f10682c;
        Message messageObtain = Message.obtain(fVar, 9, obj);
        Status status = e.f10709o;
        fVar.sendMessageDelayed(messageObtain, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
        fVar.sendMessageDelayed(Message.obtain(fVar, 11, obj), UnityAdsConstants.Timeout.INIT_TIMEOUT_MS);
        eVar.f10719g.f34380a.clear();
        Iterator it = this.f10685f.values().iterator();
        while (it.hasNext()) {
            ((k0) it.next()).getClass();
        }
    }

    public final void h() {
        e eVar = this.f10691m;
        f8.f fVar = eVar.f10724m;
        Object obj = this.f10682c;
        fVar.removeMessages(12, obj);
        fVar.sendMessageDelayed(fVar.obtainMessage(12, obj), eVar.f10713a);
    }

    public final boolean i(x0 x0Var) {
        if (!(x0Var instanceof g0)) {
            q qVar = this.f10683d;
            r7.a.e eVar = this.f10681b;
            x0Var.d(qVar, eVar.f());
            try {
                x0Var.c(this);
                return true;
            } catch (DeadObjectException unused) {
                U0(1);
                eVar.a("DeadObjectException thrown while running ApiCallRunner.");
                return true;
            }
        }
        g0 g0Var = (g0) x0Var;
        Feature featureA = a(g0Var.g(this));
        if (featureA == null) {
            q qVar2 = this.f10683d;
            r7.a.e eVar2 = this.f10681b;
            x0Var.d(qVar2, eVar2.f());
            try {
                x0Var.c(this);
                return true;
            } catch (DeadObjectException unused2) {
                U0(1);
                eVar2.a("DeadObjectException thrown while running ApiCallRunner.");
                return true;
            }
        }
        String name = this.f10681b.getClass().getName();
        String str = featureA.f10648a;
        long jF = featureA.f();
        StringBuilder sb2 = new StringBuilder(name.length() + 77 + String.valueOf(str).length());
        a0.f.d(sb2, name, " could not execute call because it requires feature (", str, ", ");
        sb2.append(jF);
        sb2.append(").");
        Log.w("GoogleApiManager", sb2.toString());
        if (!this.f10691m.f10725n || !g0Var.f(this)) {
            g0Var.b(new r7.j(featureA));
            return true;
        }
        b0 b0Var = new b0(this.f10682c, featureA);
        int iIndexOf = this.j.indexOf(b0Var);
        if (iIndexOf >= 0) {
            b0 b0Var2 = (b0) this.j.get(iIndexOf);
            this.f10691m.f10724m.removeMessages(15, b0Var2);
            f8.f fVar = this.f10691m.f10724m;
            Message messageObtain = Message.obtain(fVar, 15, b0Var2);
            Status status = e.f10709o;
            fVar.sendMessageDelayed(messageObtain, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
            return false;
        }
        this.j.add(b0Var);
        f8.f fVar2 = this.f10691m.f10724m;
        Message messageObtain2 = Message.obtain(fVar2, 15, b0Var);
        Status status2 = e.f10709o;
        fVar2.sendMessageDelayed(messageObtain2, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
        f8.f fVar3 = this.f10691m.f10724m;
        fVar3.sendMessageDelayed(Message.obtain(fVar3, 16, b0Var), UnityAdsConstants.Timeout.INIT_TIMEOUT_MS);
        ConnectionResult connectionResult = new ConnectionResult(2, null);
        if (j(connectionResult)) {
            return false;
        }
        this.f10691m.b(connectionResult, this.f10686g);
        return false;
    }

    public final boolean j(ConnectionResult connectionResult) {
        synchronized (e.f10711q) {
        }
        return false;
    }

    public final boolean k(boolean z10) {
        t7.g.a(this.f10691m.f10724m);
        r7.a.e eVar = this.f10681b;
        if (eVar.m() && this.f10685f.size() == 0) {
            q qVar = this.f10683d;
            if (qVar.f10775a.isEmpty() && qVar.f10776b.isEmpty()) {
                eVar.a("Timing out service connection.");
                return true;
            }
            if (z10) {
                h();
            }
        }
        return false;
    }

    /* JADX WARN: Type inference failed for: r4v6, types: [l8.f, r7.a$e] */
    public final void l() {
        e eVar = this.f10691m;
        t7.g.a(eVar.f10724m);
        r7.a.e eVar2 = this.f10681b;
        if (eVar2.m() || eVar2.c()) {
            return;
        }
        try {
            t7.r rVar = eVar.f10719g;
            Context context = eVar.f10717e;
            SparseIntArray sparseIntArray = rVar.f34380a;
            t7.g.f(context);
            int iB = 0;
            if (eVar2.e()) {
                int iN = eVar2.n();
                int i10 = rVar.f34380a.get(iN, -1);
                if (i10 != -1) {
                    iB = i10;
                } else {
                    int i11 = 0;
                    while (true) {
                        if (i11 >= sparseIntArray.size()) {
                            iB = -1;
                            break;
                        }
                        int iKeyAt = sparseIntArray.keyAt(i11);
                        if (iKeyAt > iN && sparseIntArray.get(iKeyAt) == 0) {
                            break;
                        } else {
                            i11++;
                        }
                    }
                    if (iB == -1) {
                        iB = rVar.f34381b.b(iN, context);
                    }
                    sparseIntArray.put(iN, iB);
                }
            }
            if (iB != 0) {
                ConnectionResult connectionResult = new ConnectionResult(iB, null);
                String name = eVar2.getClass().getName();
                String string = connectionResult.toString();
                StringBuilder sb2 = new StringBuilder(name.length() + 35 + string.length());
                sb2.append("The service for ");
                sb2.append(name);
                sb2.append(" is not available: ");
                sb2.append(string);
                Log.w("GoogleApiManager", sb2.toString());
                n(connectionResult, null);
                return;
            }
            d0 d0Var = new d0(eVar, eVar2, this.f10682c);
            if (eVar2.f()) {
                q0 q0Var = this.f10687h;
                t7.g.f(q0Var);
                Handler handler = q0Var.f10779b;
                t7.b bVar = q0Var.f10782e;
                l8.f fVar = q0Var.f10783f;
                if (fVar != null) {
                    fVar.l();
                }
                bVar.f34323g = Integer.valueOf(System.identityHashCode(q0Var));
                q0Var.f10783f = q0Var.f10780c.b(q0Var.f10778a, handler.getLooper(), bVar, bVar.f34322f, q0Var, q0Var);
                q0Var.f10784g = d0Var;
                Set<Scope> set = q0Var.f10781d;
                if (set == null || set.isEmpty()) {
                    handler.post(new o0(q0Var, 0));
                } else {
                    q0Var.f10783f.g();
                }
            }
            try {
                eVar2.b(d0Var);
            } catch (SecurityException e10) {
                n(new ConnectionResult(10), e10);
            }
        } catch (IllegalStateException e11) {
            n(new ConnectionResult(10), e11);
        }
    }

    public final void m(g0 g0Var) {
        t7.g.a(this.f10691m.f10724m);
        boolean zM = this.f10681b.m();
        LinkedList linkedList = this.f10680a;
        if (zM) {
            if (i(g0Var)) {
                h();
                return;
            } else {
                linkedList.add(g0Var);
                return;
            }
        }
        linkedList.add(g0Var);
        ConnectionResult connectionResult = this.f10689k;
        if (connectionResult == null || connectionResult.f10645b == 0 || connectionResult.f10646c == null) {
            l();
        } else {
            n(connectionResult, null);
        }
    }

    public final void n(ConnectionResult connectionResult, RuntimeException runtimeException) {
        l8.f fVar;
        t7.g.a(this.f10691m.f10724m);
        q0 q0Var = this.f10687h;
        if (q0Var != null && (fVar = q0Var.f10783f) != null) {
            fVar.l();
        }
        t7.g.a(this.f10691m.f10724m);
        this.f10689k = null;
        this.f10691m.f10719g.f34380a.clear();
        b(connectionResult);
        if ((this.f10681b instanceof v7.d) && connectionResult.f10645b != 24) {
            e eVar = this.f10691m;
            eVar.f10714b = true;
            f8.f fVar2 = eVar.f10724m;
            fVar2.sendMessageDelayed(fVar2.obtainMessage(19), 300000L);
        }
        if (connectionResult.f10645b == 4) {
            c(e.f10710p);
            return;
        }
        if (this.f10680a.isEmpty()) {
            this.f10689k = connectionResult;
            return;
        }
        if (runtimeException != null) {
            t7.g.a(this.f10691m.f10724m);
            d(null, runtimeException, false);
            return;
        }
        if (!this.f10691m.f10725n) {
            c(e.c(this.f10682c, connectionResult));
            return;
        }
        d(e.c(this.f10682c, connectionResult), null, true);
        if (this.f10680a.isEmpty() || j(connectionResult) || this.f10691m.b(connectionResult, this.f10686g)) {
            return;
        }
        if (connectionResult.f10645b == 18) {
            this.f10688i = true;
        }
        if (!this.f10688i) {
            c(e.c(this.f10682c, connectionResult));
        } else {
            f8.f fVar3 = this.f10691m.f10724m;
            fVar3.sendMessageDelayed(Message.obtain(fVar3, 9, this.f10682c), ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
        }
    }

    public final void o() {
        t7.g.a(this.f10691m.f10724m);
        Status status = e.f10709o;
        c(status);
        q qVar = this.f10683d;
        qVar.getClass();
        qVar.a(false, status);
        for (h.a aVar : (h.a[]) this.f10685f.keySet().toArray(new h.a[0])) {
            m(new w0(aVar, new TaskCompletionSource()));
        }
        b(new ConnectionResult(4));
        r7.a.e eVar = this.f10681b;
        if (eVar.m()) {
            eVar.k(new z(this));
        }
    }

    @Override // com.google.android.gms.common.api.internal.d
    public final void onConnected() {
        Looper looperMyLooper = Looper.myLooper();
        f8.f fVar = this.f10691m.f10724m;
        if (looperMyLooper == fVar.getLooper()) {
            f();
        } else {
            fVar.post(new w(this, 0));
        }
    }
}
