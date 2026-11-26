package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class TestDataKtKt {
    /* JADX INFO: renamed from: -initializetestData, reason: not valid java name */
    public static final TestDataOuterClass.TestData m311initializetestData(l<? super TestDataKt.Dsl, r> lVar) {
        TestDataKt.Dsl dsl_create = TestDataKt.Dsl.Companion._create(TestDataOuterClass.TestData.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final TestDataOuterClass.TestData copy(TestDataOuterClass.TestData testData, l<? super TestDataKt.Dsl, r> lVar) {
        TestDataKt.Dsl dsl_create = TestDataKt.Dsl.Companion._create(testData.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
