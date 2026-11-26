package com.applovin.impl.privacy.cmp;

import android.app.Activity;
import android.os.Bundle;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.y;
import com.applovin.impl.f2;
import com.applovin.impl.m0;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinCmpError;
import com.applovin.sdk.AppLovinSdkConfiguration;
import com.applovin.sdk.AppLovinSdkUtils;
import com.google.android.ump.ConsentDebugSettings;
import com.google.android.ump.ConsentForm;
import com.google.android.ump.ConsentInformation;
import com.google.android.ump.ConsentRequestParameters;
import com.google.android.ump.FormError;
import com.google.android.ump.UserMessagingPlatform;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f7852a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final p f7853b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ConsentForm f7854c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7855d;

    /* JADX INFO: renamed from: com.applovin.impl.privacy.cmp.a$a, reason: collision with other inner class name */
    public interface InterfaceC0074a {
        void onFlowHidden(Bundle bundle);

        void onFlowLoadFailed(CmpErrorImpl cmpErrorImpl);

        void onFlowLoaded(Bundle bundle);

        void onFlowShowFailed(CmpErrorImpl cmpErrorImpl);
    }

    public a(l lVar) {
        this.f7852a = lVar;
        this.f7853b = lVar.Q();
        ConsentInformation consentInformation = UserMessagingPlatform.getConsentInformation(l.p());
        a("Initializing with SDK Version: " + b() + ", consentStatus: " + consentInformation.getConsentStatus() + ", consentFormAvailable: " + consentInformation.isConsentFormAvailable());
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0016  */
    private CmpErrorImpl a(FormError formError, String str) {
        AppLovinCmpError.Code code = AppLovinCmpError.Code.UNSPECIFIED;
        int errorCode = formError.getErrorCode();
        if (errorCode == 1 || errorCode == 2) {
            code = AppLovinCmpError.Code.FORM_UNAVAILABLE;
        } else if (errorCode == 3) {
            code = AppLovinCmpError.Code.INTEGRATION_ERROR;
        } else if (errorCode == 4) {
            code = AppLovinCmpError.Code.FORM_UNAVAILABLE;
        }
        return new CmpErrorImpl(code, str, formError.getErrorCode(), formError.getMessage());
    }

    private /* synthetic */ void a(Activity activity, InterfaceC0074a interfaceC0074a) {
        ConsentInformation consentInformation = UserMessagingPlatform.getConsentInformation(activity);
        boolean zIsConsentFormAvailable = consentInformation.isConsentFormAvailable();
        int consentStatus = consentInformation.getConsentStatus();
        a("Loaded parameters consentStatus: " + consentStatus + ", consentFormAvailable: " + zIsConsentFormAvailable);
        if (!zIsConsentFormAvailable) {
            b("Failed to load form.");
            interfaceC0074a.onFlowLoadFailed(new CmpErrorImpl(AppLovinCmpError.Code.FORM_UNAVAILABLE, "Consent form unavailable"));
        } else if (consentStatus != 2) {
            b(r.f(consentStatus, "Failed to load with consent status: "));
            interfaceC0074a.onFlowLoadFailed(new CmpErrorImpl(AppLovinCmpError.Code.FORM_NOT_REQUIRED, r.f(consentStatus, "Consent form not required for consent status: ")));
        } else {
            a("Successfully requested consent info");
            a("Loading consent form...");
            UserMessagingPlatform.loadConsentForm(activity, new d(interfaceC0074a), new e(interfaceC0074a));
        }
    }

    private /* synthetic */ void a(final m0 m0Var, final InterfaceC0074a interfaceC0074a, final FormError formError) {
        if (formError == null) {
            a("Consent form finished showing");
            interfaceC0074a.onFlowHidden(null);
            return;
        }
        String strValueOf = String.valueOf(formError.getErrorCode());
        String message = formError.getMessage();
        HashMap map = new HashMap(2);
        map.put("error_code", strValueOf);
        map.put("error_message", message);
        this.f7852a.E().a(f2.X0, "googleConsentFormDismissed", map);
        if (c(strValueOf)) {
            a(y.e("Consent form was dismissed due to error: ", message));
            AppLovinSdkUtils.runOnUiThread(new Runnable() { // from class: com.applovin.impl.privacy.cmp.g
                @Override // java.lang.Runnable
                public final void run() {
                    this.f7861a.a(formError, m0Var, interfaceC0074a);
                }
            });
        } else {
            b(y.e("Failed to show with error: ", message));
            interfaceC0074a.onFlowShowFailed(a(formError, "Consent form show failed"));
        }
    }

    private /* synthetic */ void a(InterfaceC0074a interfaceC0074a, ConsentForm consentForm) {
        a("Successfully loaded consent form");
        this.f7854c = consentForm;
    }

    private /* synthetic */ void a(InterfaceC0074a interfaceC0074a, FormError formError) {
        b("Failed to load with error: " + formError.getMessage());
        interfaceC0074a.onFlowLoadFailed(a(formError, "Consent form load failed"));
    }

    private /* synthetic */ void a(InterfaceC0074a interfaceC0074a, FormError formError, m0 m0Var, ConsentForm consentForm) {
        a("Successfully re-loaded consent form");
        this.f7854c = consentForm;
        Activity activityW0 = this.f7852a.w0();
        if (activityW0 == null) {
            interfaceC0074a.onFlowShowFailed(a(formError, "Consent form show failed"));
        } else {
            b(activityW0, m0Var, interfaceC0074a);
        }
    }

    private /* synthetic */ void a(InterfaceC0074a interfaceC0074a, FormError formError, FormError formError2) {
        b("Retry to load failed with error: " + formError2.getMessage());
        interfaceC0074a.onFlowShowFailed(a(formError, "Consent form show failed"));
    }

    private void a(String str) {
        if (p.a()) {
            this.f7853b.a("GoogleCmpAdapter", str);
        }
    }

    private /* synthetic */ void b(InterfaceC0074a interfaceC0074a, FormError formError) {
        b("Failed to request consent info with error: " + formError.getMessage());
        interfaceC0074a.onFlowLoadFailed(a(formError, "Consent info update failed"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void a(FormError formError, m0 m0Var, InterfaceC0074a interfaceC0074a) {
        a("Retrying to load and show consent form...");
        this.f7855d++;
        UserMessagingPlatform.loadConsentForm(l.p(), new d(interfaceC0074a), new e(interfaceC0074a));
    }

    private void b(String str) {
        if (p.a()) {
            this.f7853b.b("GoogleCmpAdapter", str);
        }
    }

    private boolean c(String str) {
        if (!this.f7852a.c(z4.f9108n7).contains(str)) {
            return false;
        }
        Integer num = (Integer) this.f7852a.a(z4.f9099m7);
        return num.intValue() < 0 || this.f7855d < num.intValue();
    }

    public void a() {
        if (this.f7854c != null) {
            this.f7854c = null;
        }
        this.f7855d = 0;
    }

    public void a(Activity activity, m0 m0Var, final InterfaceC0074a interfaceC0074a) {
        ConsentRequestParameters.Builder builder = new ConsentRequestParameters.Builder();
        if (q7.c(this.f7852a) && m0Var.a() == AppLovinSdkConfiguration.ConsentFlowUserGeography.GDPR) {
            builder.setConsentDebugSettings(new ConsentDebugSettings.Builder(activity).setForceTesting(true).setDebugGeography(1).addTestDeviceHashedId(StringUtils.emptyIfNull(this.f7852a.p0().getExtraParameters().get("google_test_device_hashed_id"))).build());
        }
        UserMessagingPlatform.getConsentInformation(activity).requestConsentInfoUpdate(activity, builder.build(), new ConsentInformation.OnConsentInfoUpdateSuccessListener() { // from class: com.applovin.impl.privacy.cmp.b
        }, new ConsentInformation.OnConsentInfoUpdateFailureListener() { // from class: com.applovin.impl.privacy.cmp.c
        });
    }

    public String b() {
        return null;
    }

    public void b(Activity activity, m0 m0Var, final InterfaceC0074a interfaceC0074a) {
        if (this.f7854c == null) {
            b("Failed to show - not ready yet");
            interfaceC0074a.onFlowShowFailed(new CmpErrorImpl(AppLovinCmpError.Code.FORM_UNAVAILABLE, "Consent form not ready"));
        } else {
            a("Showing consent form...");
            this.f7854c.show(activity, new ConsentForm.OnConsentFormDismissedListener() { // from class: com.applovin.impl.privacy.cmp.f
            });
        }
    }

    public void c() {
        a("Resetting consent information");
        UserMessagingPlatform.getConsentInformation(l.p()).reset();
    }

    public boolean d() {
        return true;
    }

    public boolean e() {
        return true;
    }
}
