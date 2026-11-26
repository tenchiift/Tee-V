package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class PlacementKtKt {
    /* JADX INFO: renamed from: -initializeplacement, reason: not valid java name */
    public static final InitializationResponseOuterClass.Placement m300initializeplacement(l<? super PlacementKt.Dsl, r> lVar) {
        PlacementKt.Dsl dsl_create = PlacementKt.Dsl.Companion._create(InitializationResponseOuterClass.Placement.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final InitializationResponseOuterClass.Placement copy(InitializationResponseOuterClass.Placement placement, l<? super PlacementKt.Dsl, r> lVar) {
        PlacementKt.Dsl dsl_create = PlacementKt.Dsl.Companion._create(placement.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
