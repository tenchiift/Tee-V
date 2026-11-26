package q9;

import java.io.Serializable;
import java.util.Map;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class u<K, V> extends h<K, V> implements Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient t<K, ? extends p<V>> f31595d;

    public static class a<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public l f31596a;
    }

    public u(t<K, ? extends p<V>> tVar, int i10) {
        this.f31595d = tVar;
    }

    @Override // q9.g
    public final boolean a(@NullableDecl Object obj) {
        return obj != null && super.a(obj);
    }

    @Override // q9.f0
    public final Map k() {
        return this.f31595d;
    }
}
