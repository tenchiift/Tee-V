package com.unity3d.ads.core.configuration;

import cd.g0;
import cd.t0;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.services.core.configuration.ConfigurationReader;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonAlternativeFlowReader implements AlternativeFlowReader {
    private final ConfigurationReader configurationReader;
    private final ForceAlternativeFlow forceAlternativeFlow;
    private final MediationTraitsMetadataReader mediationMetadataReader;
    private final SessionRepository sessionRepository;
    private final g0<Boolean> isAlternativeFlowRead = t0.a(Boolean.FALSE);
    private final g0<Boolean> isAlternativeFlowEnabled = t0.a(Boolean.TRUE);

    public CommonAlternativeFlowReader(ConfigurationReader configurationReader, SessionRepository sessionRepository, MediationTraitsMetadataReader mediationTraitsMetadataReader, ForceAlternativeFlow forceAlternativeFlow) {
        this.configurationReader = configurationReader;
        this.sessionRepository = sessionRepository;
        this.mediationMetadataReader = mediationTraitsMetadataReader;
        this.forceAlternativeFlow = forceAlternativeFlow;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x004a  */
    @Override // com.unity3d.ads.core.configuration.AlternativeFlowReader
    public boolean invoke() {
        if (((Boolean) this.isAlternativeFlowRead.getValue()).booleanValue()) {
            return ((Boolean) this.isAlternativeFlowEnabled.getValue()).booleanValue();
        }
        if (this.forceAlternativeFlow.getForceAlternativeFlow()) {
            g0<Boolean> g0Var = this.isAlternativeFlowEnabled;
            Boolean bool = Boolean.TRUE;
            g0Var.setValue(bool);
            this.isAlternativeFlowRead.setValue(bool);
            return true;
        }
        MediationTraitsMetadataReader mediationTraitsMetadataReader = this.mediationMetadataReader;
        Object obj = mediationTraitsMetadataReader.getJsonStorage().get(mediationTraitsMetadataReader.getKey());
        if (obj == null) {
            obj = null;
        } else {
            if (!(obj instanceof JSONObject)) {
                obj = null;
            }
            if (obj == null) {
                obj = null;
            }
        }
        JSONObject jSONObject = (JSONObject) obj;
        if (jSONObject != null) {
            JSONObject jSONObject2 = jSONObject.has(MediationTraitsMetadataReader.BOLD_SDK_ENABLED) ? jSONObject : null;
            if (jSONObject2 != null) {
                this.isAlternativeFlowEnabled.setValue(Boolean.valueOf(jSONObject2.optBoolean(MediationTraitsMetadataReader.BOLD_SDK_ENABLED)));
                this.isAlternativeFlowRead.setValue(Boolean.TRUE);
            }
        }
        if (!((Boolean) this.isAlternativeFlowRead.getValue()).booleanValue()) {
            if (this.configurationReader.getCurrentConfiguration().getExperiments().isBoldSdkNextSessionEnabled()) {
                this.isAlternativeFlowEnabled.setValue(Boolean.valueOf(this.sessionRepository.getNativeConfiguration().getFeatureFlags().getBoldSdkNextSessionEnabled()));
            } else {
                this.isAlternativeFlowEnabled.setValue(Boolean.FALSE);
            }
            this.isAlternativeFlowRead.setValue(Boolean.TRUE);
        }
        return ((Boolean) this.isAlternativeFlowEnabled.getValue()).booleanValue();
    }
}
