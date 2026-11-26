package l9;

import ag.h0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends h0 {
    @Override // ag.h0
    public final void q(n nVar, float f10, float f11) {
        float f12 = f11 * f10;
        nVar.d(0.0f, f12, 180.0f, 90.0f);
        double d10 = f12;
        nVar.c((float) (Math.sin(Math.toRadians(90.0f)) * d10), (float) (Math.sin(Math.toRadians(0.0f)) * d10));
    }
}
