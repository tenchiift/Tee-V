package q9;

import java.util.AbstractMap;
import java.util.Collection;
import java.util.Map;
import java.util.Set;
import org.checkerframework.checker.nullness.compatqual.MonotonicNonNullDecl;
import q9.e.a.C0312a;

/* JADX INFO: loaded from: classes.dex */
public abstract class e0 extends AbstractMap {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient e.a.C0312a f31510a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @MonotonicNonNullDecl
    public transient d0 f31511b;

    @Override // java.util.AbstractMap, java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        e.a.C0312a c0312a = this.f31510a;
        if (c0312a != null) {
            return c0312a;
        }
        e.a.C0312a c0312a2 = ((e.a) this).new C0312a();
        this.f31510a = c0312a2;
        return c0312a2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final Collection<V> values() {
        d0 d0Var = this.f31511b;
        if (d0Var != null) {
            return d0Var;
        }
        d0 d0Var2 = new d0(this);
        this.f31511b = d0Var2;
        return d0Var2;
    }
}
