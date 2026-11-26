package com.huawei.hms.ads;

import android.content.Context;
import android.util.AttributeSet;
import com.huawei.hms.ads.annotation.GlobalApi;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadButton extends com.huawei.openalliance.ad.views.AppDownloadButton implements IAppDownloadButton, com.huawei.openalliance.ad.views.AppDownloadButton.e, com.huawei.openalliance.ad.views.AppDownloadButton.f {
    private OnNonWifiDownloadListener B;
    private OnDownloadStatusChangedListener I;

    /* JADX INFO: renamed from: com.huawei.hms.ads.AppDownloadButton$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] Code;

        static {
            int[] iArr = new int[com.huawei.openalliance.ad.download.app.k.values().length];
            Code = iArr;
            try {
                iArr[com.huawei.openalliance.ad.download.app.k.WAITING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.DOWNLOADING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.PAUSE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.RESUME.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.DOWNLOADED.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.DOWNLOADFAILED.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.INSTALLING.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.INSTALL.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.INSTALLED.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                Code[com.huawei.openalliance.ad.download.app.k.DOWNLOAD.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
        }
    }

    public interface OnDownloadStatusChangedListener {
        void onStatusChanged(AppDownloadStatus appDownloadStatus);

        void onUserCancel(String str, String str2);
    }

    public interface OnNonWifiDownloadListener {
        boolean onNonWifiDownload(long j);
    }

    public class a extends com.huawei.openalliance.ad.views.a {
        private AppDownloadButtonStyle C;
        private com.huawei.openalliance.ad.views.a.C0185a S;

        public a(Context context, AppDownloadButtonStyle appDownloadButtonStyle) {
            super(context);
            this.S = new com.huawei.openalliance.ad.views.a.C0185a();
            this.C = appDownloadButtonStyle;
            Code(this.V, appDownloadButtonStyle.normalStyle);
            Code(this.I, this.C.processingStyle);
            Code(this.Z, this.C.installingStyle);
        }

        private void Code(com.huawei.openalliance.ad.views.a.C0185a c0185a, AppDownloadButtonStyle.Style style) {
            c0185a.Code(style.getBackground());
            c0185a.Code(style.getTextColor());
            c0185a.V(style.getTextSize());
            c0185a.Code(style.getTypeface());
        }

        @Override // com.huawei.openalliance.ad.views.a
        public com.huawei.openalliance.ad.views.a.C0185a Code(Context context, com.huawei.openalliance.ad.download.app.k kVar) {
            AppDownloadButtonStyle.Style style = this.C.getStyle(context, AppDownloadButton.this.I(kVar));
            AppDownloadButtonStyle appDownloadButtonStyle = this.C;
            if (style == appDownloadButtonStyle.processingStyle) {
                return this.I;
            }
            if (style == appDownloadButtonStyle.installingStyle) {
                return this.Z;
            }
            if (style == appDownloadButtonStyle.normalStyle) {
                return this.V;
            }
            Code(this.S, style);
            return this.S;
        }
    }

    @GlobalApi
    public AppDownloadButton(Context context) {
        super(context);
    }

    @GlobalApi
    public AppDownloadButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @GlobalApi
    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    @GlobalApi
    public AppDownloadButton(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AppDownloadStatus I(com.huawei.openalliance.ad.download.app.k kVar) {
        if (kVar == null) {
            return AppDownloadStatus.DOWNLOAD;
        }
        switch (AnonymousClass1.Code[kVar.ordinal()]) {
            case 1:
                return AppDownloadStatus.WAITING;
            case 2:
                return AppDownloadStatus.DOWNLOADING;
            case 3:
                return AppDownloadStatus.PAUSE;
            case 4:
                return AppDownloadStatus.RESUME;
            case 5:
                return AppDownloadStatus.DOWNLOADED;
            case 6:
                return AppDownloadStatus.DOWNLOADFAILED;
            case 7:
                return AppDownloadStatus.INSTALLING;
            case 8:
                return AppDownloadStatus.INSTALL;
            case 9:
                return AppDownloadStatus.INSTALLED;
            default:
                return AppDownloadStatus.DOWNLOAD;
        }
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton.e
    public void Code(com.huawei.openalliance.ad.download.app.k kVar) {
        OnDownloadStatusChangedListener onDownloadStatusChangedListener = this.I;
        if (onDownloadStatusChangedListener != null) {
            onDownloadStatusChangedListener.onStatusChanged(I(kVar));
        }
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton.e
    public void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo) {
        OnDownloadStatusChangedListener onDownloadStatusChangedListener = this.I;
        if (onDownloadStatusChangedListener == null || appInfo == null) {
            return;
        }
        onDownloadStatusChangedListener.onUserCancel(appInfo.Code(), appInfo.e());
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton.f
    public boolean Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, long j) {
        return this.B != null ? false : false;
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton, com.huawei.hms.ads.js, com.huawei.hms.ads.IAppDownloadButton
    public void cancel() {
        super.cancel();
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton, com.huawei.hms.ads.IAppDownloadButton
    public void continueDownload() {
        super.continueDownload();
    }

    @Override // com.huawei.hms.ads.IAppDownloadButton
    public AppDownloadStatus refreshAppStatus() {
        return I(super.I());
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton, com.huawei.hms.ads.IAppDownloadButton
    public void setAllowedNonWifiNetwork(boolean z10) {
        super.setAllowedNonWifiNetwork(z10);
    }

    @Override // com.huawei.hms.ads.IAppDownloadButton
    public void setAppDownloadButtonStyle(AppDownloadButtonStyle appDownloadButtonStyle) {
        if (appDownloadButtonStyle != null) {
            super.setAppDownloadButtonStyle(new a(getContext(), appDownloadButtonStyle));
        }
    }

    @Override // com.huawei.hms.ads.IAppDownloadButton
    public void setOnDownloadStatusChangedListener(OnDownloadStatusChangedListener onDownloadStatusChangedListener) {
        if (onDownloadStatusChangedListener != null) {
            this.I = onDownloadStatusChangedListener;
            super.setOnDownloadStatusChangedListener(this);
        }
    }

    @Override // com.huawei.hms.ads.IAppDownloadButton
    public void setOnNonWifiDownloadListener(OnNonWifiDownloadListener onNonWifiDownloadListener) {
        if (onNonWifiDownloadListener != null) {
            this.B = onNonWifiDownloadListener;
            super.setOnNonWifiDownloadListener(this);
        }
    }

    @Override // com.huawei.openalliance.ad.views.AppDownloadButton, com.huawei.hms.ads.IAppDownloadButton
    public void setShowPermissionDialog(boolean z10) {
        super.setShowPermissionDialog(z10);
    }
}
