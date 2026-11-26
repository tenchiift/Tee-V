package com.huawei.openalliance.ad.activity;

import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;
import android.view.animation.AnimationUtils;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.dynamic.ObjectWrapper;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.g;
import com.huawei.hms.ads.jk;
import com.huawei.hms.ads.uiengine.IPPSUiEngineCallback;
import com.huawei.hms.ads.uiengine.IRemoteCreator;
import com.huawei.hms.ads.uiengine.IRemoteViewDelegate;
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class TemplateStubActivity extends c {
    private static final String Code = "TemplateStubActivity";
    private static AdContentData I;
    private boolean B = false;
    private IRemoteViewDelegate V;
    private View Z;

    public static class a extends IPPSUiEngineCallback.b {
        private WeakReference<TemplateStubActivity> V;

        public a(TemplateStubActivity templateStubActivity) {
            this.V = new WeakReference<>(templateStubActivity);
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:4:0x0020  */
        @Override // com.huawei.hms.ads.uiengine.IPPSUiEngineCallback
        public void onCallResult(String str, Bundle bundle) {
            byte b10 = 1;
            ex.V(TemplateStubActivity.Code, "onCallResult method: %s", str);
            TemplateStubActivity templateStubActivity = this.V.get();
            str.getClass();
            switch (str.hashCode()) {
                case -599445191:
                    if (!str.equals("complete")) {
                        b10 = -1;
                    } else {
                        b10 = 0;
                    }
                    break;
                case 3135262:
                    if (!str.equals(bk.b.S)) {
                        b10 = -1;
                    }
                    break;
                case 3529469:
                    if (!str.equals("show")) {
                        b10 = -1;
                    } else {
                        b10 = 2;
                    }
                    break;
                case 94750088:
                    if (!str.equals("click")) {
                        b10 = -1;
                    } else {
                        b10 = 3;
                    }
                    break;
                case 94756344:
                    if (!str.equals("close")) {
                        b10 = -1;
                    } else {
                        b10 = 4;
                    }
                    break;
                case 1671672458:
                    if (!str.equals(bk.b.C)) {
                        b10 = -1;
                    } else {
                        b10 = 5;
                    }
                    break;
                default:
                    b10 = -1;
                    break;
            }
            switch (b10) {
                case 0:
                    if (templateStubActivity != null) {
                        templateStubActivity.V();
                        jk.Code(templateStubActivity.getApplicationContext()).Code(TemplateStubActivity.I, bundle);
                    }
                    break;
                case 1:
                    if (templateStubActivity != null) {
                        templateStubActivity.V();
                        jk.Code(templateStubActivity.getApplicationContext()).I(TemplateStubActivity.I, bundle);
                    }
                    break;
                case 2:
                    if (templateStubActivity != null) {
                        jk.Code(templateStubActivity.getApplicationContext()).Code(TemplateStubActivity.I, templateStubActivity.getClass().getSimpleName());
                    }
                    break;
                case 3:
                    if (templateStubActivity != null && jk.Code(templateStubActivity.getApplicationContext()).Code(templateStubActivity, TemplateStubActivity.I, bundle, templateStubActivity.getClass().getSimpleName())) {
                        templateStubActivity.V();
                        break;
                    }
                    break;
                case 4:
                    if (templateStubActivity != null) {
                        templateStubActivity.V();
                        jk.Code(templateStubActivity.getApplicationContext()).V(TemplateStubActivity.I, bundle);
                    }
                    break;
                case 5:
                    if (templateStubActivity != null) {
                        templateStubActivity.V();
                        jk.Code(templateStubActivity.getApplicationContext()).V(TemplateStubActivity.I);
                    }
                    break;
            }
        }
    }

    private void B() {
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onDestroy();
            }
        } catch (Throwable th2) {
            x.g("onDestroy failed: ", Code, th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bundle Code(String str, Bundle bundle) {
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                return iRemoteViewDelegate.sendCommand(str, bundle);
            }
            return null;
        } catch (Throwable th2) {
            ex.I(Code, "%s failed: %s ", str, th2.getClass().getSimpleName());
            return null;
        }
    }

    private static void Code(AdContentData adContentData) {
        I = adContentData;
    }

    private void I() {
        getWindow().setFlags(1024, 1024);
        int i10 = Build.VERSION.SDK_INT;
        getWindow().addFlags(134217728);
        if (i10 >= 28) {
            try {
                if (1 == getResources().getConfiguration().orientation) {
                    WindowManager.LayoutParams attributes = getWindow().getAttributes();
                    attributes.layoutInDisplayCutoutMode = 1;
                    getWindow().setAttributes(attributes);
                }
            } catch (Throwable th2) {
                Log.w(Code, "set CutoutMode error:".concat(th2.getClass().getSimpleName()));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        finish();
        overridePendingTransition(0, R.anim.hiad_anim_fade_out);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z() {
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                View view = (View) ObjectWrapper.unwrap(iRemoteViewDelegate.getView());
                this.Z = view;
                setContentView(view);
            }
        } catch (Throwable th2) {
            x.g("plugRemoteView ", Code, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        overridePendingTransition(0, R.anim.hiad_anim_fade_out);
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        SafeIntent safeIntent = new SafeIntent(getIntent());
        String stringExtra = safeIntent.getStringExtra("content");
        Code((AdContentData) aa.V(stringExtra, AdContentData.class, new Class[0]));
        if (bb.V(getApplicationContext())) {
            ex.V(Code, "screen locked");
            jk.Code(getApplicationContext()).Code(I, 1);
            finish();
        }
        IRemoteCreator iRemoteCreatorCode = g.Code(getApplicationContext());
        if (iRemoteCreatorCode == null) {
            jk.Code(getApplicationContext()).Code(I, 2);
            finish();
            return;
        }
        I();
        Bundle bundle2 = new Bundle();
        bundle2.putString("filePath", safeIntent.getStringExtra("filePath"));
        bundle2.putString("content", stringExtra);
        try {
            IRemoteViewDelegate iRemoteViewDelegateNewRemoteViewDelegate = iRemoteCreatorCode.newRemoteViewDelegate(ObjectWrapper.wrap(this), safeIntent.getStringExtra(bk.f.F), null);
            this.V = iRemoteViewDelegateNewRemoteViewDelegate;
            iRemoteViewDelegateNewRemoteViewDelegate.onCreate(bundle2);
            this.V.setCallback(new a(this));
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.activity.TemplateStubActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    TemplateStubActivity.this.Z();
                    TemplateStubActivity.this.Code("start", null);
                    bb.Code(TemplateStubActivity.this.Z, TemplateStubActivity.this);
                    TemplateStubActivity.this.Z.startAnimation(AnimationUtils.loadAnimation(TemplateStubActivity.this.getApplicationContext(), R.anim.hiad_anim_fade_in));
                }
            });
        } catch (Throwable th2) {
            ex.I(Code, "create remoteViewDelegate err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        ex.V(Code, "onDestroy");
        B();
        jk.Code(getApplicationContext()).V(I);
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onPause() {
        super.onPause();
        ex.V(Code, "onPause");
        this.B = true;
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onPause();
            }
        } catch (Throwable th2) {
            x.g("onPause ", Code, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onRestart() {
        super.onRestart();
        ex.V(Code, "onRestart, hasPause= %s", Boolean.valueOf(this.B));
        if (this.B) {
            finish();
        }
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onRestart();
            }
        } catch (Throwable th2) {
            x.g("onRestart ", Code, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onResume() {
        super.onResume();
        ex.V(Code, "onResume, hasPause= %s", Boolean.valueOf(this.B));
        if (this.B) {
            finish();
        }
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onResume();
            }
        } catch (Throwable th2) {
            x.g("onResume ", Code, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onStart() {
        super.onStart();
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onStart();
            }
        } catch (Throwable th2) {
            x.g("onStart ", Code, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onStop() {
        super.onStop();
        ex.V(Code, "onStop");
        try {
            IRemoteViewDelegate iRemoteViewDelegate = this.V;
            if (iRemoteViewDelegate != null) {
                iRemoteViewDelegate.onStop();
            }
        } catch (Throwable th2) {
            x.g("onStop ", Code, th2);
        }
        finish();
    }
}
