package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AllowedPiiKtKt {
    /* JADX INFO: renamed from: -initializeallowedPii, reason: not valid java name */
    public static final AllowedPiiOuterClass.AllowedPii m261initializeallowedPii(l<? super AllowedPiiKt.Dsl, r> lVar) {
        AllowedPiiKt.Dsl dsl_create = AllowedPiiKt.Dsl.Companion._create(AllowedPiiOuterClass.AllowedPii.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final AllowedPiiOuterClass.AllowedPii copy(AllowedPiiOuterClass.AllowedPii allowedPii, l<? super AllowedPiiKt.Dsl, r> lVar) {
        AllowedPiiKt.Dsl dsl_create = AllowedPiiKt.Dsl.Companion._create(allowedPii.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
