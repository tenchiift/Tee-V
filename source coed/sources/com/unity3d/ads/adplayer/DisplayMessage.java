package com.unity3d.ads.adplayer;

import android.content.Intent;
import android.webkit.WebView;
import java.util.Map;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public abstract class DisplayMessage {
    private final String opportunityId;

    public static final class DisplayDestroyed extends DisplayMessage {
        public DisplayDestroyed(String str) {
            super(str, null);
        }
    }

    public static final class DisplayError extends DisplayMessage {
        private final String reason;

        public DisplayError(String str, String str2) {
            super(str, null);
            this.reason = str2;
        }

        public final String getReason() {
            return this.reason;
        }
    }

    public static final class DisplayFinishRequest extends DisplayMessage {
        public DisplayFinishRequest(String str) {
            super(str, null);
        }
    }

    public static final class DisplayReady extends DisplayMessage {
        private final Map<String, Object> showOptions;

        public DisplayReady(String str, Map<String, ? extends Object> map) {
            super(str, null);
            this.showOptions = map;
        }

        public /* synthetic */ DisplayReady(String str, Map map, int i10, g gVar) {
            this(str, (i10 & 2) != 0 ? null : map);
        }

        public final Map<String, Object> getShowOptions() {
            return this.showOptions;
        }
    }

    public static final class FocusChanged extends DisplayMessage {
        private final boolean isFocused;

        public FocusChanged(String str, boolean z10) {
            super(str, null);
            this.isFocused = z10;
        }

        public final boolean isFocused() {
            return this.isFocused;
        }
    }

    public static final class OpenUrl extends DisplayMessage {
        private final Intent intent;
        private final boolean useActivityForResult;

        public OpenUrl(String str, Intent intent, boolean z10) {
            super(str, null);
            this.intent = intent;
            this.useActivityForResult = z10;
        }

        public final Intent getIntent() {
            return this.intent;
        }

        public final boolean getUseActivityForResult() {
            return this.useActivityForResult;
        }
    }

    public static final class OpenUrlResult extends DisplayMessage {
        private final boolean success;

        public OpenUrlResult(String str, boolean z10) {
            super(str, null);
            this.success = z10;
        }

        public final boolean getSuccess() {
            return this.success;
        }
    }

    public static final class SetOrientation extends DisplayMessage {
        private final int orientation;

        public SetOrientation(String str, int i10) {
            super(str, null);
            this.orientation = i10;
        }

        public final int getOrientation() {
            return this.orientation;
        }
    }

    public static final class VisibilityChanged extends DisplayMessage {
        private final boolean isVisible;

        public VisibilityChanged(String str, boolean z10) {
            super(str, null);
            this.isVisible = z10;
        }

        public final boolean isVisible() {
            return this.isVisible;
        }
    }

    public static final class WebViewInstanceRequest extends DisplayMessage {
        public WebViewInstanceRequest(String str) {
            super(str, null);
        }
    }

    public static final class WebViewInstanceResponse extends DisplayMessage {
        private final WebView webView;

        public WebViewInstanceResponse(String str, WebView webView) {
            super(str, null);
            this.webView = webView;
        }

        public final WebView getWebView() {
            return this.webView;
        }
    }

    private DisplayMessage(String str) {
        this.opportunityId = str;
    }

    public /* synthetic */ DisplayMessage(String str, g gVar) {
        this(str);
    }

    public final String getOpportunityId() {
        return this.opportunityId;
    }
}
