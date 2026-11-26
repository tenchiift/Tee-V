package q9;

import java.io.Serializable;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public final class q extends f implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @NullableDecl
    public final K f31577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @NullableDecl
    public final V f31578b;

    public q(@NullableDecl K k10, @NullableDecl V v3) {
        this.f31577a = k10;
        this.f31578b = v3;
    }

    @Override // java.util.Map.Entry
    @NullableDecl
    public final K getKey() {
        return this.f31577a;
    }

    @Override // java.util.Map.Entry
    @NullableDecl
    public final V getValue() {
        return this.f31578b;
    }

    @Override // java.util.Map.Entry
    public final V setValue(V v3) {
        throw new UnsupportedOperationException();
    }
}
