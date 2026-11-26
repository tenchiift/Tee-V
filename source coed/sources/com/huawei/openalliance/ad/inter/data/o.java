package com.huawei.openalliance.ad.inter.data;

import com.huawei.hms.ads.AdvertiserInfo;
import com.huawei.openalliance.ad.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.utils.ad;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class o extends c implements h, Comparable {
    private q B;
    private boolean F;
    private boolean S;
    private boolean Z;

    public o(AdContentData adContentData) {
        super(adContentData);
        this.Z = false;
        this.S = false;
        this.F = false;
    }

    public void B(boolean z10) {
        this.F = z10;
    }

    public boolean B() {
        return this.S;
    }

    public int C() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            return adContentData.J();
        }
        return 0;
    }

    public String Code() {
        MetaData metaDataH_ = h_();
        if (metaDataH_ != null) {
            return metaDataH_.L();
        }
        return null;
    }

    public void Code(boolean z10) {
        this.Z = z10;
    }

    public boolean F() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            return !ad.Code(adContentData.aK());
        }
        return false;
    }

    public boolean I() {
        q qVar = this.B;
        if (qVar != null) {
            return "image/jpeg".equals(qVar.b()) || "image/gif".equals(this.B.b()) || "image/jpg".equals(this.B.b()) || "image/png".equals(this.B.b());
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.inter.data.h
    public q S() {
        MetaData metaDataH_;
        MediaFile mediaFileG;
        if (this.B == null && (metaDataH_ = h_()) != null && (mediaFileG = metaDataH_.g()) != null) {
            this.B = new q(mediaFileG, metaDataH_.j());
        }
        return this.B;
    }

    public boolean V() {
        q qVar = this.B;
        return qVar != null && "video/mp4".equals(qVar.b());
    }

    public boolean Y() {
        return this.F;
    }

    public boolean Z() {
        return this.Z;
    }

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        return ((obj instanceof o) && ((o) obj).C() <= C()) ? 1 : -1;
    }

    public List<AdvertiserInfo> l() {
        if (this.Code == null || !F()) {
            return null;
        }
        return this.Code.aK();
    }
}
