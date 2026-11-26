package nh;

import android.view.Display;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ double f29093a;

    /* JADX WARN: Code duplicated, block: B:34:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:37:0x00ca  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10;
        Display.Mode mode = (Display.Mode) obj;
        Display.Mode mode2 = (Display.Mode) obj2;
        if (mode.getPhysicalWidth() < mode2.getPhysicalWidth()) {
            i10 = -1;
        } else if (mode.getPhysicalWidth() > mode2.getPhysicalWidth()) {
            i10 = 1;
        } else if (mode.getPhysicalHeight() < mode2.getPhysicalHeight()) {
            i10 = -1;
        } else if (mode.getPhysicalHeight() > mode2.getPhysicalHeight()) {
            i10 = 1;
        } else {
            float refreshRate = mode.getRefreshRate();
            float refreshRate2 = mode.getRefreshRate();
            double d10 = this.f29093a;
            if (refreshRate != refreshRate2 && mode.getRefreshRate() == ((float) d10)) {
                i10 = -1;
            } else if (mode2.getRefreshRate() != mode2.getRefreshRate() && mode2.getRefreshRate() == ((float) d10)) {
                i10 = 1;
            } else {
                List<Integer> list = e.f29112a;
                if (e.f(Float.valueOf(mode.getRefreshRate()), Double.valueOf(d10)) < e.f(Float.valueOf(mode2.getRefreshRate()), Double.valueOf(d10))) {
                    i10 = -1;
                } else if (e.f(Float.valueOf(mode.getRefreshRate()), Double.valueOf(d10)) > e.f(Float.valueOf(mode2.getRefreshRate()), Double.valueOf(d10))) {
                    i10 = 1;
                } else if (mode.getRefreshRate() > mode2.getRefreshRate()) {
                    i10 = -1;
                } else if (mode.getRefreshRate() < mode2.getRefreshRate()) {
                    i10 = 1;
                } else {
                    i10 = 0;
                }
            }
        }
        return Integer.valueOf(i10);
    }
}
