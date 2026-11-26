package com.applovin.impl.sdk.network;

import com.applovin.impl.sdk.l;
import com.applovin.impl.w4;
import com.applovin.impl.z4;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class e extends com.applovin.impl.sdk.network.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f8523s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f8524t;

    public static class a extends com.applovin.impl.sdk.network.a.C0078a {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        private String f8525r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        private boolean f8526s;

        public a(l lVar) {
            super(lVar);
            this.f8476h = ((Integer) lVar.a(z4.L2)).intValue();
            this.f8477i = ((Integer) lVar.a(z4.K2)).intValue();
            this.j = ((Integer) lVar.a(z4.X2)).intValue();
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public a a(w4.a aVar) {
            this.f8484q = aVar;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public a a(Object obj) {
            this.f8475g = obj;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public a a(JSONObject jSONObject) {
            this.f8474f = jSONObject;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public e a() {
            return new e(this);
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public a a(Map map) {
            this.f8473e = map;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public a a(int i10) {
            this.f8476h = i10;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public a a(String str) {
            this.f8471c = str;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public a b(Map map) {
            this.f8472d = map;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public a b(int i10) {
            this.j = i10;
            return this;
        }

        public a e(String str) {
            this.f8525r = str;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
        public a c(int i10) {
            this.f8477i = i10;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
        public a b(String str) {
            this.f8470b = str;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public a c(String str) {
            this.f8469a = str;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public a a(boolean z10) {
            this.f8481n = z10;
            return this;
        }

        public a h(boolean z10) {
            this.f8526s = z10;
            return this;
        }

        @Override // com.applovin.impl.sdk.network.a.C0078a
        /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
        public a b(boolean z10) {
            this.f8483p = z10;
            return this;
        }
    }

    public e(a aVar) {
        super(aVar);
        this.f8523s = aVar.f8525r;
        this.f8524t = aVar.f8526s;
    }

    public static a b(l lVar) {
        return new a(lVar);
    }

    public String s() {
        return this.f8523s;
    }

    public boolean t() {
        return this.f8523s != null;
    }

    public boolean u() {
        return this.f8524t;
    }
}
