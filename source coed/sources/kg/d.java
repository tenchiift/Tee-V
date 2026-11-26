package kg;

import android.view.Display;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.RoundingMode;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.l {
    @Override // pc.l
    public final Object invoke(Object obj) {
        BigDecimal scale = BigDecimal.valueOf(((Display.Mode) obj).getRefreshRate()).setScale(2, RoundingMode.HALF_EVEN);
        return (scale.signum() == 0 ? new BigDecimal(BigInteger.ZERO, 0) : scale.stripTrailingZeros()).toPlainString();
    }
}
