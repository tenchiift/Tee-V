package pa;

import android.content.Context;
import android.database.ContentObserver;
import android.media.AudioManager;
import android.os.Handler;
import androidx.lifecycle.s;
import com.unity3d.services.core.device.MimeTypes;
import j$.util.DesugarCollections;
import java.util.Iterator;
import oa.l;
import qa.c;
import qa.g;
import qa.h;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f30926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AudioManager f30927b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f30928c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h f30929d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f30930e;

    public a(Handler handler, Context context, s sVar, h hVar) {
        super(handler);
        this.f30926a = context;
        this.f30927b = (AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        this.f30928c = sVar;
        this.f30929d = hVar;
    }

    public final float a() {
        AudioManager audioManager = this.f30927b;
        int streamVolume = audioManager.getStreamVolume(3);
        int streamMaxVolume = audioManager.getStreamMaxVolume(3);
        this.f30928c.getClass();
        if (streamMaxVolume <= 0 || streamVolume <= 0) {
            return 0.0f;
        }
        float f10 = streamVolume / streamMaxVolume;
        if (f10 > 1.0f) {
            return 1.0f;
        }
        return f10;
    }

    public final void b() {
        float f10 = this.f30930e;
        h hVar = this.f30929d;
        hVar.f31621a = f10;
        if (hVar.f31624d == null) {
            hVar.f31624d = c.f31611c;
        }
        Iterator it = DesugarCollections.unmodifiableCollection(hVar.f31624d.f31613b).iterator();
        while (it.hasNext()) {
            sa.a aVar = ((l) it.next()).f29791e;
            g.f31619a.a(aVar.f(), "setDeviceVolume", Float.valueOf(f10), aVar.f32634a);
        }
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z10) {
        super.onChange(z10);
        float fA = a();
        if (fA != this.f30930e) {
            this.f30930e = fA;
            b();
        }
    }
}
