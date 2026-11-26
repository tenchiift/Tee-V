package e6;

import android.net.Uri;
import c7.k;
import c7.z;
import com.google.android.exoplayer2.offline.StreamKey;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements z.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z.a<? extends T> f22350a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<StreamKey> f22351b;

    public c(z.a<? extends T> aVar, List<StreamKey> list) {
        this.f22350a = aVar;
        this.f22351b = list;
    }

    @Override // c7.z.a
    public final Object a(Uri uri, k kVar) throws IOException {
        b bVar = (b) this.f22350a.a(uri, kVar);
        List<StreamKey> list = this.f22351b;
        return list.isEmpty() ? bVar : (b) bVar.a(list);
    }
}
