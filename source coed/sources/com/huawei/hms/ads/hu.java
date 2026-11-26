package com.huawei.hms.ads;

import com.iab.omid.library.huawei.adsession.media.Position;
import com.iab.omid.library.huawei.adsession.media.VastProperties;

/* JADX INFO: loaded from: classes3.dex */
public class hu implements hm {
    private static boolean Code = hb.Code("com.iab.omid.library.huawei.adsession.media.VastProperties");
    private final ht B;
    private Float C;
    private final boolean I;
    private final boolean V;
    private final VastProperties Z;

    private hu(float f10, boolean z10, ht htVar, VastProperties vastProperties) {
        this.V = false;
        this.C = Float.valueOf(0.0f);
        this.C = Float.valueOf(f10);
        this.I = z10;
        this.B = htVar;
        this.Z = vastProperties;
    }

    private hu(boolean z10, ht htVar, VastProperties vastProperties) {
        this.V = false;
        this.C = Float.valueOf(0.0f);
        this.I = z10;
        this.B = htVar;
        this.Z = vastProperties;
    }

    public static hu Code(float f10, boolean z10, ht htVar) {
        Position positionCode;
        return new hu(f10, z10, htVar, (htVar == null || !Code() || (positionCode = ht.Code(htVar)) == null) ? null : VastProperties.createVastPropertiesForSkippableMedia(f10, z10, positionCode));
    }

    public static hu Code(boolean z10, ht htVar) {
        Position positionCode;
        return new hu(z10, htVar, (htVar == null || !Code() || (positionCode = ht.Code(htVar)) == null) ? null : VastProperties.createVastPropertiesForNonSkippableMedia(z10, positionCode));
    }

    public static boolean Code() {
        return Code;
    }

    public ht B() {
        return this.B;
    }

    public VastProperties C() {
        return this.Z;
    }

    public Float I() {
        return this.C;
    }

    public boolean V() {
        return false;
    }

    public boolean Z() {
        return this.I;
    }
}
