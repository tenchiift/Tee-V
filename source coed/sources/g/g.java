package g;

import android.content.Intent;
import java.util.ArrayList;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class g extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f23055a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f23056b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h.a<Object, Object> f23057c;

    public g(d dVar, String str, h.a<Object, Object> aVar) {
        this.f23055a = dVar;
        this.f23056b = str;
        this.f23057c = aVar;
    }

    @Override // g.b
    public final void a(Intent intent) {
        d dVar = this.f23055a;
        ArrayList arrayList = dVar.f23043d;
        LinkedHashMap linkedHashMap = dVar.f23041b;
        String str = this.f23056b;
        Object obj = linkedHashMap.get(str);
        h.a<Object, Object> aVar = this.f23057c;
        if (obj == null) {
            throw new IllegalStateException(("Attempting to launch an unregistered ActivityResultLauncher with contract " + aVar + " and input " + intent + ". You must ensure the ActivityResultLauncher is registered before calling launch().").toString());
        }
        int iIntValue = ((Number) obj).intValue();
        arrayList.add(str);
        try {
            dVar.b(iIntValue, aVar, intent);
        } catch (Exception e10) {
            arrayList.remove(str);
            throw e10;
        }
    }
}
