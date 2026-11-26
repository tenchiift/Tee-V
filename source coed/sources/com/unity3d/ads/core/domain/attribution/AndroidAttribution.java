package com.unity3d.ads.core.domain.attribution;

import a0.f;
import a0.g;
import android.adservices.AdServicesState;
import android.adservices.measurement.MeasurementManager;
import android.content.Context;
import android.net.Uri;
import android.os.OutcomeReceiver;
import android.os.ext.SdkExtensions;
import android.view.InputEvent;
import androidx.appcompat.widget.i;
import androidx.lifecycle.s;
import cc.e;
import cc.n;
import cc.r;
import cd.r0;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.adplayer.WebViewContainer;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import com.unity3d.services.core.device.Device;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import gc.h;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidAttribution {
    private final ISDKDispatchers dispatchers;
    private final e measurementManager$delegate;
    private final SessionRepository sessionRepository;

    public AndroidAttribution(Context context, ISDKDispatchers iSDKDispatchers, SessionRepository sessionRepository) {
        this.dispatchers = iSDKDispatchers;
        this.sessionRepository = sessionRepository;
        this.measurementManager$delegate = new n(new AndroidAttribution$measurementManager$2(this, context));
    }

    private final MeasurementManager getMeasurementManager() {
        return f.b(this.measurementManager$delegate.getValue());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MeasurementManager getMeasurementManager(Context context) {
        if (Device.getApiLevel() >= 33 && SdkExtensions.getExtensionVersion(aw.fU) >= 4) {
            return f.b(context.getSystemService(g.b()));
        }
        return null;
    }

    private final Uri getUri(String str, AdObject adObject) {
        return Uri.parse(str).buildUpon().appendQueryParameter("sessionToken", ProtobufExtensionsKt.toBase64$default(this.sessionRepository.getSessionToken(), false, 1, null)).appendQueryParameter(HandleInvocationsFromAdViewer.KEY_TRACKING_TOKEN, ProtobufExtensionsKt.toBase64$default(adObject.getTrackingToken(), false, 1, null)).build();
    }

    public final Object isAvailable(d<? super Boolean> dVar) {
        r rVar;
        if (Device.getApiLevel() >= 33 && SdkExtensions.getExtensionVersion(aw.fU) >= 4 && getMeasurementManager() != null && AdServicesState.isAdServicesStateEnabled()) {
            final h hVar = new h(i.n(dVar));
            MeasurementManager measurementManager = getMeasurementManager();
            if (measurementManager != null) {
                measurementManager.getMeasurementApiStatus(s.e(this.dispatchers.getDefault()), new OutcomeReceiver<Integer, Exception>() { // from class: com.unity3d.ads.core.domain.attribution.AndroidAttribution$isAvailable$2$1
                    @Override // android.os.OutcomeReceiver
                    public void onError(Exception exc) {
                        hVar.resumeWith(Boolean.FALSE);
                    }

                    public void onResult(int i10) {
                        hVar.resumeWith(Boolean.valueOf(i10 == 1));
                    }

                    @Override // android.os.OutcomeReceiver
                    public /* bridge */ /* synthetic */ void onResult(Integer num) {
                        onResult(num.intValue());
                    }
                });
                rVar = r.f5602a;
            } else {
                rVar = null;
            }
            if (rVar == null) {
                hVar.resumeWith(Boolean.FALSE);
            }
            return hVar.a();
        }
        return Boolean.FALSE;
    }

    public final Object registerClick(String str, AdObject adObject, d<? super Boolean> dVar) {
        WebViewContainer webViewContainer;
        r0<InputEvent> lastInputEvent;
        InputEvent inputEvent;
        r rVar;
        if (getMeasurementManager() == null) {
            return Boolean.FALSE;
        }
        AdPlayer adPlayer = adObject.getAdPlayer();
        if (adPlayer == null || (webViewContainer = adPlayer.getWebViewContainer()) == null || (lastInputEvent = webViewContainer.getLastInputEvent()) == null || (inputEvent = (InputEvent) lastInputEvent.getValue()) == null) {
            return Boolean.FALSE;
        }
        final h hVar = new h(i.n(dVar));
        MeasurementManager measurementManager = getMeasurementManager();
        if (measurementManager != null) {
            measurementManager.registerSource(getUri(str, adObject), inputEvent, s.e(this.dispatchers.getDefault()), new OutcomeReceiver<Object, Exception>() { // from class: com.unity3d.ads.core.domain.attribution.AndroidAttribution$registerClick$2$1
                @Override // android.os.OutcomeReceiver
                public void onError(Exception exc) {
                    hVar.resumeWith(Boolean.FALSE);
                }

                @Override // android.os.OutcomeReceiver
                public void onResult(Object obj) {
                    hVar.resumeWith(Boolean.TRUE);
                }
            });
            rVar = r.f5602a;
        } else {
            rVar = null;
        }
        if (rVar == null) {
            hVar.resumeWith(Boolean.FALSE);
        }
        return hVar.a();
    }

    public final Object registerView(String str, AdObject adObject, d<? super Boolean> dVar) {
        if (getMeasurementManager() == null) {
            return Boolean.FALSE;
        }
        final h hVar = new h(i.n(dVar));
        MeasurementManager measurementManager = getMeasurementManager();
        r rVar = null;
        if (measurementManager != null) {
            measurementManager.registerSource(getUri(str, adObject), null, s.e(this.dispatchers.getDefault()), new OutcomeReceiver<Object, Exception>() { // from class: com.unity3d.ads.core.domain.attribution.AndroidAttribution$registerView$2$1
                @Override // android.os.OutcomeReceiver
                public void onError(Exception exc) {
                    hVar.resumeWith(Boolean.FALSE);
                }

                @Override // android.os.OutcomeReceiver
                public void onResult(Object obj) {
                    hVar.resumeWith(Boolean.TRUE);
                }
            });
            rVar = r.f5602a;
        }
        if (rVar == null) {
            hVar.resumeWith(Boolean.FALSE);
        }
        return hVar.a();
    }
}
