package coil.memory;

import android.graphics.Bitmap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f5975a;

    public a(h hVar) {
        this.f5975a = hVar;
    }

    @Override // coil.memory.g
    public final void a(int i10) {
    }

    @Override // coil.memory.g
    public final MemoryCache.b b(MemoryCache.Key key) {
        return null;
    }

    @Override // coil.memory.g
    public final void c() {
    }

    @Override // coil.memory.g
    public final void d(MemoryCache.Key key, Bitmap bitmap, Map<String, ? extends Object> map) {
        this.f5975a.d(key, bitmap, map, m3.a.a(bitmap));
    }
}
