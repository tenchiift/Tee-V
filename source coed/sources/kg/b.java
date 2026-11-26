package kg;

import android.view.Display;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.p {
    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    /* JADX WARN: Code duplicated, block: B:19:0x004a  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10;
        Display.Mode mode = (Display.Mode) obj;
        Display.Mode mode2 = (Display.Mode) obj2;
        if (mode.getPhysicalWidth() > mode2.getPhysicalWidth()) {
            i10 = -1;
        } else if (mode.getPhysicalWidth() < mode2.getPhysicalWidth()) {
            i10 = 1;
        } else if (mode.getPhysicalHeight() > mode2.getPhysicalHeight()) {
            i10 = -1;
        } else if (mode.getPhysicalHeight() < mode2.getPhysicalHeight()) {
            i10 = 1;
        } else if (mode.getRefreshRate() > mode2.getRefreshRate()) {
            i10 = -1;
        } else if (mode.getRefreshRate() < mode2.getRefreshRate()) {
            i10 = 1;
        } else {
            i10 = 0;
        }
        return Integer.valueOf(i10);
    }
}
