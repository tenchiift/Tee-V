package com.unity3d.services.core.properties;

/* JADX INFO: loaded from: classes3.dex */
public interface Session {
    public static final Default Default = Default.$$INSTANCE;

    public static final class Default implements Session {
        static final /* synthetic */ Default $$INSTANCE = new Default();

        /* JADX INFO: renamed from: id, reason: collision with root package name */
        private static final String f21215id = SessionIdReader.INSTANCE.getSessionId();

        private Default() {
        }

        @Override // com.unity3d.services.core.properties.Session
        public String getId() {
            return f21215id;
        }
    }

    String getId();
}
