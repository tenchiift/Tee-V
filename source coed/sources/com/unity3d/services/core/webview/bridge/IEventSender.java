package com.unity3d.services.core.webview.bridge;

/* JADX INFO: loaded from: classes3.dex */
public interface IEventSender {
    boolean canSend();

    boolean sendEvent(Enum<?> r10, Enum<?> r11, Object... objArr);
}
