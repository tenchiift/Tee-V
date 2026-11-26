package com.huawei.openalliance.ad.ppskit.beans.metadata.v3;

import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class TemplateData implements Serializable {
    private static final long serialVersionUID = 881899438177174869L;
    private List<MotionData> motionData;
    private String motions;
    private String templateContext;

    public TemplateData() {
    }

    public TemplateData(String str, String str2, List<MotionData> list) {
        this.templateContext = str;
        this.motions = str2;
        this.motionData = list;
    }

    public String a() {
        return this.templateContext;
    }

    public void a(String str) {
        this.templateContext = str;
    }

    public void a(List<MotionData> list) {
        this.motionData = list;
    }

    public String b() {
        return this.motions;
    }

    public void b(String str) {
        this.motions = str;
    }

    public List<MotionData> c() {
        return this.motionData;
    }
}
