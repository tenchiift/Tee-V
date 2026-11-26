package n1;

import androidx.lifecycle.p0;
import androidx.lifecycle.r;
import androidx.lifecycle.s0;
import androidx.lifecycle.t0;
import androidx.lifecycle.w0;
import androidx.lifecycle.x;
import java.io.PrintWriter;
import k7.c;
import v.h;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f28570a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f28571b;

    /* JADX INFO: renamed from: n1.a$a, reason: collision with other inner class name */
    public static class C0282a<D> extends x<D> {
        @Override // androidx.lifecycle.w
        public final void f() {
            throw null;
        }

        @Override // androidx.lifecycle.w
        public final void g() {
            throw null;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder(64);
            sb2.append("LoaderInfo{");
            sb2.append(Integer.toHexString(System.identityHashCode(this)));
            sb2.append(" #0 : ");
            sb2.append("null");
            sb2.append("}}");
            return sb2.toString();
        }
    }

    public static class b extends p0 {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final C0283a f28572e = new C0283a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final h<C0282a> f28573d = new h();

        /* JADX INFO: renamed from: n1.a$b$a, reason: collision with other inner class name */
        public static class C0283a implements s0 {
            @Override // androidx.lifecycle.s0
            public final p0 a(Class cls, m1.b bVar) {
                return new b();
            }

            @Override // androidx.lifecycle.s0
            public final <T extends p0> T b(Class<T> cls) {
                return new b();
            }
        }

        @Override // androidx.lifecycle.p0
        public final void b() {
            h<C0282a> hVar = this.f28573d;
            if (hVar.f() > 0) {
                ((C0282a) hVar.g(0)).getClass();
                throw null;
            }
            int i10 = hVar.f34887d;
            Object[] objArr = hVar.f34886c;
            for (int i11 = 0; i11 < i10; i11++) {
                objArr[i11] = null;
            }
            hVar.f34887d = 0;
            hVar.f34884a = false;
        }
    }

    public a(r rVar, w0 w0Var) {
        p0 p0VarB;
        this.f28570a = rVar;
        m1.a.C0275a c0275a = m1.a.C0275a.f28015b;
        String canonicalName = b.class.getCanonicalName();
        if (canonicalName == null) {
            throw new IllegalArgumentException("Local and anonymous classes can not be ViewModels");
        }
        String strConcat = "androidx.lifecycle.ViewModelProvider.DefaultKey:".concat(canonicalName);
        p0 p0Var = (p0) w0Var.f3019a.get(strConcat);
        boolean zIsInstance = b.class.isInstance(p0Var);
        b.C0283a c0283a = b.f28572e;
        if (!zIsInstance) {
            m1.b bVar = new m1.b(c0275a);
            bVar.a(t0.f2998a, strConcat);
            try {
                p0VarB = c0283a.a(b.class, bVar);
            } catch (AbstractMethodError unused) {
                p0VarB = c0283a.b(b.class);
            }
            p0Var = p0VarB;
            p0 p0Var2 = (p0) w0Var.f3019a.put(strConcat, p0Var);
            if (p0Var2 != null) {
                p0Var2.b();
            }
        }
        this.f28571b = (b) p0Var;
    }

    @Deprecated
    public final void s(String str, PrintWriter printWriter) {
        h<C0282a> hVar = this.f28571b.f28573d;
        if (hVar.f() > 0) {
            printWriter.print(str);
            printWriter.println("Loaders:");
            String str2 = str + "    ";
            if (hVar.f() <= 0) {
                return;
            }
            C0282a c0282a = (C0282a) hVar.g(0);
            printWriter.print(str);
            printWriter.print("  #");
            printWriter.print(hVar.d(0));
            printWriter.print(": ");
            printWriter.println(c0282a.toString());
            printWriter.print(str2);
            printWriter.print("mId=");
            printWriter.print(0);
            printWriter.print(" mArgs=");
            printWriter.println((Object) null);
            printWriter.print(str2);
            printWriter.print("mLoader=");
            printWriter.println((Object) null);
            throw null;
        }
    }

    public final String toString() {
        int iLastIndexOf;
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("LoaderManager{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" in ");
        r rVar = this.f28570a;
        if (rVar == null) {
            sb2.append("null");
        } else {
            String simpleName = rVar.getClass().getSimpleName();
            if (simpleName.length() <= 0 && (iLastIndexOf = (simpleName = rVar.getClass().getName()).lastIndexOf(46)) > 0) {
                simpleName = simpleName.substring(iLastIndexOf + 1);
            }
            sb2.append(simpleName);
            sb2.append('{');
            sb2.append(Integer.toHexString(System.identityHashCode(rVar)));
        }
        sb2.append("}}");
        return sb2.toString();
    }
}
