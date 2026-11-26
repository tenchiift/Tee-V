package com.unity3d.ads;

import dc.v;
import java.util.Map;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class TokenConfiguration {
    private BannerSize _bannerSize;
    private boolean _isNewApi;
    private String _mediationAdUnitId;
    private MediationInfo _mediationInfo;
    private String _placementId;
    private final AdFormat adFormat;
    private final Map<String, String> extras;

    public static final class Builder {
        private final AdFormat adFormat;
        private BannerSize bannerSize;
        private Map<String, String> extras = v.f21756a;
        private String mediationAdUnitId;
        private MediationInfo mediationInfo;
        private String placementId;

        public Builder(AdFormat adFormat) {
            this.adFormat = adFormat;
        }

        public final TokenConfiguration build() {
            return new TokenConfiguration(this.adFormat, this.mediationInfo, this.placementId, this.bannerSize, this.mediationAdUnitId, this.extras, true, null);
        }

        public final Builder withBannerSize(BannerSize bannerSize) {
            this.bannerSize = bannerSize;
            return this;
        }

        public final Builder withExtras(Map<String, String> map) {
            this.extras = map;
            return this;
        }

        public final Builder withMediationAdUnitId(String str) {
            this.mediationAdUnitId = str;
            return this;
        }

        public final Builder withMediationInfo(MediationInfo mediationInfo) {
            this.mediationInfo = mediationInfo;
            return this;
        }

        public final Builder withPlacementId(String str) {
            this.placementId = str;
            return this;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TokenConfiguration(AdFormat adFormat) {
        this(adFormat, null, 2, 0 == true ? 1 : 0);
    }

    @UnityAdsExperimental
    private TokenConfiguration(AdFormat adFormat, MediationInfo mediationInfo, String str, BannerSize bannerSize, String str2, Map<String, String> map, boolean z10) {
        this(adFormat, map);
        this._mediationInfo = mediationInfo;
        this._placementId = str;
        this._bannerSize = bannerSize;
        this._mediationAdUnitId = str2;
        this._isNewApi = z10;
    }

    public /* synthetic */ TokenConfiguration(AdFormat adFormat, MediationInfo mediationInfo, String str, BannerSize bannerSize, String str2, Map map, boolean z10, int i10, g gVar) {
        this(adFormat, (i10 & 2) != 0 ? null : mediationInfo, (i10 & 4) != 0 ? null : str, (i10 & 8) != 0 ? null : bannerSize, (i10 & 16) != 0 ? null : str2, (i10 & 32) != 0 ? v.f21756a : map, (i10 & 64) != 0 ? false : z10);
    }

    public /* synthetic */ TokenConfiguration(AdFormat adFormat, MediationInfo mediationInfo, String str, BannerSize bannerSize, String str2, Map map, boolean z10, g gVar) {
        this(adFormat, mediationInfo, str, bannerSize, str2, map, z10);
    }

    public TokenConfiguration(AdFormat adFormat, Map<String, String> map) {
        this.adFormat = adFormat;
        this.extras = map;
    }

    public /* synthetic */ TokenConfiguration(AdFormat adFormat, Map map, int i10, g gVar) {
        this(adFormat, (i10 & 2) != 0 ? v.f21756a : map);
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getBannerSize$annotations() {
    }

    @UnityAdsExperimental
    public static /* synthetic */ void getMediationInfo$annotations() {
    }

    @UnityAdsExperimental
    private static /* synthetic */ void get_bannerSize$annotations() {
    }

    @UnityAdsExperimental
    private static /* synthetic */ void get_mediationInfo$annotations() {
    }

    public final AdFormat getAdFormat() {
        return this.adFormat;
    }

    public final BannerSize getBannerSize() {
        return this._bannerSize;
    }

    public final Map<String, String> getExtras() {
        return this.extras;
    }

    public final String getMediationAdUnitId() {
        return this._mediationAdUnitId;
    }

    public final MediationInfo getMediationInfo() {
        return this._mediationInfo;
    }

    public final String getPlacementId() {
        return this._placementId;
    }

    public final boolean isNewApi() {
        return this._isNewApi;
    }
}
