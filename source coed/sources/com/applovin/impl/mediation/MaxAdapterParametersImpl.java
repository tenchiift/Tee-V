package com.applovin.impl.mediation;

import android.os.Bundle;
import com.applovin.impl.a3;
import com.applovin.impl.f5;
import com.applovin.impl.m3;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.adapter.parameters.MaxAdapterInitializationParameters;
import com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters;
import com.applovin.mediation.adapter.parameters.MaxAdapterSignalCollectionParameters;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdapterParametersImpl implements MaxAdapterResponseParameters, MaxAdapterSignalCollectionParameters, MaxAdapterInitializationParameters {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f7176a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Map f7177b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Bundle f7178c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Bundle f7179d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Boolean f7180e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Boolean f7181f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f7182g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f7183h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f7184i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f7185k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private MaxAdFormat f7186l;

    private MaxAdapterParametersImpl() {
    }

    public static MaxAdapterParametersImpl a(a3 a3Var) {
        MaxAdapterParametersImpl maxAdapterParametersImplA = a((m3) a3Var);
        maxAdapterParametersImplA.f7184i = a3Var.U();
        maxAdapterParametersImplA.j = a3Var.E();
        maxAdapterParametersImplA.f7185k = a3Var.D();
        return maxAdapterParametersImplA;
    }

    public static MaxAdapterParametersImpl a(f5 f5Var, String str, MaxAdFormat maxAdFormat) {
        MaxAdapterParametersImpl maxAdapterParametersImplA = a(f5Var);
        maxAdapterParametersImplA.f7176a = str;
        maxAdapterParametersImplA.f7186l = maxAdFormat;
        return maxAdapterParametersImplA;
    }

    public static MaxAdapterParametersImpl a(m3 m3Var) {
        MaxAdapterParametersImpl maxAdapterParametersImpl = new MaxAdapterParametersImpl();
        maxAdapterParametersImpl.f7176a = m3Var.getAdUnitId();
        maxAdapterParametersImpl.f7180e = m3Var.n();
        maxAdapterParametersImpl.f7181f = m3Var.o();
        maxAdapterParametersImpl.f7182g = m3Var.d();
        maxAdapterParametersImpl.f7177b = m3Var.i();
        maxAdapterParametersImpl.f7178c = m3Var.l();
        maxAdapterParametersImpl.f7179d = m3Var.f();
        maxAdapterParametersImpl.f7183h = m3Var.p();
        return maxAdapterParametersImpl;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterSignalCollectionParameters
    public MaxAdFormat getAdFormat() {
        return this.f7186l;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public String getAdUnitId() {
        return this.f7176a;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters
    public long getBidExpirationMillis() {
        return this.f7185k;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters
    public String getBidResponse() {
        return this.j;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public String getConsentString() {
        return this.f7182g;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Bundle getCustomParameters() {
        return this.f7179d;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Map<String, Object> getLocalExtraParameters() {
        return this.f7177b;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Bundle getServerParameters() {
        return this.f7178c;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters
    public String getThirdPartyAdPlacementId() {
        return this.f7184i;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Boolean hasUserConsent() {
        return this.f7180e;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Boolean isAgeRestrictedUser() {
        return null;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public Boolean isDoNotSell() {
        return this.f7181f;
    }

    @Override // com.applovin.mediation.adapter.parameters.MaxAdapterParameters
    public boolean isTesting() {
        return this.f7183h;
    }
}
