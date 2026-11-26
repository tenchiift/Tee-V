package com.unity3d.ads.adplayer;

import cc.i;
import cc.r;
import cd.f0;
import cd.m0;
import com.unity3d.ads.adplayer.model.LoadEvent;
import com.unity3d.ads.core.data.model.OfferwallShowEvent;
import com.unity3d.ads.core.data.model.ScarEvent;
import com.unity3d.ads.core.data.model.ShowEvent;
import com.unity3d.scar.adapter.common.c;
import com.unity3d.services.ads.offerwall.OfferwallEvent;
import com.unity3d.services.banners.bridge.BannerBridge;
import gc.d;
import java.util.Map;
import zc.c0;
import zc.d0;

/* JADX INFO: loaded from: classes3.dex */
public interface AdPlayer {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int OFFERWALL_EVENT_QUEUE_SIZE = 5;
    public static final int SCAR_EVENT_QUEUE_SIZE = 10;

    public static final class Companion {
        public static final int OFFERWALL_EVENT_QUEUE_SIZE = 5;
        public static final int SCAR_EVENT_QUEUE_SIZE = 10;
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        private static final f0<String> broadcastEventChannel = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);

        private Companion() {
        }

        public final f0<String> getBroadcastEventChannel() {
            return broadcastEventChannel;
        }
    }

    public static final class DefaultImpls {
        public static Object destroy(AdPlayer adPlayer, d<? super r> dVar) {
            d0.c(adPlayer.getScope());
            return r.f5602a;
        }

        public static void show(AdPlayer adPlayer, ShowOptions showOptions) {
            throw new i("An operation is not implemented.");
        }
    }

    Object destroy(d<? super r> dVar);

    void dispatchShowCompleted();

    cd.d<LoadEvent> getOnLoadEvent();

    cd.d<OfferwallShowEvent> getOnOfferwallEvent();

    cd.d<ScarEvent> getOnScarEvent();

    cd.d<ShowEvent> getOnShowEvent();

    c0 getScope();

    WebViewContainer getWebViewContainer();

    Object onAllowedPiiChange(byte[] bArr, d<? super r> dVar);

    Object onBroadcastEvent(String str, d<? super r> dVar);

    Object requestShow(Map<String, ? extends Object> map, d<? super r> dVar);

    Object sendActivityDestroyed(d<? super r> dVar);

    Object sendFocusChange(boolean z10, d<? super r> dVar);

    Object sendGmaEvent(c cVar, d<? super r> dVar);

    Object sendMuteChange(boolean z10, d<? super r> dVar);

    Object sendOfferwallEvent(OfferwallEvent offerwallEvent, d<? super r> dVar);

    Object sendPrivacyFsmChange(byte[] bArr, d<? super r> dVar);

    Object sendScarBannerEvent(BannerBridge.BannerEvent bannerEvent, d<? super r> dVar);

    Object sendUserConsentChange(byte[] bArr, d<? super r> dVar);

    Object sendVisibilityChange(boolean z10, d<? super r> dVar);

    Object sendVolumeChange(double d10, d<? super r> dVar);

    void show(ShowOptions showOptions);
}
