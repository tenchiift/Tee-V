package com.applovin.shadow.okio;

import java.util.concurrent.locks.ReentrantLock;
import xc.a;

/* JADX INFO: loaded from: classes.dex */
public final class _JvmPlatformKt {
    public static final byte[] asUtf8ToByteArray(String str) {
        return str.getBytes(a.f36811b);
    }

    public static final ReentrantLock newLock() {
        return new ReentrantLock();
    }

    public static final String toUtf8String(byte[] bArr) {
        return new String(bArr, a.f36811b);
    }

    public static final <T> T withLock(ReentrantLock reentrantLock, pc.a<? extends T> aVar) {
        reentrantLock.lock();
        try {
            return (T) aVar.invoke();
        } finally {
            reentrantLock.unlock();
        }
    }
}
