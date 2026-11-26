package r7;

import ah.s0;
import android.accounts.Account;
import android.content.Context;
import android.os.Build;
import android.os.Looper;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.api.internal.j0;
import com.google.android.gms.common.api.internal.r0;
import com.google.android.gms.common.api.internal.v0;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.lang.reflect.InvocationTargetException;
import java.util.Collection;
import java.util.Collections;
import r7.a.c;

/* JADX INFO: loaded from: classes.dex */
public abstract class c<O extends r7.a.c> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f32103a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32104b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r7.a<O> f32105c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final O f32106d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.android.gms.common.api.internal.a<O> f32107e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Looper f32108f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f32109g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final s0 f32110h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final com.google.android.gms.common.api.internal.e f32111i;

    public static class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f32112c = new a(new s0(), Looper.getMainLooper());

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final s0 f32113a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Looper f32114b;

        public a(s0 s0Var, Looper looper) {
            this.f32113a = s0Var;
            this.f32114b = looper;
        }
    }

    public c() {
        throw null;
    }

    public c(Context context, r7.a<O> aVar, O o10, a aVar2) {
        t7.g.g(context, "Null context is not permitted.");
        t7.g.g(aVar, "Api must not be null.");
        t7.g.g(aVar2, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead.");
        this.f32103a = context.getApplicationContext();
        String str = null;
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                str = (String) Context.class.getMethod("getAttributionTag", null).invoke(context, null);
            } catch (IllegalAccessException | NoSuchMethodException | InvocationTargetException unused) {
            }
        }
        this.f32104b = str;
        this.f32105c = aVar;
        this.f32106d = o10;
        this.f32108f = aVar2.f32114b;
        this.f32107e = new com.google.android.gms.common.api.internal.a(aVar, o10, str);
        com.google.android.gms.common.api.internal.e eVarF = com.google.android.gms.common.api.internal.e.f(this.f32103a);
        this.f32111i = eVarF;
        this.f32109g = eVarF.f10720h.getAndIncrement();
        this.f32110h = aVar2.f32113a;
        f8.f fVar = eVarF.f10724m;
        fVar.sendMessage(fVar.obtainMessage(7, this));
    }

    public final t7.b.a a() {
        GoogleSignInAccount googleSignInAccountA;
        GoogleSignInAccount googleSignInAccountA2;
        t7.b.a aVar = new t7.b.a();
        O o10 = this.f32106d;
        boolean z10 = o10 instanceof r7.a.c.b;
        Account accountB = null;
        if (z10 && (googleSignInAccountA2 = ((r7.a.c.b) o10).a()) != null) {
            String str = googleSignInAccountA2.f10322d;
            if (str != null) {
                accountB = new Account(str, "com.google");
            }
        } else if (o10 instanceof r7.a.c.InterfaceC0329a) {
            accountB = ((r7.a.c.InterfaceC0329a) o10).b();
        }
        aVar.f34324a = accountB;
        Collection<? extends Scope> collectionF = (!z10 || (googleSignInAccountA = ((r7.a.c.b) o10).a()) == null) ? Collections.EMPTY_SET : googleSignInAccountA.f();
        if (aVar.f34325b == null) {
            aVar.f34325b = new v.b<>(0);
        }
        aVar.f34325b.addAll(collectionF);
        Context context = this.f32103a;
        aVar.f34327d = context.getClass().getName();
        aVar.f34326c = context.getPackageName();
        return aVar;
    }

    public final com.google.android.gms.common.api.internal.h b(o7.g gVar) {
        Looper looper = this.f32108f;
        t7.g.g(gVar, "Listener must not be null");
        t7.g.g(looper, "Looper must not be null");
        com.google.android.gms.common.api.internal.h hVar = new com.google.android.gms.common.api.internal.h();
        new g8.e(looper);
        t7.g.c("castDeviceControllerListenerKey");
        hVar.f10736a = new com.google.android.gms.common.api.internal.h.a<>(gVar);
        return hVar;
    }

    public final Task c(int i10, r0 r0Var) {
        TaskCompletionSource taskCompletionSource = new TaskCompletionSource();
        com.google.android.gms.common.api.internal.e eVar = this.f32111i;
        eVar.getClass();
        eVar.e(taskCompletionSource, r0Var.f10762c, this);
        v0 v0Var = new v0(i10, r0Var, taskCompletionSource, this.f32110h);
        f8.f fVar = eVar.f10724m;
        fVar.sendMessage(fVar.obtainMessage(4, new j0(v0Var, eVar.f10721i.get(), this)));
        return taskCompletionSource.getTask();
    }
}
