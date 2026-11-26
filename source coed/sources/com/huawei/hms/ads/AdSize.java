package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.hms.ads.annotation.GlobalApi;
import com.huawei.openalliance.ad.utils.d;

/* JADX INFO: loaded from: classes3.dex */
public class AdSize {

    @GlobalApi
    public static final AdSize AD_SIZE_SMART = new AdSize(-1, -2);
    protected static final int B = -5;
    protected static final int Code = -1;
    private static final int D = -1;
    protected static final int I = -4;
    private static final float L = 10.0f;
    protected static final int V = -3;
    protected static final int Z = -2;
    protected final int C;
    protected int F = 0;
    protected final int S;

    public interface a {
        public static final int Code = 0;
        public static final int V = 1;
    }

    @GlobalApi
    public AdSize(int i10, int i11) {
        if (Code(i10) && V(i11)) {
            this.C = i10;
            this.S = i11;
        } else {
            this.C = 0;
            this.S = 0;
        }
    }

    public static boolean Code(int i10) {
        return i10 > 0 || i10 == -1 || i10 == -3;
    }

    private boolean I(Context context) {
        if (this.F == 1) {
            int widthPx = getWidthPx(context);
            int heightPx = getHeightPx(context);
            if (heightPx != 0 && widthPx / heightPx > L) {
                return true;
            }
        }
        return false;
    }

    public static boolean V(int i10) {
        return i10 > 0 || i10 == -2 || i10 == -4 || i10 == -5;
    }

    public int Code(Context context) {
        return !I(context) ? getHeightPx(context) : d.Code(context, getWidthPx(context));
    }

    public int V(Context context) {
        return !I(context) ? getWidthPx(context) : d.V(context, getWidthPx(context));
    }

    public boolean equals(Object obj) {
        if (obj instanceof AdSize) {
            AdSize adSize = (AdSize) obj;
            if (this.C == adSize.C && this.S == adSize.S && this.F == adSize.F) {
                return true;
            }
        }
        return false;
    }

    @GlobalApi
    public int getHeight() {
        return this.S;
    }

    public int getHeightPx(Context context) {
        if (!V(this.S)) {
            return -1;
        }
        int i10 = this.S;
        if (i10 == -2) {
            return d.S(context);
        }
        return i10 == -5 ? d.F(context) : d.I(context, i10);
    }

    @GlobalApi
    public int getWidth() {
        return this.C;
    }

    public int getWidthPx(Context context) {
        if (!Code(this.C)) {
            return -1;
        }
        int i10 = this.C;
        return i10 == -1 ? d.V(context) : d.I(context, i10);
    }

    public int hashCode() {
        int iHashCode = Code(this.C) ? Integer.valueOf(this.C).hashCode() : -1;
        int iHashCode2 = V(this.S) ? Integer.valueOf(this.S).hashCode() : -1;
        int i10 = this.F;
        return iHashCode & super.hashCode() & iHashCode2 & ((i10 == 0 || i10 == 1) ? Integer.valueOf(i10).hashCode() : -1);
    }
}
