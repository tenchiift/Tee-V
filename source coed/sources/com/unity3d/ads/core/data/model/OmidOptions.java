package com.unity3d.ads.core.data.model;

import kotlin.jvm.internal.l;
import oa.f;
import oa.g;
import oa.i;

/* JADX INFO: loaded from: classes3.dex */
public final class OmidOptions {
    private final f creativeType;
    private final String customReferenceData;
    private final i impressionOwner;
    private final g impressionType;
    private final boolean isolateVerificationScripts;
    private final i mediaEventsOwner;
    private final i videoEventsOwner;

    public OmidOptions() {
        this(false, null, null, null, null, null, null, 127, null);
    }

    public OmidOptions(boolean z10, i iVar, i iVar2, String str, g gVar, f fVar, i iVar3) {
        this.isolateVerificationScripts = z10;
        this.impressionOwner = iVar;
        this.videoEventsOwner = iVar2;
        this.customReferenceData = str;
        this.impressionType = gVar;
        this.creativeType = fVar;
        this.mediaEventsOwner = iVar3;
    }

    public /* synthetic */ OmidOptions(boolean z10, i iVar, i iVar2, String str, g gVar, f fVar, i iVar3, int i10, kotlin.jvm.internal.g gVar2) {
        this((i10 & 1) != 0 ? false : z10, (i10 & 2) != 0 ? null : iVar, (i10 & 4) != 0 ? null : iVar2, (i10 & 8) != 0 ? null : str, (i10 & 16) != 0 ? null : gVar, (i10 & 32) != 0 ? null : fVar, (i10 & 64) != 0 ? null : iVar3);
    }

    public static /* synthetic */ OmidOptions copy$default(OmidOptions omidOptions, boolean z10, i iVar, i iVar2, String str, g gVar, f fVar, i iVar3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            z10 = omidOptions.isolateVerificationScripts;
        }
        if ((i10 & 2) != 0) {
            iVar = omidOptions.impressionOwner;
        }
        if ((i10 & 4) != 0) {
            iVar2 = omidOptions.videoEventsOwner;
        }
        if ((i10 & 8) != 0) {
            str = omidOptions.customReferenceData;
        }
        if ((i10 & 16) != 0) {
            gVar = omidOptions.impressionType;
        }
        if ((i10 & 32) != 0) {
            fVar = omidOptions.creativeType;
        }
        if ((i10 & 64) != 0) {
            iVar3 = omidOptions.mediaEventsOwner;
        }
        f fVar2 = fVar;
        i iVar4 = iVar3;
        g gVar2 = gVar;
        i iVar5 = iVar2;
        return omidOptions.copy(z10, iVar, iVar5, str, gVar2, fVar2, iVar4);
    }

    public final boolean component1() {
        return this.isolateVerificationScripts;
    }

    public final i component2() {
        return this.impressionOwner;
    }

    public final i component3() {
        return this.videoEventsOwner;
    }

    public final String component4() {
        return this.customReferenceData;
    }

    public final g component5() {
        return this.impressionType;
    }

    public final f component6() {
        return this.creativeType;
    }

    public final i component7() {
        return this.mediaEventsOwner;
    }

    public final OmidOptions copy(boolean z10, i iVar, i iVar2, String str, g gVar, f fVar, i iVar3) {
        return new OmidOptions(z10, iVar, iVar2, str, gVar, fVar, iVar3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof OmidOptions)) {
            return false;
        }
        OmidOptions omidOptions = (OmidOptions) obj;
        return this.isolateVerificationScripts == omidOptions.isolateVerificationScripts && this.impressionOwner == omidOptions.impressionOwner && this.videoEventsOwner == omidOptions.videoEventsOwner && l.a(this.customReferenceData, omidOptions.customReferenceData) && this.impressionType == omidOptions.impressionType && this.creativeType == omidOptions.creativeType && this.mediaEventsOwner == omidOptions.mediaEventsOwner;
    }

    public final f getCreativeType() {
        return this.creativeType;
    }

    public final String getCustomReferenceData() {
        return this.customReferenceData;
    }

    public final i getImpressionOwner() {
        return this.impressionOwner;
    }

    public final g getImpressionType() {
        return this.impressionType;
    }

    public final boolean getIsolateVerificationScripts() {
        return this.isolateVerificationScripts;
    }

    public final i getMediaEventsOwner() {
        return this.mediaEventsOwner;
    }

    public final i getVideoEventsOwner() {
        return this.videoEventsOwner;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    public int hashCode() {
        boolean z10 = this.isolateVerificationScripts;
        ?? r10 = z10;
        if (z10) {
            r10 = 1;
        }
        int i10 = r10 * 31;
        i iVar = this.impressionOwner;
        int iHashCode = (i10 + (iVar == null ? 0 : iVar.hashCode())) * 31;
        i iVar2 = this.videoEventsOwner;
        int iHashCode2 = (iHashCode + (iVar2 == null ? 0 : iVar2.hashCode())) * 31;
        String str = this.customReferenceData;
        int iHashCode3 = (iHashCode2 + (str == null ? 0 : str.hashCode())) * 31;
        g gVar = this.impressionType;
        int iHashCode4 = (iHashCode3 + (gVar == null ? 0 : gVar.hashCode())) * 31;
        f fVar = this.creativeType;
        int iHashCode5 = (iHashCode4 + (fVar == null ? 0 : fVar.hashCode())) * 31;
        i iVar3 = this.mediaEventsOwner;
        return iHashCode5 + (iVar3 != null ? iVar3.hashCode() : 0);
    }

    public String toString() {
        return "OmidOptions(isolateVerificationScripts=" + this.isolateVerificationScripts + ", impressionOwner=" + this.impressionOwner + ", videoEventsOwner=" + this.videoEventsOwner + ", customReferenceData=" + this.customReferenceData + ", impressionType=" + this.impressionType + ", creativeType=" + this.creativeType + ", mediaEventsOwner=" + this.mediaEventsOwner + ')';
    }
}
