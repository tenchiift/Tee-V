package e2;

import android.animation.TypeEvaluator;
import androidx.appcompat.view.menu.r;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class g implements TypeEvaluator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g f21968a = new g();

    @Override // android.animation.TypeEvaluator
    public final Object evaluate(float f10, Object obj, Object obj2) {
        int iIntValue = ((Integer) obj).intValue();
        float f11 = ((iIntValue >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f12 = ((iIntValue >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f13 = ((iIntValue >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f14 = (iIntValue & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        int iIntValue2 = ((Integer) obj2).intValue();
        float f15 = ((iIntValue2 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f16 = ((iIntValue2 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f17 = ((iIntValue2 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float f18 = (iIntValue2 & SnappyFramed.STREAM_IDENTIFIER_FLAG) / 255.0f;
        float fPow = (float) Math.pow(f12, 2.2d);
        float fPow2 = (float) Math.pow(f13, 2.2d);
        float fPow3 = (float) Math.pow(f14, 2.2d);
        float fPow4 = (float) Math.pow(f16, 2.2d);
        float fPow5 = (float) Math.pow(f17, 2.2d);
        float fPow6 = (float) Math.pow(f18, 2.2d);
        float fD = r.d(f15, f11, f10, f11);
        float fD2 = r.d(fPow4, fPow, f10, fPow);
        float fD3 = r.d(fPow5, fPow2, f10, fPow2);
        float fD4 = r.d(fPow6, fPow3, f10, fPow3);
        float fPow7 = ((float) Math.pow(fD2, 0.45454545454545453d)) * 255.0f;
        float fPow8 = ((float) Math.pow(fD3, 0.45454545454545453d)) * 255.0f;
        return Integer.valueOf(Math.round(((float) Math.pow(fD4, 0.45454545454545453d)) * 255.0f) | (Math.round(fPow7) << 16) | (Math.round(fD * 255.0f) << 24) | (Math.round(fPow8) << 8));
    }
}
