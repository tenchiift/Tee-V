package com.google.android.gms.common.api.internal;

import android.app.ActivityManager;
import android.app.Application;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.GoogleApiActivity;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.ConnectionTelemetryConfiguration;
import com.google.android.gms.common.internal.MethodInvocation;
import com.google.android.gms.common.internal.RootTelemetryConfiguration;
import com.google.android.gms.common.internal.TelemetryData;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import javax.annotation.concurrent.GuardedBy;
import org.checkerframework.checker.initialization.qual.NotOnlyInitialized;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Handler.Callback {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Status f10709o = new Status(4, "Sign-out occurred while this API call was in progress.");

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Status f10710p = new Status(4, "The user must be signed in to make this API call.");

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final Object f10711q = new Object();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    @GuardedBy("lock")
    public static e f10712r;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f10713a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f10714b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TelemetryData f10715c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public v7.c f10716d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10717e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final q7.c f10718f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final t7.r f10719g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicInteger f10720h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicInteger f10721i;
    public final ConcurrentHashMap j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @GuardedBy("lock")
    public final v.b f10722k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final v.b f10723l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @NotOnlyInitialized
    public final f8.f f10724m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public volatile boolean f10725n;

    public e(Context context, Looper looper) {
        q7.c cVar = q7.c.f31439d;
        this.f10713a = 10000L;
        this.f10714b = false;
        this.f10720h = new AtomicInteger(1);
        this.f10721i = new AtomicInteger(0);
        this.j = new ConcurrentHashMap(5, 0.75f, 1);
        this.f10722k = new v.b(0);
        this.f10723l = new v.b(0);
        this.f10725n = true;
        this.f10717e = context;
        f8.f fVar = new f8.f(looper, this);
        this.f10724m = fVar;
        this.f10718f = cVar;
        this.f10719g = new t7.r();
        PackageManager packageManager = context.getPackageManager();
        if (x7.a.f36795d == null) {
            x7.a.f36795d = Boolean.valueOf(x7.c.a() && packageManager.hasSystemFeature("android.hardware.type.automotive"));
        }
        if (x7.a.f36795d.booleanValue()) {
            this.f10725n = false;
        }
        fVar.sendMessage(fVar.obtainMessage(6));
    }

    public static Status c(a<?> aVar, ConnectionResult connectionResult) {
        String str = aVar.f10677b.f32100b;
        String strValueOf = String.valueOf(connectionResult);
        return new Status(1, 17, androidx.transition.j.g(new StringBuilder(String.valueOf(str).length() + 63 + strValueOf.length()), "API: ", str, " is not available on this device. Connection failed with: ", strValueOf), connectionResult.f10646c, connectionResult);
    }

    public static e f(Context context) {
        e eVar;
        synchronized (f10711q) {
            try {
                if (f10712r == null) {
                    Looper looper = t7.d.a().getLooper();
                    Context applicationContext = context.getApplicationContext();
                    Object obj = q7.c.f31438c;
                    f10712r = new e(applicationContext, looper);
                }
                eVar = f10712r;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return eVar;
    }

    public final boolean a() {
        if (this.f10714b) {
            return false;
        }
        RootTelemetryConfiguration rootTelemetryConfiguration = t7.h.a().f34348a;
        if (rootTelemetryConfiguration != null && !rootTelemetryConfiguration.f10838b) {
            return false;
        }
        int i10 = this.f10719g.f34380a.get(203400000, -1);
        return i10 == -1 || i10 == 0;
    }

    public final boolean b(ConnectionResult connectionResult, int i10) {
        q7.c cVar = this.f10718f;
        cVar.getClass();
        Context context = this.f10717e;
        if (!y7.a.a(context)) {
            int i11 = connectionResult.f10645b;
            PendingIntent activity = connectionResult.f10646c;
            if (!((i11 == 0 || activity == null) ? false : true)) {
                activity = null;
                Intent intentA = cVar.a(context, i11, null);
                if (intentA != null) {
                    activity = PendingIntent.getActivity(context, 0, intentA, g8.d.f23377a | 134217728);
                }
            }
            if (activity != null) {
                int i12 = GoogleApiActivity.f10655b;
                Intent intent = new Intent(context, (Class<?>) GoogleApiActivity.class);
                intent.putExtra("pending_intent", activity);
                intent.putExtra("failing_client_id", i10);
                intent.putExtra("notify_manager", true);
                cVar.g(context, i11, PendingIntent.getActivity(context, 0, intent, f8.e.f22781a | 134217728));
                return true;
            }
        }
        return false;
    }

    public final a0<?> d(r7.c<?> cVar) {
        Object obj = cVar.f32107e;
        ConcurrentHashMap concurrentHashMap = this.j;
        a0<?> a0Var = (a0) concurrentHashMap.get(obj);
        if (a0Var == null) {
            a0Var = new a0(this, cVar);
            concurrentHashMap.put(obj, a0Var);
        }
        if (a0Var.f10681b.f()) {
            this.f10723l.add(obj);
        }
        a0Var.l();
        return a0Var;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0049  */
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
    public final <T> void e(TaskCompletionSource<T> taskCompletionSource, int i10, r7.c cVar) {
        e eVar;
        if (i10 != 0) {
            a<O> aVar = cVar.f32107e;
            h0 h0Var = null;
            if (a()) {
                RootTelemetryConfiguration rootTelemetryConfiguration = t7.h.a().f34348a;
                boolean z10 = true;
                if (rootTelemetryConfiguration != null) {
                    if (rootTelemetryConfiguration.f10838b) {
                        boolean z11 = rootTelemetryConfiguration.f10839c;
                        a0 a0Var = (a0) this.j.get(aVar);
                        if (a0Var != null) {
                            Object obj = a0Var.f10681b;
                            if (obj instanceof t7.a) {
                                t7.a aVar2 = (t7.a) obj;
                                if (aVar2.f34313v == null || aVar2.c()) {
                                    z10 = z11;
                                } else {
                                    ConnectionTelemetryConfiguration connectionTelemetryConfigurationA = h0.a(a0Var, aVar2, i10);
                                    if (connectionTelemetryConfigurationA != null) {
                                        a0Var.f10690l++;
                                        z10 = connectionTelemetryConfigurationA.f10811c;
                                    }
                                }
                            }
                        } else {
                            z10 = z11;
                        }
                    }
                    eVar = this;
                }
                long jCurrentTimeMillis = z10 ? System.currentTimeMillis() : 0L;
                long jElapsedRealtime = z10 ? SystemClock.elapsedRealtime() : 0L;
                eVar = this;
                h0Var = new h0(eVar, i10, aVar, jCurrentTimeMillis, jElapsedRealtime);
            } else {
                eVar = this;
            }
            if (h0Var != null) {
                Task task = taskCompletionSource.getTask();
                final f8.f fVar = eVar.f10724m;
                fVar.getClass();
                task.addOnCompleteListener(new Executor() { // from class: com.google.android.gms.common.api.internal.u
                    @Override // java.util.concurrent.Executor
                    public final void execute(Runnable runnable) {
                        fVar.post(runnable);
                    }
                }, h0Var);
            }
        }
    }

    public final void g(ConnectionResult connectionResult, int i10) {
        if (b(connectionResult, i10)) {
            return;
        }
        f8.f fVar = this.f10724m;
        fVar.sendMessage(fVar.obtainMessage(5, i10, 0, connectionResult));
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        Feature[] featureArrG;
        int i10 = message.what;
        int i11 = 2;
        a0 a0Var = null;
        switch (i10) {
            case 1:
                this.f10713a = true == ((Boolean) message.obj).booleanValue() ? 10000L : 300000L;
                this.f10724m.removeMessages(12);
                for (a aVar : this.j.keySet()) {
                    f8.f fVar = this.f10724m;
                    fVar.sendMessageDelayed(fVar.obtainMessage(12, aVar), this.f10713a);
                }
                return true;
            case 2:
                ((y0) message.obj).getClass();
                throw null;
            case 3:
                for (a0 a0Var2 : this.j.values()) {
                    t7.g.a(a0Var2.f10691m.f10724m);
                    a0Var2.f10689k = null;
                    a0Var2.l();
                }
                return true;
            case 4:
            case 8:
            case 13:
                j0 j0Var = (j0) message.obj;
                a0<?> a0VarD = (a0) this.j.get(j0Var.f10751c.f32107e);
                if (a0VarD == null) {
                    a0VarD = d(j0Var.f10751c);
                }
                if (!a0VarD.f10681b.f() || this.f10721i.get() == j0Var.f10750b) {
                    a0VarD.m(j0Var.f10749a);
                    return true;
                }
                j0Var.f10749a.a(f10709o);
                a0VarD.o();
                return true;
            case 5:
                int i12 = message.arg1;
                ConnectionResult connectionResult = (ConnectionResult) message.obj;
                for (a0 a0Var3 : this.j.values()) {
                    if (a0Var3.f10686g == i12) {
                        a0Var = a0Var3;
                        break;
                    }
                }
                if (a0Var == null) {
                    StringBuilder sb2 = new StringBuilder(76);
                    sb2.append("Could not find API instance ");
                    sb2.append(i12);
                    sb2.append(" while trying to fail enqueued calls.");
                    Log.wtf("GoogleApiManager", sb2.toString(), new Exception());
                    return true;
                }
                if (connectionResult.f10645b != 13) {
                    a0Var.c(c(a0Var.f10682c, connectionResult));
                    return true;
                }
                q7.c cVar = this.f10718f;
                int i13 = connectionResult.f10645b;
                cVar.getClass();
                AtomicBoolean atomicBoolean = q7.h.f31443a;
                String strF = ConnectionResult.f(i13);
                String str = connectionResult.f10647d;
                a0Var.c(new Status(17, androidx.transition.j.g(new StringBuilder(String.valueOf(strF).length() + 69 + String.valueOf(str).length()), "Error resolution was canceled by the user, original error message: ", strF, ": ", str)));
                return true;
            case 6:
                if (this.f10717e.getApplicationContext() instanceof Application) {
                    Application application = (Application) this.f10717e.getApplicationContext();
                    b bVar = b.f10693e;
                    synchronized (bVar) {
                        try {
                            if (!bVar.f10697d) {
                                application.registerActivityLifecycleCallbacks(bVar);
                                application.registerComponentCallbacks(bVar);
                                bVar.f10697d = true;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                    bVar.a(new v(this));
                    AtomicBoolean atomicBoolean2 = bVar.f10694a;
                    AtomicBoolean atomicBoolean3 = bVar.f10695b;
                    if (!atomicBoolean3.get()) {
                        ActivityManager.RunningAppProcessInfo runningAppProcessInfo = new ActivityManager.RunningAppProcessInfo();
                        ActivityManager.getMyMemoryState(runningAppProcessInfo);
                        if (!atomicBoolean3.getAndSet(true) && runningAppProcessInfo.importance > 100) {
                            atomicBoolean2.set(true);
                        }
                    }
                    if (!atomicBoolean2.get()) {
                        this.f10713a = 300000L;
                        return true;
                    }
                }
                return true;
            case 7:
                d((r7.c) message.obj);
                return true;
            case 9:
                if (this.j.containsKey(message.obj)) {
                    a0 a0Var4 = (a0) this.j.get(message.obj);
                    t7.g.a(a0Var4.f10691m.f10724m);
                    if (a0Var4.f10688i) {
                        a0Var4.l();
                        return true;
                    }
                }
                return true;
            case 10:
                v.b bVar2 = this.f10723l;
                bVar2.getClass();
                v.b.a aVar2 = new v.b.a();
                while (aVar2.hasNext()) {
                    a0 a0Var5 = (a0) this.j.remove((a) aVar2.next());
                    if (a0Var5 != null) {
                        a0Var5.o();
                    }
                }
                this.f10723l.clear();
                return true;
            case 11:
                if (this.j.containsKey(message.obj)) {
                    a0 a0Var6 = (a0) this.j.get(message.obj);
                    e eVar = a0Var6.f10691m;
                    t7.g.a(eVar.f10724m);
                    boolean z10 = a0Var6.f10688i;
                    if (z10) {
                        Object obj = a0Var6.f10682c;
                        f8.f fVar2 = a0Var6.f10691m.f10724m;
                        if (z10) {
                            fVar2.removeMessages(11, obj);
                            fVar2.removeMessages(9, obj);
                            a0Var6.f10688i = false;
                        }
                        a0Var6.c(eVar.f10718f.b(q7.d.f31440a, eVar.f10717e) == 18 ? new Status(21, "Connection timed out waiting for Google Play services update to complete.") : new Status(22, "API failed to connect while resuming due to an unknown error."));
                        a0Var6.f10681b.a("Timing out connection while resuming.");
                        return true;
                    }
                }
                return true;
            case 12:
                if (this.j.containsKey(message.obj)) {
                    ((a0) this.j.get(message.obj)).k(true);
                    return true;
                }
                return true;
            case 14:
                ((s) message.obj).getClass();
                if (!this.j.containsKey(null)) {
                    throw null;
                }
                ((a0) this.j.get(null)).k(false);
                throw null;
            case 15:
                b0 b0Var = (b0) message.obj;
                if (this.j.containsKey(b0Var.f10698a)) {
                    a0 a0Var7 = (a0) this.j.get(b0Var.f10698a);
                    if (a0Var7.j.contains(b0Var) && !a0Var7.f10688i) {
                        if (a0Var7.f10681b.m()) {
                            a0Var7.e();
                            return true;
                        }
                        a0Var7.l();
                        return true;
                    }
                }
                return true;
            case 16:
                b0 b0Var2 = (b0) message.obj;
                if (this.j.containsKey(b0Var2.f10698a)) {
                    a0<?> a0Var8 = (a0) this.j.get(b0Var2.f10698a);
                    ArrayList arrayList = a0Var8.j;
                    e eVar2 = a0Var8.f10691m;
                    LinkedList<x0> linkedList = a0Var8.f10680a;
                    if (arrayList.remove(b0Var2)) {
                        eVar2.f10724m.removeMessages(15, b0Var2);
                        eVar2.f10724m.removeMessages(16, b0Var2);
                        Feature feature = b0Var2.f10699b;
                        ArrayList arrayList2 = new ArrayList(linkedList.size());
                        for (x0 x0Var : linkedList) {
                            if ((x0Var instanceof g0) && (featureArrG = ((g0) x0Var).g(a0Var8)) != null) {
                                int length = featureArrG.length;
                                for (int i14 = 0; i14 < length; i14++) {
                                    if (t7.f.a(featureArrG[i14], feature)) {
                                        if (i14 < 0) {
                                            break;
                                        }
                                        arrayList2.add(x0Var);
                                        break;
                                    }
                                }
                            }
                        }
                        int size = arrayList2.size();
                        for (int i15 = 0; i15 < size; i15++) {
                            x0 x0Var2 = (x0) arrayList2.get(i15);
                            linkedList.remove(x0Var2);
                            x0Var2.b(new r7.j(feature));
                        }
                    }
                }
                return true;
            case 17:
                TelemetryData telemetryData = this.f10715c;
                if (telemetryData != null) {
                    if (telemetryData.f10842a > 0 || a()) {
                        if (this.f10716d == null) {
                            this.f10716d = new v7.c(this.f10717e, v7.c.j, t7.i.f34351b, r7.c.a.f32112c);
                        }
                        v7.c cVar2 = this.f10716d;
                        cVar2.getClass();
                        m.a aVarA = m.a();
                        aVarA.f10765c = new Feature[]{f8.d.f22779a};
                        aVarA.f10764b = false;
                        aVarA.f10763a = new ed.z(telemetryData, i11);
                        cVar2.c(2, aVarA.a());
                    }
                    this.f10715c = null;
                    return true;
                }
                return true;
            case 18:
                i0 i0Var = (i0) message.obj;
                if (i0Var.f10745c == 0) {
                    TelemetryData telemetryData2 = new TelemetryData(i0Var.f10744b, Arrays.asList(i0Var.f10743a));
                    if (this.f10716d == null) {
                        this.f10716d = new v7.c(this.f10717e, v7.c.j, t7.i.f34351b, r7.c.a.f32112c);
                    }
                    v7.c cVar3 = this.f10716d;
                    cVar3.getClass();
                    m.a aVarA2 = m.a();
                    aVarA2.f10765c = new Feature[]{f8.d.f22779a};
                    aVarA2.f10764b = false;
                    aVarA2.f10763a = new ed.z(telemetryData2, i11);
                    cVar3.c(2, aVarA2.a());
                    return true;
                }
                TelemetryData telemetryData3 = this.f10715c;
                if (telemetryData3 != null) {
                    List<MethodInvocation> list = telemetryData3.f10843b;
                    if (telemetryData3.f10842a != i0Var.f10744b || (list != null && list.size() >= i0Var.f10746d)) {
                        this.f10724m.removeMessages(17);
                        TelemetryData telemetryData4 = this.f10715c;
                        if (telemetryData4 != null) {
                            if (telemetryData4.f10842a > 0 || a()) {
                                if (this.f10716d == null) {
                                    this.f10716d = new v7.c(this.f10717e, v7.c.j, t7.i.f34351b, r7.c.a.f32112c);
                                }
                                v7.c cVar4 = this.f10716d;
                                cVar4.getClass();
                                m.a aVarA3 = m.a();
                                aVarA3.f10765c = new Feature[]{f8.d.f22779a};
                                aVarA3.f10764b = false;
                                aVarA3.f10763a = new ed.z(telemetryData4, i11);
                                cVar4.c(2, aVarA3.a());
                            }
                            this.f10715c = null;
                        }
                    } else {
                        TelemetryData telemetryData5 = this.f10715c;
                        MethodInvocation methodInvocation = i0Var.f10743a;
                        if (telemetryData5.f10843b == null) {
                            telemetryData5.f10843b = new ArrayList();
                        }
                        telemetryData5.f10843b.add(methodInvocation);
                    }
                }
                if (this.f10715c == null) {
                    ArrayList arrayList3 = new ArrayList();
                    arrayList3.add(i0Var.f10743a);
                    this.f10715c = new TelemetryData(i0Var.f10744b, arrayList3);
                    f8.f fVar3 = this.f10724m;
                    fVar3.sendMessageDelayed(fVar3.obtainMessage(17), i0Var.f10745c);
                    return true;
                }
                return true;
            case 19:
                this.f10714b = false;
                return true;
            default:
                StringBuilder sb3 = new StringBuilder(31);
                sb3.append("Unknown message id: ");
                sb3.append(i10);
                Log.w("GoogleApiManager", sb3.toString());
                return false;
        }
    }
}
