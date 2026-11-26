package androidx.mediarouter.media;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Build;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import j$.util.Objects;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends p implements ServiceConnection {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final boolean f3470q = Log.isLoggable("MediaRouteProviderProxy", 3);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ComponentName f3471i;
    public final c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<b> f3472k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f3473l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f3474m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f3475n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f3476o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public r0 f3477p;

    public final class a implements IBinder.DeathRecipient {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Messenger f3478a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d f3479b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Messenger f3480c;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f3483f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f3484g;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3481d = 1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3482e = 1;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final SparseArray<w.c> f3485h = new SparseArray<>();

        /* JADX INFO: renamed from: androidx.mediarouter.media.q0$a$a, reason: collision with other inner class name */
        public class RunnableC0032a implements Runnable {
            public RunnableC0032a() {
            }

            @Override // java.lang.Runnable
            public final void run() {
                a aVar = a.this;
                q0 q0Var = q0.this;
                if (q0Var.f3475n == aVar) {
                    if (q0.f3470q) {
                        q0Var.toString();
                    }
                    q0Var.l();
                }
            }
        }

        public a(Messenger messenger) {
            this.f3478a = messenger;
            d dVar = new d(this);
            this.f3479b = dVar;
            this.f3480c = new Messenger(dVar);
        }

        public final void a(int i10) {
            int i11 = this.f3481d;
            this.f3481d = i11 + 1;
            b(5, i11, i10, null, null);
        }

        public final boolean b(int i10, int i11, int i12, Object obj, Bundle bundle) {
            Message messageObtain = Message.obtain();
            messageObtain.what = i10;
            messageObtain.arg1 = i11;
            messageObtain.arg2 = i12;
            messageObtain.obj = obj;
            messageObtain.setData(bundle);
            messageObtain.replyTo = this.f3480c;
            try {
                this.f3478a.send(messageObtain);
                return true;
            } catch (DeadObjectException unused) {
                return false;
            } catch (RemoteException e10) {
                if (i10 == 2) {
                    return false;
                }
                Log.e("MediaRouteProviderProxy", "Could not send message to service.", e10);
                return false;
            }
        }

        @Override // android.os.IBinder.DeathRecipient
        public final void binderDied() {
            q0.this.j.post(new RunnableC0032a());
        }

        public final void c(int i10, int i11) {
            Bundle bundle = new Bundle();
            bundle.putInt("volume", i11);
            int i12 = this.f3481d;
            this.f3481d = i12 + 1;
            b(7, i12, i10, null, bundle);
        }

        public final void d(int i10, int i11) {
            Bundle bundle = new Bundle();
            bundle.putInt("volume", i11);
            int i12 = this.f3481d;
            this.f3481d = i12 + 1;
            b(8, i12, i10, null, bundle);
        }
    }

    public interface b {
        int a();

        void b();

        void c(a aVar);
    }

    public static final class c extends Handler {
    }

    public static final class d extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WeakReference<a> f3488a;

        public d(a aVar) {
            this.f3488a = new WeakReference<>(aVar);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            p.b.C0031b c0031b;
            a aVar = this.f3488a.get();
            if (aVar != null) {
                SparseArray<w.c> sparseArray = aVar.f3485h;
                q0 q0Var = q0.this;
                ArrayList<b> arrayList = q0Var.f3472k;
                int i10 = message.what;
                int i11 = message.arg1;
                int i12 = message.arg2;
                Object obj = message.obj;
                Bundle bundlePeekData = message.peekData();
                int i13 = 0;
                b bVar = null;
                b bVar2 = null;
                switch (i10) {
                    case 0:
                        if (i11 == aVar.f3484g) {
                            aVar.f3484g = 0;
                            if (q0Var.f3475n == aVar) {
                                if (q0.f3470q) {
                                    q0Var.toString();
                                }
                                q0Var.m();
                            }
                        }
                        w.c cVar = sparseArray.get(i11);
                        if (cVar != null) {
                            sparseArray.remove(i11);
                            cVar.a(null, null);
                            return;
                        }
                        return;
                    case 1:
                        return;
                    case 2:
                        if (obj == null || (obj instanceof Bundle)) {
                            Bundle bundle = (Bundle) obj;
                            if (aVar.f3483f == 0 && i11 == aVar.f3484g && i12 >= 1) {
                                aVar.f3484g = 0;
                                aVar.f3483f = i12;
                                r rVarA = r.a(bundle);
                                if (q0Var.f3475n == aVar) {
                                    if (q0.f3470q) {
                                        q0Var.toString();
                                        Objects.toString(rVarA);
                                    }
                                    q0Var.h(rVarA);
                                }
                                if (q0Var.f3475n == aVar) {
                                    q0Var.f3476o = true;
                                    int size = arrayList.size();
                                    while (i13 < size) {
                                        arrayList.get(i13).c(q0Var.f3475n);
                                        i13++;
                                    }
                                    o oVar = q0Var.f3444e;
                                    if (oVar != null) {
                                        a aVar2 = q0Var.f3475n;
                                        int i14 = aVar2.f3481d;
                                        aVar2.f3481d = i14 + 1;
                                        aVar2.b(10, i14, 0, oVar.f3437a, null);
                                        return;
                                    }
                                    return;
                                }
                                return;
                            }
                        }
                        break;
                    case 3:
                        if (obj == null || (obj instanceof Bundle)) {
                            Bundle bundle2 = (Bundle) obj;
                            w.c cVar2 = sparseArray.get(i11);
                            if (cVar2 != null) {
                                sparseArray.remove(i11);
                                cVar2.b(bundle2);
                                return;
                            }
                        }
                        break;
                    case 4:
                        if (obj == null || (obj instanceof Bundle)) {
                            String string = bundlePeekData != null ? bundlePeekData.getString(fv.f15047q) : null;
                            Bundle bundle3 = (Bundle) obj;
                            w.c cVar3 = sparseArray.get(i11);
                            if (cVar3 != null) {
                                sparseArray.remove(i11);
                                cVar3.a(bundle3, string);
                                return;
                            }
                        }
                        break;
                    case 5:
                        if (obj == null || (obj instanceof Bundle)) {
                            Bundle bundle4 = (Bundle) obj;
                            if (aVar.f3483f != 0) {
                                r rVarA2 = r.a(bundle4);
                                if (q0Var.f3475n == aVar) {
                                    if (q0.f3470q) {
                                        q0Var.toString();
                                        Objects.toString(rVarA2);
                                    }
                                    q0Var.h(rVarA2);
                                    return;
                                }
                                return;
                            }
                        }
                        break;
                    case 6:
                        if (!(obj instanceof Bundle)) {
                            Log.w("MediaRouteProviderProxy", "No further information on the dynamic group controller");
                        } else {
                            Bundle bundle5 = (Bundle) obj;
                            w.c cVar4 = sparseArray.get(i11);
                            if (!bundle5.containsKey("routeId")) {
                                cVar4.a(bundle5, "DynamicGroupRouteController is created without valid route id.");
                            } else {
                                sparseArray.remove(i11);
                                cVar4.b(bundle5);
                            }
                        }
                        break;
                    case 7:
                        if (obj == null || (obj instanceof Bundle)) {
                            Bundle bundle6 = (Bundle) obj;
                            if (aVar.f3483f != 0) {
                                Bundle bundle7 = (Bundle) bundle6.getParcelable("groupRoute");
                                n nVar = bundle7 != null ? new n(bundle7) : null;
                                ArrayList parcelableArrayList = bundle6.getParcelableArrayList("dynamicRoutes");
                                ArrayList arrayList2 = new ArrayList();
                                int size2 = parcelableArrayList.size();
                                int i15 = 0;
                                while (i15 < size2) {
                                    Object obj2 = parcelableArrayList.get(i15);
                                    i15++;
                                    Bundle bundle8 = (Bundle) obj2;
                                    if (bundle8 == null) {
                                        c0031b = null;
                                    } else {
                                        Bundle bundle9 = bundle8.getBundle("mrDescriptor");
                                        c0031b = new p.b.C0031b(bundle9 != null ? new n(bundle9) : null, bundle8.getInt("selectionState", 1), bundle8.getBoolean("isUnselectable", false), bundle8.getBoolean("isGroupable", false), bundle8.getBoolean("isTransferable", false));
                                    }
                                    arrayList2.add(c0031b);
                                }
                                if (q0Var.f3475n == aVar) {
                                    if (q0.f3470q) {
                                        q0Var.toString();
                                        Objects.toString(arrayList2);
                                    }
                                    int size3 = arrayList.size();
                                    while (i13 < size3) {
                                        b bVar3 = arrayList.get(i13);
                                        i13++;
                                        b bVar4 = bVar3;
                                        if (bVar4.a() == i12) {
                                            bVar2 = bVar4;
                                            break;
                                        }
                                    }
                                    if (bVar2 instanceof e) {
                                        ((e) bVar2).m(nVar, arrayList2);
                                        return;
                                    }
                                    return;
                                }
                                return;
                            }
                        }
                        break;
                    case 8:
                        if (q0Var.f3475n == aVar) {
                            int size4 = arrayList.size();
                            while (i13 < size4) {
                                b bVar5 = arrayList.get(i13);
                                i13++;
                                b bVar6 = bVar5;
                                if (bVar6.a() == i12) {
                                    bVar = bVar6;
                                    break;
                                }
                            }
                            r0 r0Var = q0Var.f3477p;
                            if (r0Var != null && (bVar instanceof p.e)) {
                                p.e eVar = (p.e) bVar;
                                w.d dVar = ((t0) r0Var.f3509a).f3515b;
                                if (dVar.f3579r == eVar) {
                                    dVar.h(dVar.c(), 2);
                                }
                            }
                            arrayList.remove(bVar);
                            bVar.b();
                            q0Var.n();
                        }
                        break;
                }
                if (q0.f3470q) {
                    message.toString();
                }
            }
        }
    }

    public final class e extends p.b implements b {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f3489f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f3490g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f3491h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3492i;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f3493k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public a f3494l;
        public int j = -1;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f3495m = -1;

        public class a extends w.c {
            public a() {
            }

            @Override // androidx.mediarouter.media.w.c
            public final void a(Bundle bundle, String str) {
                Objects.toString(bundle);
            }

            @Override // androidx.mediarouter.media.w.c
            public final void b(Bundle bundle) {
                String string = bundle.getString("groupableTitle");
                e eVar = e.this;
                eVar.f3490g = string;
                eVar.f3491h = bundle.getString("transferableTitle");
            }
        }

        public e(String str) {
            this.f3489f = str;
        }

        @Override // androidx.mediarouter.media.q0.b
        public final int a() {
            return this.f3495m;
        }

        @Override // androidx.mediarouter.media.q0.b
        public final void b() {
            a aVar = this.f3494l;
            if (aVar != null) {
                int i10 = this.f3495m;
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                aVar.b(4, i11, i10, null, null);
                this.f3494l = null;
                this.f3495m = 0;
            }
        }

        @Override // androidx.mediarouter.media.q0.b
        public final void c(a aVar) {
            a aVar2 = new a();
            this.f3494l = aVar;
            int i10 = aVar.f3482e;
            aVar.f3482e = i10 + 1;
            int i11 = aVar.f3481d;
            aVar.f3481d = i11 + 1;
            Bundle bundle = new Bundle();
            bundle.putString("memberRouteId", this.f3489f);
            aVar.b(11, i11, i10, null, bundle);
            aVar.f3485h.put(i11, aVar2);
            this.f3495m = i10;
            if (this.f3492i) {
                aVar.a(i10);
                int i12 = this.j;
                if (i12 >= 0) {
                    aVar.c(this.f3495m, i12);
                    this.j = -1;
                }
                int i13 = this.f3493k;
                if (i13 != 0) {
                    aVar.d(this.f3495m, i13);
                    this.f3493k = 0;
                }
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final boolean d(Intent intent, w.c cVar) {
            a aVar = this.f3494l;
            if (aVar != null) {
                int i10 = this.f3495m;
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                if (aVar.b(9, i11, i10, intent, null)) {
                    if (cVar != null) {
                        aVar.f3485h.put(i11, cVar);
                    }
                    return true;
                }
            }
            return false;
        }

        @Override // androidx.mediarouter.media.p.e
        public final void e() {
            q0 q0Var = q0.this;
            q0Var.f3472k.remove(this);
            b();
            q0Var.n();
        }

        @Override // androidx.mediarouter.media.p.e
        public final void f() {
            this.f3492i = true;
            a aVar = this.f3494l;
            if (aVar != null) {
                aVar.a(this.f3495m);
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void g(int i10) {
            a aVar = this.f3494l;
            if (aVar != null) {
                aVar.c(this.f3495m, i10);
            } else {
                this.j = i10;
                this.f3493k = 0;
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void h() {
            i(0);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void i(int i10) {
            this.f3492i = false;
            a aVar = this.f3494l;
            if (aVar != null) {
                int i11 = this.f3495m;
                Bundle bundle = new Bundle();
                bundle.putInt("unselectReason", i10);
                int i12 = aVar.f3481d;
                aVar.f3481d = i12 + 1;
                aVar.b(6, i12, i11, null, bundle);
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void j(int i10) {
            a aVar = this.f3494l;
            if (aVar != null) {
                aVar.d(this.f3495m, i10);
            } else {
                this.f3493k += i10;
            }
        }

        @Override // androidx.mediarouter.media.p.b
        public final String k() {
            return this.f3490g;
        }

        @Override // androidx.mediarouter.media.p.b
        public final String l() {
            return this.f3491h;
        }

        @Override // androidx.mediarouter.media.p.b
        public final void n(String str) {
            a aVar = this.f3494l;
            if (aVar != null) {
                int i10 = this.f3495m;
                aVar.getClass();
                Bundle bundle = new Bundle();
                bundle.putString("memberRouteId", str);
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                aVar.b(12, i11, i10, null, bundle);
            }
        }

        @Override // androidx.mediarouter.media.p.b
        public final void o(String str) {
            a aVar = this.f3494l;
            if (aVar != null) {
                int i10 = this.f3495m;
                aVar.getClass();
                Bundle bundle = new Bundle();
                bundle.putString("memberRouteId", str);
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                aVar.b(13, i11, i10, null, bundle);
            }
        }

        @Override // androidx.mediarouter.media.p.b
        public final void p(List<String> list) {
            a aVar = this.f3494l;
            if (aVar != null) {
                int i10 = this.f3495m;
                aVar.getClass();
                Bundle bundle = new Bundle();
                bundle.putStringArrayList("memberRouteIds", new ArrayList<>(list));
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                aVar.b(14, i11, i10, null, bundle);
            }
        }
    }

    public final class f extends p.e implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f3498a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f3499b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f3500c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3501d = -1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3502e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public a f3503f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f3504g;

        public f(String str, String str2) {
            this.f3498a = str;
            this.f3499b = str2;
        }

        @Override // androidx.mediarouter.media.q0.b
        public final int a() {
            return this.f3504g;
        }

        @Override // androidx.mediarouter.media.q0.b
        public final void b() {
            a aVar = this.f3503f;
            if (aVar != null) {
                int i10 = this.f3504g;
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                aVar.b(4, i11, i10, null, null);
                this.f3503f = null;
                this.f3504g = 0;
            }
        }

        @Override // androidx.mediarouter.media.q0.b
        public final void c(a aVar) {
            this.f3503f = aVar;
            int i10 = aVar.f3482e;
            aVar.f3482e = i10 + 1;
            Bundle bundle = new Bundle();
            bundle.putString("routeId", this.f3498a);
            bundle.putString("routeGroupId", this.f3499b);
            int i11 = aVar.f3481d;
            aVar.f3481d = i11 + 1;
            aVar.b(3, i11, i10, null, bundle);
            this.f3504g = i10;
            if (this.f3500c) {
                aVar.a(i10);
                int i12 = this.f3501d;
                if (i12 >= 0) {
                    aVar.c(this.f3504g, i12);
                    this.f3501d = -1;
                }
                int i13 = this.f3502e;
                if (i13 != 0) {
                    aVar.d(this.f3504g, i13);
                    this.f3502e = 0;
                }
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final boolean d(Intent intent, w.c cVar) {
            a aVar = this.f3503f;
            if (aVar != null) {
                int i10 = this.f3504g;
                int i11 = aVar.f3481d;
                aVar.f3481d = i11 + 1;
                if (aVar.b(9, i11, i10, intent, null)) {
                    if (cVar != null) {
                        aVar.f3485h.put(i11, cVar);
                    }
                    return true;
                }
            }
            return false;
        }

        @Override // androidx.mediarouter.media.p.e
        public final void e() {
            q0 q0Var = q0.this;
            q0Var.f3472k.remove(this);
            b();
            q0Var.n();
        }

        @Override // androidx.mediarouter.media.p.e
        public final void f() {
            this.f3500c = true;
            a aVar = this.f3503f;
            if (aVar != null) {
                aVar.a(this.f3504g);
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void g(int i10) {
            a aVar = this.f3503f;
            if (aVar != null) {
                aVar.c(this.f3504g, i10);
            } else {
                this.f3501d = i10;
                this.f3502e = 0;
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void h() {
            i(0);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void i(int i10) {
            this.f3500c = false;
            a aVar = this.f3503f;
            if (aVar != null) {
                int i11 = this.f3504g;
                Bundle bundle = new Bundle();
                bundle.putInt("unselectReason", i10);
                int i12 = aVar.f3481d;
                aVar.f3481d = i12 + 1;
                aVar.b(6, i12, i11, null, bundle);
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void j(int i10) {
            a aVar = this.f3503f;
            if (aVar != null) {
                aVar.d(this.f3504g, i10);
            } else {
                this.f3502e += i10;
            }
        }
    }

    public q0(Context context, ComponentName componentName) {
        super(context, new p.d(componentName));
        this.f3472k = new ArrayList<>();
        this.f3471i = componentName;
        this.j = new c();
    }

    @Override // androidx.mediarouter.media.p
    public final p.b d(String str) {
        if (str == null) {
            throw new IllegalArgumentException("initialMemberRouteId cannot be null.");
        }
        r rVar = this.f3446g;
        if (rVar == null) {
            return null;
        }
        List list = (List) rVar.f3508c;
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (((n) list.get(i10)).d().equals(str)) {
                e eVar = new e(str);
                this.f3472k.add(eVar);
                if (this.f3476o) {
                    eVar.c(this.f3475n);
                }
                n();
                return eVar;
            }
        }
        return null;
    }

    @Override // androidx.mediarouter.media.p
    public final p.e e(String str) {
        if (str != null) {
            return k(str, null);
        }
        throw new IllegalArgumentException("routeId cannot be null");
    }

    @Override // androidx.mediarouter.media.p
    public final p.e f(String str, String str2) {
        if (str == null) {
            throw new IllegalArgumentException("routeId cannot be null");
        }
        if (str2 != null) {
            return k(str, str2);
        }
        throw new IllegalArgumentException("routeGroupId cannot be null");
    }

    @Override // androidx.mediarouter.media.p
    public final void g(o oVar) {
        if (this.f3476o) {
            a aVar = this.f3475n;
            int i10 = aVar.f3481d;
            aVar.f3481d = i10 + 1;
            aVar.b(10, i10, 0, oVar != null ? oVar.f3437a : null, null);
        }
        n();
    }

    public final void j() {
        if (this.f3474m) {
            return;
        }
        boolean z10 = f3470q;
        if (z10) {
            toString();
        }
        Intent intent = new Intent("android.media.MediaRouteProviderService");
        intent.setComponent(this.f3471i);
        try {
            boolean zBindService = this.f3440a.bindService(intent, this, Build.VERSION.SDK_INT >= 29 ? 4097 : 1);
            this.f3474m = zBindService;
            if (zBindService || !z10) {
                return;
            }
            toString();
        } catch (SecurityException unused) {
            if (z10) {
                toString();
            }
        }
    }

    public final f k(String str, String str2) {
        r rVar = this.f3446g;
        if (rVar == null) {
            return null;
        }
        List list = (List) rVar.f3508c;
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (((n) list.get(i10)).d().equals(str)) {
                f fVar = new f(str, str2);
                this.f3472k.add(fVar);
                if (this.f3476o) {
                    fVar.c(this.f3475n);
                }
                n();
                return fVar;
            }
        }
        return null;
    }

    public final void l() {
        if (this.f3475n != null) {
            h(null);
            this.f3476o = false;
            ArrayList<b> arrayList = this.f3472k;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                arrayList.get(i10).b();
            }
            a aVar = this.f3475n;
            aVar.b(2, 0, 0, null, null);
            aVar.f3479b.f3488a.clear();
            aVar.f3478a.getBinder().unlinkToDeath(aVar, 0);
            q0.this.j.post(new p0(aVar));
            this.f3475n = null;
        }
    }

    public final void m() {
        if (this.f3474m) {
            if (f3470q) {
                toString();
            }
            this.f3474m = false;
            l();
            try {
                this.f3440a.unbindService(this);
            } catch (IllegalArgumentException e10) {
                Log.e("MediaRouteProviderProxy", this + ": unbindService failed", e10);
            }
        }
    }

    public final void n() {
        if (!this.f3473l || (this.f3444e == null && this.f3472k.isEmpty())) {
            m();
        } else {
            j();
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        boolean z10 = f3470q;
        if (z10) {
            toString();
        }
        if (this.f3474m) {
            l();
            Messenger messenger = iBinder != null ? new Messenger(iBinder) : null;
            if (messenger != null) {
                try {
                    if (messenger.getBinder() != null) {
                        a aVar = new a(messenger);
                        int i10 = aVar.f3481d;
                        aVar.f3481d = i10 + 1;
                        aVar.f3484g = i10;
                        if (aVar.b(1, i10, 4, null, null)) {
                            try {
                                aVar.f3478a.getBinder().linkToDeath(aVar, 0);
                                this.f3475n = aVar;
                                return;
                            } catch (RemoteException unused) {
                                aVar.binderDied();
                            }
                        }
                        if (z10) {
                            toString();
                            return;
                        }
                        return;
                    }
                } catch (NullPointerException unused2) {
                }
            }
            Log.e("MediaRouteProviderProxy", this + ": Service returned invalid messenger binder");
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        if (f3470q) {
            toString();
        }
        l();
    }

    public final String toString() {
        return "Service connection " + this.f3471i.flattenToShortString();
    }
}
