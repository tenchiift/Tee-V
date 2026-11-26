package com.unity3d.services.core.device.reader.pii;

import cc.k;
import java.util.Locale;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public enum NonBehavioralFlag {
    UNKNOWN,
    TRUE,
    FALSE;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final NonBehavioralFlag fromString(String str) {
            Object aVar;
            try {
                aVar = NonBehavioralFlag.valueOf(str.toUpperCase(Locale.ROOT));
            } catch (Throwable th2) {
                aVar = new k.a(th2);
            }
            Object obj = NonBehavioralFlag.UNKNOWN;
            if (aVar instanceof k.a) {
                aVar = obj;
            }
            return (NonBehavioralFlag) aVar;
        }
    }
}
