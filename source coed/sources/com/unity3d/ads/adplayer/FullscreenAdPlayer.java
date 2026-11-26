package com.unity3d.ads.adplayer;

import cc.r;
import com.TryRoom;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface FullscreenAdPlayer extends AdPlayer {

    public static final class DefaultImpls {
        public static Object destroy(FullscreenAdPlayer fullscreenAdPlayer, d<? super r> dVar) {
            Object objDestroy = AdPlayer.DefaultImpls.destroy(fullscreenAdPlayer, dVar);
            return objDestroy == hc.a.f23978a ? objDestroy : r.f5602a;
        }

        public static void show(FullscreenAdPlayer fullscreenAdPlayer, ShowOptions showOptions) {
            TryRoom.DianePie();
        }
    }
}
