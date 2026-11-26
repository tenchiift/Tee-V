package com.google.android.gms.internal.cast;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Looper;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.cast.CastDevice;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.checkerframework.dataflow.qual.Pure;

/* JADX INFO: loaded from: classes.dex */
public final class z1 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final o7.b f11247g = new o7.b("ApplicationAnalytics");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0 f11248a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b2 f11249b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SharedPreferences f11252e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a2 f11253f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i0 f11251d = new i0(Looper.getMainLooper());

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x0 f11250c = new Runnable() { // from class: com.google.android.gms.internal.cast.x0
        @Override // java.lang.Runnable
        public final void run() {
            z1 z1Var = this.f11221a;
            a2 a2Var = z1Var.f11253f;
            if (a2Var != null) {
                z1Var.f11248a.a((x2) z1Var.f11249b.b(a2Var).d(), 223);
            }
            z1Var.f();
        }
    };

    /* JADX WARN: Type inference failed for: r1v3, types: [com.google.android.gms.internal.cast.x0] */
    public z1(SharedPreferences sharedPreferences, j0 j0Var, Bundle bundle, String str) {
        this.f11252e = sharedPreferences;
        this.f11248a = j0Var;
        this.f11249b = new b2(bundle, str);
    }

    public static void a(z1 z1Var, j7.c cVar, int i10) {
        z1Var.d(cVar);
        z1Var.f11248a.a(z1Var.f11249b.a(z1Var.f11253f, i10), 228);
        z1Var.f11251d.removeCallbacks(z1Var.f11250c);
        z1Var.f11253f = null;
    }

    public static void b(z1 z1Var) {
        a2 a2Var = z1Var.f11253f;
        SharedPreferences sharedPreferences = z1Var.f11252e;
        a2Var.getClass();
        a2.f10888i.a("Save the ApplicationAnalyticsSession to SharedPreferences %s", sharedPreferences);
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.putString("application_id", a2Var.f10889a);
        editorEdit.putString("receiver_metrics_id", a2Var.f10890b);
        editorEdit.putLong("analytics_session_id", a2Var.f10891c);
        editorEdit.putInt("event_sequence_number", a2Var.f10892d);
        editorEdit.putString("receiver_session_id", a2Var.f10893e);
        editorEdit.putInt("device_capabilities", a2Var.f10894f);
        editorEdit.putString("device_model_name", a2Var.f10895g);
        editorEdit.putInt("analytics_session_start_type", a2Var.f10896h);
        editorEdit.apply();
    }

    @Pure
    public static String c() {
        o7.b bVar = j7.b.f25570h;
        t7.g.b("Must be called from the main thread.");
        j7.b bVar2 = j7.b.j;
        t7.g.f(bVar2);
        t7.g.b("Must be called from the main thread.");
        return bVar2.f25576e.f10514a;
    }

    @EnsuresNonNull({"analyticsSession"})
    public final void d(j7.c cVar) {
        CastDevice castDevice;
        a2 a2Var;
        if (!g()) {
            o7.b bVar = f11247g;
            Log.w(bVar.f29671a, bVar.d("The analyticsSession should not be null for logging. Create a dummy one.", new Object[0]));
            e(cVar);
            return;
        }
        if (cVar != null) {
            t7.g.b("Must be called from the main thread.");
            castDevice = cVar.j;
        } else {
            castDevice = null;
        }
        if (castDevice != null) {
            String str = castDevice.f10373l;
            if (!TextUtils.equals(this.f11253f.f10890b, str) && (a2Var = this.f11253f) != null) {
                a2Var.f10890b = str;
                a2Var.f10894f = castDevice.f10371i;
                a2Var.f10895g = castDevice.f10367e;
            }
        }
        t7.g.f(this.f11253f);
    }

    @EnsuresNonNull({"analyticsSession"})
    public final void e(j7.c cVar) {
        CastDevice castDevice;
        a2 a2Var;
        int i10 = 0;
        f11247g.a("Create a new ApplicationAnalyticsSession based on CastSession", new Object[0]);
        a2 a2Var2 = new a2();
        a2.j++;
        this.f11253f = a2Var2;
        a2Var2.f10889a = c();
        if (cVar == null) {
            castDevice = null;
        } else {
            t7.g.b("Must be called from the main thread.");
            castDevice = cVar.j;
        }
        if (castDevice != null && (a2Var = this.f11253f) != null) {
            a2Var.f10890b = castDevice.f10373l;
            a2Var.f10894f = castDevice.f10371i;
            a2Var.f10895g = castDevice.f10367e;
        }
        t7.g.f(this.f11253f);
        a2 a2Var3 = this.f11253f;
        if (cVar != null) {
            t7.g.b("Must be called from the main thread.");
            j7.s sVar = cVar.f25596a;
            if (sVar != null) {
                try {
                    if (sVar.h() >= 211100000) {
                        i10 = sVar.i();
                    }
                } catch (RemoteException unused) {
                    j7.f.f25595b.b("Unable to call %s on %s.", "getSessionStartType", j7.s.class.getSimpleName());
                }
            }
        }
        a2Var3.f10896h = i10;
        t7.g.f(this.f11253f);
    }

    public final void f() {
        i0 i0Var = this.f11251d;
        t7.g.f(i0Var);
        x0 x0Var = this.f11250c;
        t7.g.f(x0Var);
        i0Var.postDelayed(x0Var, 300000L);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @EnsuresNonNullIf(expression = {"analyticsSession"}, result = true)
    public final boolean g() {
        String str;
        a2 a2Var = this.f11253f;
        o7.b bVar = f11247g;
        if (a2Var == null) {
            bVar.a("The analytics session is null when matching with application ID.", new Object[0]);
            return false;
        }
        String strC = c();
        if (strC == null || (str = this.f11253f.f10889a) == null || !TextUtils.equals(str, strC)) {
            bVar.a("The analytics session doesn't match the application ID %s", strC);
            return false;
        }
        t7.g.f(this.f11253f);
        return true;
    }

    public final boolean h(String str) {
        String str2;
        if (!g()) {
            return false;
        }
        t7.g.f(this.f11253f);
        if (str != null && (str2 = this.f11253f.f10893e) != null && TextUtils.equals(str2, str)) {
            return true;
        }
        f11247g.a("The analytics session doesn't match the receiver session ID %s.", str);
        return false;
    }
}
