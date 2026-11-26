package gatewayprotocol.v1;

import cc.r;
import com.google.protobuf.Timestamp;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class TimestampsKtKt {
    /* JADX INFO: renamed from: -initializetimestamps, reason: not valid java name */
    public static final TimestampsOuterClass.Timestamps m312initializetimestamps(l<? super TimestampsKt.Dsl, r> lVar) {
        TimestampsKt.Dsl dsl_create = TimestampsKt.Dsl.Companion._create(TimestampsOuterClass.Timestamps.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final TimestampsOuterClass.Timestamps copy(TimestampsOuterClass.Timestamps timestamps, l<? super TimestampsKt.Dsl, r> lVar) {
        TimestampsKt.Dsl dsl_create = TimestampsKt.Dsl.Companion._create(timestamps.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final Timestamp getTimestampOrNull(TimestampsOuterClass.TimestampsOrBuilder timestampsOrBuilder) {
        if (timestampsOrBuilder.hasTimestamp()) {
            return timestampsOrBuilder.getTimestamp();
        }
        return null;
    }
}
