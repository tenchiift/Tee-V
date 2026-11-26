package com.unity3d.ads;

import dc.v;
import java.util.Map;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class ShowConfiguration {
    private final String customRewardString;
    private final Map<String, String> extras;

    public static final class Builder {
        private String customRewardString;
        private Map<String, String> extras = v.f21756a;

        public final ShowConfiguration build() {
            return new ShowConfiguration(this.customRewardString, this.extras, null);
        }

        public final Builder withCustomRewardString(String str) {
            this.customRewardString = str;
            return this;
        }

        public final Builder withExtras(Map<String, String> map) {
            this.extras = map;
            return this;
        }
    }

    private ShowConfiguration(String str, Map<String, String> map) {
        this.customRewardString = str;
        this.extras = map;
    }

    public /* synthetic */ ShowConfiguration(String str, Map map, int i10, g gVar) {
        this((i10 & 1) != 0 ? null : str, (i10 & 2) != 0 ? v.f21756a : map);
    }

    public /* synthetic */ ShowConfiguration(String str, Map map, g gVar) {
        this(str, map);
    }

    public final String getCustomRewardString() {
        return this.customRewardString;
    }

    public final Map<String, String> getExtras() {
        return this.extras;
    }
}
