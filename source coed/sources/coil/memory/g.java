package coil.memory;

import android.graphics.Bitmap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public interface g {
    void a(int i10);

    MemoryCache.b b(MemoryCache.Key key);

    void c();

    void d(MemoryCache.Key key, Bitmap bitmap, Map<String, ? extends Object> map);
}
