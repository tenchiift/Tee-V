package c5;

import android.view.WindowManager;
import com.applovin.impl.j5;
import com.applovin.impl.u4;
import com.applovin.impl.y1;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements d7.o.a, q.a, com.applovin.impl.sdk.d.b, u4.b, VerticalSeekBar.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5239a;

    public /* synthetic */ r(Object obj) {
        this.f5239a = obj;
    }

    @Override // com.applovin.impl.sdk.d.b
    public void a(com.applovin.impl.sdk.d.a aVar) {
        ((com.applovin.impl.sdk.e) this.f5239a).c(aVar);
    }

    @Override // com.applovin.impl.u4.b
    public void a(boolean z10, Object obj, Object obj2) {
        ((y1) this.f5239a).a(z10, (Void) obj, (Void) obj2);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((com.applovin.impl.sdk.ad.b) this.f5239a).i((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).j(((e1) this.f5239a).j);
    }

    @Override // studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar.a
    public void onProgress(int i10) {
        PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) this.f5239a;
        int i11 = PlayerLayerOverlayView.u;
        int iMax = Math.max(20, Math.min(i10, SnappyFramed.STREAM_IDENTIFIER_FLAG));
        PlayerLayerOverlayView.b(playerLayerOverlayView.f33770a, playerLayerOverlayView.f33788t);
        nh.u uVar = playerLayerOverlayView.j;
        if (uVar == null) {
            uVar = null;
        }
        PlayerActivity playerActivity = uVar.f29189a;
        WindowManager.LayoutParams attributes = playerActivity.getWindow().getAttributes();
        float f10 = iMax / SnappyFramed.STREAM_IDENTIFIER_FLAG;
        attributes.screenBrightness = f10;
        lh.q.f27956c = Float.valueOf(f10);
        playerActivity.getWindow().setAttributes(attributes);
        playerLayerOverlayView.a(PlayerLayerOverlayView.b.f33792b);
    }
}
