package com.unity3d.ads.core.data.model;

import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public abstract class OfferwallShowEvent {

    public static final class Show extends OfferwallShowEvent {
        public static final Show INSTANCE = new Show();

        private Show() {
            super(null);
        }
    }

    private OfferwallShowEvent() {
    }

    public /* synthetic */ OfferwallShowEvent(g gVar) {
        this();
    }
}
