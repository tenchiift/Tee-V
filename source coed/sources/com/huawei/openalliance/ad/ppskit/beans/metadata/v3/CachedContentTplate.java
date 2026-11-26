package com.huawei.openalliance.ad.ppskit.beans.metadata.v3;

import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class CachedContentTplate implements Serializable {
    private static final long serialVersionUID = 3809421214062903233L;
    private String contentId;
    private List<String> templateIds;

    public CachedContentTplate() {
    }

    public CachedContentTplate(String str, List<String> list) {
        this.contentId = str;
        this.templateIds = list;
    }

    public String a() {
        return this.contentId;
    }

    public void a(String str) {
        this.contentId = str;
    }

    public void a(List<String> list) {
        this.templateIds = list;
    }

    public List<String> b() {
        return this.templateIds;
    }
}
