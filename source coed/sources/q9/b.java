package q9;

import java.util.Iterator;
import java.util.NoSuchElementException;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class b<T> extends v0<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f31469a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @NullableDecl
    public T f31470b;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f31471a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f31472b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f31473c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f31474d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ a[] f31475e;

        static {
            a aVar = new a("READY", 0);
            f31471a = aVar;
            a aVar2 = new a("NOT_READY", 1);
            f31472b = aVar2;
            a aVar3 = new a("DONE", 2);
            f31473c = aVar3;
            a aVar4 = new a("FAILED", 3);
            f31474d = aVar4;
            f31475e = new a[]{aVar, aVar2, aVar3, aVar4};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f31475e.clone();
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        a aVar;
        T t10;
        a aVar2 = this.f31469a;
        a aVar3 = a.f31474d;
        if (aVar2 == aVar3) {
            throw new IllegalStateException();
        }
        int iOrdinal = aVar2.ordinal();
        if (iOrdinal == 0) {
            return true;
        }
        if (iOrdinal == 2) {
            return false;
        }
        this.f31469a = aVar3;
        q0 q0Var = (q0) this;
        do {
            Iterator<Object> it = q0Var.f31579c;
            boolean zHasNext = it.hasNext();
            aVar = a.f31473c;
            if (!zHasNext) {
                q0Var.f31469a = aVar;
                t10 = null;
                break;
            }
            t10 = (T) it.next();
        } while (!q0Var.f31580d.f31587b.contains(t10));
        this.f31470b = t10;
        if (this.f31469a == aVar) {
            return false;
        }
        this.f31469a = a.f31471a;
        return true;
    }

    @Override // java.util.Iterator
    public final T next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f31469a = a.f31472b;
        T t10 = this.f31470b;
        this.f31470b = null;
        return t10;
    }
}
