package com.unity3d.ads.core.domain.om;

import android.webkit.WebView;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.adplayer.AndroidEmbeddableWebViewAdPlayer;
import com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.OmidOptions;
import oa.f;
import oa.g;
import oa.i;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AndroidOmInteraction implements OmInteraction {
    private final f getCreativeType(JSONObject jSONObject) {
        int iOptInt = jSONObject.optInt("creativeType");
        if (iOptInt == 1) {
            return f.DEFINED_BY_JAVASCRIPT;
        }
        if (iOptInt == 2) {
            return f.HTML_DISPLAY;
        }
        if (iOptInt == 3) {
            return f.NATIVE_DISPLAY;
        }
        if (iOptInt == 4) {
            return f.VIDEO;
        }
        if (iOptInt == 5) {
            return f.AUDIO;
        }
        throw new IllegalArgumentException("Invalid creativeType");
    }

    private final g getImpressionType(JSONObject jSONObject) {
        switch (jSONObject.optInt("impressionType")) {
            case 1:
                return g.DEFINED_BY_JAVASCRIPT;
            case 2:
                return g.UNSPECIFIED;
            case 3:
                return g.LOADED;
            case 4:
                return g.BEGIN_TO_RENDER;
            case 5:
                return g.ONE_PIXEL;
            case 6:
                return g.VIEWABLE;
            case 7:
                return g.AUDIBLE;
            case 8:
                return g.OTHER;
            default:
                throw new IllegalArgumentException("Invalid impressionType");
        }
    }

    private final i getImpressionsOwner(JSONObject jSONObject) {
        i iVar = i.NONE;
        try {
            int iOptInt = jSONObject.optInt("impressionOwner");
            if (iOptInt == 1) {
                return i.JAVASCRIPT;
            }
            if (iOptInt == 2) {
                return i.NATIVE;
            }
            if (iOptInt == 3) {
                return iVar;
            }
            throw new IllegalArgumentException("Invalid impressionOwner");
        } catch (IllegalArgumentException unused) {
            return iVar;
        }
    }

    private final i getMediaEventsOwner(JSONObject jSONObject) {
        i iVar = i.NONE;
        try {
            int iOptInt = jSONObject.optInt("mediaEventsOwner");
            if (iOptInt == 1) {
                return i.JAVASCRIPT;
            }
            if (iOptInt == 2) {
                return i.NATIVE;
            }
            if (iOptInt == 3) {
                return iVar;
            }
            throw new IllegalArgumentException("Invalid mediaEventsOwner");
        } catch (IllegalArgumentException unused) {
            return iVar;
        }
    }

    private final i getVideoEventsOwner(JSONObject jSONObject) {
        i iVar = i.NONE;
        try {
            int iOptInt = jSONObject.optInt("videoEventsOwner");
            if (iOptInt == 1) {
                return i.JAVASCRIPT;
            }
            if (iOptInt == 2) {
                return i.NATIVE;
            }
            if (iOptInt == 3) {
                return iVar;
            }
            throw new IllegalArgumentException("Invalid videoEventsOwner");
        } catch (IllegalArgumentException unused) {
            return iVar;
        }
    }

    @Override // com.unity3d.ads.core.domain.om.OmInteraction
    public OmidOptions getOMidOptions(JSONObject jSONObject) {
        return new OmidOptions(jSONObject.optBoolean("isolateVerificationScripts"), getImpressionsOwner(jSONObject), getVideoEventsOwner(jSONObject), jSONObject.optString("customReferenceData"), getImpressionType(jSONObject), getCreativeType(jSONObject), getMediaEventsOwner(jSONObject));
    }

    @Override // com.unity3d.ads.core.domain.om.OmInteraction
    public WebView getWebview(AdObject adObject) {
        AdPlayer adPlayer = adObject.getAdPlayer();
        if (adPlayer instanceof AndroidFullscreenWebViewAdPlayer) {
            return ((AndroidFullscreenWebViewAdPlayer) adPlayer).getWebViewContainer().getWebView();
        }
        if (adPlayer instanceof AndroidEmbeddableWebViewAdPlayer) {
            return ((AndroidEmbeddableWebViewAdPlayer) adPlayer).getWebViewContainer().getWebView();
        }
        return null;
    }
}
