package com.huawei.openalliance.ad.ppskit.beans.inner;

import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
@OuterVisible
public class AdvertiserInfo implements Serializable, Comparable {
    private static final long serialVersionUID = 30460300;
    private String key;
    private Integer seq;
    private String value;

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        return ((obj instanceof AdvertiserInfo) && ((AdvertiserInfo) obj).getSeq().intValue() <= getSeq().intValue()) ? 1 : -1;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !(obj instanceof AdvertiserInfo)) {
            return false;
        }
        Integer num = this.seq;
        Integer num2 = ((AdvertiserInfo) obj).seq;
        if (num == null) {
            if (num2 != null) {
                return false;
            }
        } else if (!num.equals(num2)) {
            return false;
        }
        return true;
    }

    @OuterVisible
    public String getKey() {
        return this.key;
    }

    @OuterVisible
    public Integer getSeq() {
        return this.seq;
    }

    @OuterVisible
    public String getValue() {
        return this.value;
    }

    public int hashCode() {
        Integer num = this.seq;
        return (num != null ? num.hashCode() : -1) & super.hashCode();
    }
}
