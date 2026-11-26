package androidx.appcompat.widget;

import c5.g1;
import org.videolan.libvlc.interfaces.IVLCVout;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a0 implements d7.o.a, IVLCVout.OnNewVideoLayoutListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1975a = 5;

    public /* synthetic */ a0() {
    }

    public /* synthetic */ a0(d5.b.a aVar, int i10, g1.e eVar, g1.e eVar2) {
    }

    public /* synthetic */ a0(d5.b.a aVar, boolean z10) {
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1975a) {
            case 3:
                bVar.e();
                bVar.o0();
                break;
            default:
                bVar.U();
                break;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.OnNewVideoLayoutListener
    public void onNewVideoLayout(IVLCVout iVLCVout, int i10, int i11, int i12, int i13, int i14, int i15) {
    }
}
