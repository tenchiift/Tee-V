package com.unity3d.ads.core.data.model;

import com.unity3d.ads.LogLevel;
import com.unity3d.ads.MediationInfo;
import dc.v;
import java.util.Map;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializationConfigurationInternal {
    private final Map<String, String> extras;
    private final String gameId;
    private final boolean isTestModeEnabled;
    private final LogLevel logLevel;
    private final MediationInfo mediationInfo;

    public InitializationConfigurationInternal(String str, boolean z10, LogLevel logLevel, Map<String, String> map, MediationInfo mediationInfo) {
        this.gameId = str;
        this.isTestModeEnabled = z10;
        this.logLevel = logLevel;
        this.extras = map;
        this.mediationInfo = mediationInfo;
    }

    public /* synthetic */ InitializationConfigurationInternal(String str, boolean z10, LogLevel logLevel, Map map, MediationInfo mediationInfo, int i10, g gVar) {
        this(str, z10, (i10 & 4) != 0 ? LogLevel.INFO : logLevel, (i10 & 8) != 0 ? v.f21756a : map, (i10 & 16) != 0 ? null : mediationInfo);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ InitializationConfigurationInternal copy$default(InitializationConfigurationInternal initializationConfigurationInternal, String str, boolean z10, LogLevel logLevel, Map map, MediationInfo mediationInfo, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = initializationConfigurationInternal.gameId;
        }
        if ((i10 & 2) != 0) {
            z10 = initializationConfigurationInternal.isTestModeEnabled;
        }
        if ((i10 & 4) != 0) {
            logLevel = initializationConfigurationInternal.logLevel;
        }
        if ((i10 & 8) != 0) {
            map = initializationConfigurationInternal.extras;
        }
        if ((i10 & 16) != 0) {
            mediationInfo = initializationConfigurationInternal.mediationInfo;
        }
        MediationInfo mediationInfo2 = mediationInfo;
        LogLevel logLevel2 = logLevel;
        return initializationConfigurationInternal.copy(str, z10, logLevel2, map, mediationInfo2);
    }

    public final String component1() {
        return this.gameId;
    }

    public final boolean component2() {
        return this.isTestModeEnabled;
    }

    public final LogLevel component3() {
        return this.logLevel;
    }

    public final Map<String, String> component4() {
        return this.extras;
    }

    public final MediationInfo component5() {
        return this.mediationInfo;
    }

    public final InitializationConfigurationInternal copy(String str, boolean z10, LogLevel logLevel, Map<String, String> map, MediationInfo mediationInfo) {
        return new InitializationConfigurationInternal(str, z10, logLevel, map, mediationInfo);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof InitializationConfigurationInternal)) {
            return false;
        }
        InitializationConfigurationInternal initializationConfigurationInternal = (InitializationConfigurationInternal) obj;
        return l.a(this.gameId, initializationConfigurationInternal.gameId) && this.isTestModeEnabled == initializationConfigurationInternal.isTestModeEnabled && this.logLevel == initializationConfigurationInternal.logLevel && l.a(this.extras, initializationConfigurationInternal.extras) && l.a(this.mediationInfo, initializationConfigurationInternal.mediationInfo);
    }

    public final Map<String, String> getExtras() {
        return this.extras;
    }

    public final String getGameId() {
        return this.gameId;
    }

    public final LogLevel getLogLevel() {
        return this.logLevel;
    }

    public final MediationInfo getMediationInfo() {
        return this.mediationInfo;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11 */
    public int hashCode() {
        int iHashCode = this.gameId.hashCode() * 31;
        boolean z10 = this.isTestModeEnabled;
        ?? r10 = z10;
        if (z10) {
            r10 = 1;
        }
        int iHashCode2 = (this.extras.hashCode() + ((this.logLevel.hashCode() + ((iHashCode + r10) * 31)) * 31)) * 31;
        MediationInfo mediationInfo = this.mediationInfo;
        return iHashCode2 + (mediationInfo == null ? 0 : mediationInfo.hashCode());
    }

    public final boolean isTestModeEnabled() {
        return this.isTestModeEnabled;
    }

    public String toString() {
        return "InitializationConfigurationInternal(gameId=" + this.gameId + ", isTestModeEnabled=" + this.isTestModeEnabled + ", logLevel=" + this.logLevel + ", extras=" + this.extras + ", mediationInfo=" + this.mediationInfo + ')';
    }
}
