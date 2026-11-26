package com.unity3d.ads.core.log;

import android.util.Log;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.CreateFile;
import java.io.File;
import kotlin.jvm.internal.g;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityLogger implements Logger {
    public static final Companion Companion = new Companion(null);
    private static final String LOG_TAG = "UnityAds";
    private final boolean isForced;
    private LogLevelInternal logLevel = LogLevelInternal.INFO;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public UnityLogger(SessionRepository sessionRepository, CreateFile createFile) {
        File fileInvoke = createFile.invoke("/data/local/tmp/UnityAdsForceDebugMode");
        boolean z10 = false;
        try {
            try {
                boolean enableTracing = sessionRepository.getNativeConfiguration().getDebugSettings().getEnableTracing();
                if (fileInvoke.exists() || enableTracing) {
                    LogLevelInternal logLevelInternal = LogLevelInternal.TRACE;
                    debug("Unity logger initialized in TRACE mode");
                }
                this.isForced = getLogLevel() == LogLevelInternal.TRACE;
            } catch (Throwable unused) {
                Log.w(LOG_TAG, "An issue occurred while initializing the logger");
            }
        } finally {
            this.isForced = getLogLevel() == LogLevelInternal.TRACE;
        }
    }

    private final boolean canLog(int i10) {
        return i10 >= getLogLevel().toAndroidLogLevel();
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void debug(String str) {
        canLog(3);
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void debug(a<String> aVar) {
        if (0 == 0) {
            return;
        }
        debug((String) aVar.invoke());
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void error(String str, Throwable th2) {
        if (canLog(6)) {
            Log.e(LOG_TAG, str, th2);
        }
    }

    @Override // com.unity3d.ads.core.log.Logger
    public LogLevelInternal getLogLevel() {
        return this.logLevel;
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void info(String str) {
        if (canLog(4)) {
            Log.i(LOG_TAG, str);
        }
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void setLogLevel(LogLevelInternal logLevelInternal) {
        if (this.isForced) {
            return;
        }
        this.logLevel = logLevelInternal;
    }

    @Override // com.unity3d.ads.core.log.Logger
    public void trace(String str, Throwable th2) {
        if (canLog(2)) {
            Log.v(LOG_TAG, str, th2);
        }
    }
}
