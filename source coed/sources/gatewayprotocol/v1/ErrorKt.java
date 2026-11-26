package gatewayprotocol.v1;

import com.google.protobuf.ByteString;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class ErrorKt {
    public static final ErrorKt INSTANCE = new ErrorKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final ErrorOuterClass.Error.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(ErrorOuterClass.Error.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        private Dsl(ErrorOuterClass.Error.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(ErrorOuterClass.Error.Builder builder, g gVar) {
            this(builder);
        }

        public final /* synthetic */ ErrorOuterClass.Error _build() {
            return this._builder.build();
        }

        public final void clearErrorCode() {
            this._builder.clearErrorCode();
        }

        public final void clearErrorText() {
            this._builder.clearErrorText();
        }

        public final void clearErrorToken() {
            this._builder.clearErrorToken();
        }

        public final ErrorOuterClass.PublicErrorCode getErrorCode() {
            return this._builder.getErrorCode();
        }

        public final int getErrorCodeValue() {
            return this._builder.getErrorCodeValue();
        }

        public final String getErrorText() {
            return this._builder.getErrorText();
        }

        public final ByteString getErrorToken() {
            return this._builder.getErrorToken();
        }

        public final void setErrorCode(ErrorOuterClass.PublicErrorCode publicErrorCode) {
            this._builder.setErrorCode(publicErrorCode);
        }

        public final void setErrorCodeValue(int i10) {
            this._builder.setErrorCodeValue(i10);
        }

        public final void setErrorText(String str) {
            this._builder.setErrorText(str);
        }

        public final void setErrorToken(ByteString byteString) {
            this._builder.setErrorToken(byteString);
        }
    }

    private ErrorKt() {
    }
}
