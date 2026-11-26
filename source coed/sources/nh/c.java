package nh;

import android.view.Display;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.p {
    /* JADX WARN: Code duplicated, block: B:31:0x0046  */
    /* JADX WARN: Code duplicated, block: B:33:0x004a  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10;
        int iM = a4.b.m(((Display.Mode) obj).getRefreshRate());
        int iM2 = a4.b.m(((Display.Mode) obj2).getRefreshRate());
        if (iM == 100 && iM2 != 100) {
            i10 = -1;
        } else if (iM2 == 100 && iM != 100) {
            i10 = 1;
        } else if (iM == 50 && iM2 != 50) {
            i10 = -1;
        } else if (iM2 == 50 && iM != 50) {
            i10 = 1;
        } else if (iM == 120 && iM2 != 120) {
            i10 = -1;
        } else if (iM2 == 120 && iM != 120) {
            i10 = 1;
        } else if (iM == 60 && iM2 != 60) {
            i10 = -1;
        } else if (iM2 == 60 && iM != 60) {
            i10 = 1;
        } else if (iM > iM2) {
            i10 = -1;
        } else if (iM < iM2) {
            i10 = 1;
        } else {
            i10 = 0;
        }
        return Integer.valueOf(i10);
    }
}
