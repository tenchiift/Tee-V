package com.unity3d.ads.network.model;

/* JADX INFO: loaded from: classes3.dex */
public interface HttpBody {

    public static final class ByteArrayBody implements HttpBody {
        private final byte[] content;

        public ByteArrayBody(byte[] bArr) {
            this.content = bArr;
        }

        public final byte[] getContent() {
            return this.content;
        }
    }

    public static final class EmptyBody implements HttpBody {
        public static final EmptyBody INSTANCE = new EmptyBody();

        private EmptyBody() {
        }
    }

    public static final class StringBody implements HttpBody {
        private final String content;

        public StringBody(String str) {
            this.content = str;
        }

        public final String getContent() {
            return this.content;
        }
    }
}
