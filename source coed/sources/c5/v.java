package c5;

import com.applovin.impl.e6;
import com.applovin.impl.r2;
import com.applovin.impl.u4;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class v implements u4.b, d7.o.a, MediaPlayer.EventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5308a;

    public /* synthetic */ v(Object obj) {
        this.f5308a = obj;
    }

    @Override // com.applovin.impl.u4.b
    public void a(boolean z10, Object obj, Object obj2) {
        ((e6) this.f5308a).a(z10, (r2) obj, (Exception) obj2);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).R((t0) this.f5308a, 2);
    }

    @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
    public void onEvent(AbstractVLCEvent abstractVLCEvent) {
        pc.a<cc.r> aVar;
        tg.f fVar = (tg.f) this.f5308a;
        int i10 = ((MediaPlayer.Event) abstractVLCEvent).type;
        if (i10 == 265 || i10 == 266) {
            fVar.h(true);
        } else if (i10 == 274 && (aVar = fVar.f34462b) != null) {
            aVar.invoke();
        }
    }
}
