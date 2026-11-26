package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class ErrorKtKt {
    /* JADX INFO: renamed from: -initializeerror, reason: not valid java name */
    public static final ErrorOuterClass.Error m281initializeerror(l<? super ErrorKt.Dsl, r> lVar) {
        ErrorKt.Dsl dsl_create = ErrorKt.Dsl.Companion._create(ErrorOuterClass.Error.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final ErrorOuterClass.Error copy(ErrorOuterClass.Error error, l<? super ErrorKt.Dsl, r> lVar) {
        ErrorKt.Dsl dsl_create = ErrorKt.Dsl.Companion._create(error.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
