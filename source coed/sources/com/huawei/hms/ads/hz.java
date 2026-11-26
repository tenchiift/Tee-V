package com.huawei.hms.ads;

import com.iab.omid.library.huawei.adsession.media.Position;
import com.iab.omid.library.huawei.adsession.media.VastProperties;

/* JADX INFO: loaded from: classes3.dex */
public class hz implements hm {
    private static boolean Code = hb.Code("com.iab.omid.library.huawei.adsession.media.VastProperties");
    private final hy B;
    private Float C;
    private final boolean I;
    private final boolean V;
    private final VastProperties Z;

    private hz(float f10, boolean z10, hy hyVar, VastProperties vastProperties) {
        this.V = false;
        this.C = Float.valueOf(0.0f);
        this.C = Float.valueOf(f10);
        this.I = z10;
        this.B = hyVar;
        this.Z = vastProperties;
    }

    private hz(boolean z10, hy hyVar, VastProperties vastProperties) {
        this.V = false;
        this.C = Float.valueOf(0.0f);
        this.I = z10;
        this.B = hyVar;
        this.Z = vastProperties;
    }

    public static hz Code(float f10, boolean z10, hy hyVar) {
        Position positionCode;
        return new hz(f10, z10, hyVar, (hyVar == null || !Code() || (positionCode = hy.Code(hyVar)) == null) ? null : VastProperties.createVastPropertiesForSkippableMedia(f10, z10, positionCode));
    }

    public static hz Code(boolean z10, hy hyVar) {
        Position positionCode;
        VastProperties vastPropertiesCreateVastPropertiesForNonSkippableMedia = null;
        if (!Code) {
            return null;
        }
        if (hyVar != null && hy.Code() && (positionCode = hy.Code(hyVar)) != null) {
            vastPropertiesCreateVastPropertiesForNonSkippableMedia = VastProperties.createVastPropertiesForNonSkippableMedia(z10, positionCode);
        }
        return new hz(z10, hyVar, vastPropertiesCreateVastPropertiesForNonSkippableMedia);
    }

    public static boolean Code() {
        return Code;
    }

    public VastProperties V() {
        return this.Z;
    }
}
