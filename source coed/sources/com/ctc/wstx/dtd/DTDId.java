package com.ctc.wstx.dtd;

import java.net.URI;

/* JADX INFO: loaded from: classes.dex */
public final class DTDId {
    protected final int mConfigFlags;
    protected int mHashCode = 0;
    protected final String mPublicId;
    protected final URI mSystemId;
    protected final boolean mXml11;

    private DTDId(String str, URI uri, int i10, boolean z10) {
        this.mPublicId = str;
        this.mSystemId = uri;
        this.mConfigFlags = i10;
        this.mXml11 = z10;
    }

    public static DTDId construct(String str, URI uri, int i10, boolean z10) {
        if (str != null && str.length() > 0) {
            return new DTDId(str, null, i10, z10);
        }
        if (uri != null) {
            return new DTDId(null, uri, i10, z10);
        }
        throw new IllegalArgumentException("Illegal arguments; both public and system id null/empty.");
    }

    public static DTDId constructFromPublicId(String str, int i10, boolean z10) {
        if (str == null || str.length() == 0) {
            throw new IllegalArgumentException("Empty/null public id.");
        }
        return new DTDId(str, null, i10, z10);
    }

    public static DTDId constructFromSystemId(URI uri, int i10, boolean z10) {
        if (uri != null) {
            return new DTDId(null, uri, i10, z10);
        }
        throw new IllegalArgumentException("Null system id.");
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj != null && obj.getClass() == DTDId.class) {
            DTDId dTDId = (DTDId) obj;
            if (dTDId.mConfigFlags == this.mConfigFlags && dTDId.mXml11 == this.mXml11) {
                String str = this.mPublicId;
                if (str == null) {
                    return this.mSystemId.equals(dTDId.mSystemId);
                }
                String str2 = dTDId.mPublicId;
                return str2 != null && str2.equals(str);
            }
        }
        return false;
    }

    public int hashCode() {
        int iHashCode = this.mHashCode;
        if (iHashCode == 0) {
            int i10 = this.mConfigFlags;
            String str = this.mPublicId;
            iHashCode = i10 ^ (str != null ? str.hashCode() : this.mSystemId.hashCode());
            if (this.mXml11) {
                iHashCode ^= 1;
            }
            this.mHashCode = iHashCode;
        }
        return iHashCode;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder(60);
        sb2.append("Public-id: ");
        sb2.append(this.mPublicId);
        sb2.append(", system-id: ");
        sb2.append(this.mSystemId);
        sb2.append(" [config flags: 0x");
        sb2.append(Integer.toHexString(this.mConfigFlags));
        sb2.append("], xml11: ");
        sb2.append(this.mXml11);
        return sb2.toString();
    }
}
