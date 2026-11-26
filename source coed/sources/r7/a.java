package r7;

import android.accounts.Account;
import android.content.Context;
import android.os.Looper;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.api.internal.a0;
import com.google.android.gms.common.api.internal.z;
import java.util.Set;
import r7.a.c;

/* JADX INFO: loaded from: classes.dex */
public final class a<O extends c> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AbstractC0328a<?, O> f32099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32100b;

    /* JADX INFO: renamed from: r7.a$a, reason: collision with other inner class name */
    public static abstract class AbstractC0328a<T extends e, O> extends d<T, O> {
        public e a(Context context, Looper looper, t7.b bVar, Object obj, a0 a0Var, a0 a0Var2) {
            throw new UnsupportedOperationException("buildClient must be implemented");
        }

        @Deprecated
        public T b(Context context, Looper looper, t7.b bVar, O o10, r7.d.a aVar, r7.d.b bVar2) {
            return (T) a(context, looper, bVar, o10, (a0) aVar, (a0) bVar2);
        }
    }

    public static class b<C> {
    }

    public interface c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final C0330c f32101a = new C0330c();

        /* JADX INFO: renamed from: r7.a$c$a, reason: collision with other inner class name */
        public interface InterfaceC0329a extends c {
            Account b();
        }

        public interface b extends c {
            GoogleSignInAccount a();
        }

        /* JADX INFO: renamed from: r7.a$c$c, reason: collision with other inner class name */
        public static final class C0330c implements c {
        }
    }

    public static abstract class d<T, O> {
    }

    public interface e {
        void a(String str);

        void b(t7.a.c cVar);

        boolean c();

        String d();

        boolean e();

        boolean f();

        Set<Scope> i();

        void j(com.google.android.gms.common.internal.b bVar, Set<Scope> set);

        void k(z zVar);

        void l();

        boolean m();

        int n();

        Feature[] o();

        String p();
    }

    public static final class f<C extends e> extends b<C> {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <C extends e> a(String str, AbstractC0328a<C, O> abstractC0328a, f<C> fVar) {
        this.f32100b = str;
        this.f32099a = abstractC0328a;
    }
}
