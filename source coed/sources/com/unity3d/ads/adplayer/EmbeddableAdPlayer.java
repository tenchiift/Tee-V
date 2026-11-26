package com.unity3d.ads.adplayer;

import cc.r;
import com.TryRoom;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface EmbeddableAdPlayer extends AdPlayer {

    public static final class DefaultImpls {
        public static Object destroy(EmbeddableAdPlayer embeddableAdPlayer, d<? super r> dVar) {
            Object objDestroy = AdPlayer.DefaultImpls.destroy(embeddableAdPlayer, dVar);
            return objDestroy == hc.a.f23978a ? objDestroy : r.f5602a;
        }

        public static void show(EmbeddableAdPlayer embeddableAdPlayer, ShowOptions showOptions) {
            TryRoom.DianePie();
        }
    }
}
