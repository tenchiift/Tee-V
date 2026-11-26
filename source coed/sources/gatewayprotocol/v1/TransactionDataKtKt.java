package gatewayprotocol.v1;

import cc.r;
import com.google.protobuf.Timestamp;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class TransactionDataKtKt {
    /* JADX INFO: renamed from: -initializetransactionData, reason: not valid java name */
    public static final TransactionEventRequestOuterClass.TransactionData m314initializetransactionData(l<? super TransactionDataKt.Dsl, r> lVar) {
        TransactionDataKt.Dsl dsl_create = TransactionDataKt.Dsl.Companion._create(TransactionEventRequestOuterClass.TransactionData.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final TransactionEventRequestOuterClass.TransactionData copy(TransactionEventRequestOuterClass.TransactionData transactionData, l<? super TransactionDataKt.Dsl, r> lVar) {
        TransactionDataKt.Dsl dsl_create = TransactionDataKt.Dsl.Companion._create(transactionData.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Timestamp getTimestampOrNull(TransactionEventRequestOuterClass.TransactionDataOrBuilder transactionDataOrBuilder) {
        if (transactionDataOrBuilder.hasTimestamp()) {
            return transactionDataOrBuilder.getTimestamp();
        }
        return null;
    }
}
