package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class StaticDeviceInfoKtKt {
    /* JADX INFO: renamed from: -initializestaticDeviceInfo, reason: not valid java name */
    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo m310initializestaticDeviceInfo(l<? super StaticDeviceInfoKt.Dsl, r> lVar) {
        StaticDeviceInfoKt.Dsl dsl_create = StaticDeviceInfoKt.Dsl.Companion._create(StaticDeviceInfoOuterClass.StaticDeviceInfo.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo.Android copy(StaticDeviceInfoOuterClass.StaticDeviceInfo.Android android2, l<? super StaticDeviceInfoKt.AndroidKt.Dsl, r> lVar) {
        StaticDeviceInfoKt.AndroidKt.Dsl dsl_create = StaticDeviceInfoKt.AndroidKt.Dsl.Companion._create(android2.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo.Ios copy(StaticDeviceInfoOuterClass.StaticDeviceInfo.Ios ios, l<? super StaticDeviceInfoKt.IosKt.Dsl, r> lVar) {
        StaticDeviceInfoKt.IosKt.Dsl dsl_create = StaticDeviceInfoKt.IosKt.Dsl.Companion._create(ios.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo copy(StaticDeviceInfoOuterClass.StaticDeviceInfo staticDeviceInfo, l<? super StaticDeviceInfoKt.Dsl, r> lVar) {
        StaticDeviceInfoKt.Dsl dsl_create = StaticDeviceInfoKt.Dsl.Companion._create(staticDeviceInfo.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo.Android getAndroidOrNull(StaticDeviceInfoOuterClass.StaticDeviceInfoOrBuilder staticDeviceInfoOrBuilder) {
        if (staticDeviceInfoOrBuilder.hasAndroid()) {
            return staticDeviceInfoOrBuilder.getAndroid();
        }
        return null;
    }

    public static final StaticDeviceInfoOuterClass.StaticDeviceInfo.Ios getIosOrNull(StaticDeviceInfoOuterClass.StaticDeviceInfoOrBuilder staticDeviceInfoOrBuilder) {
        if (staticDeviceInfoOrBuilder.hasIos()) {
            return staticDeviceInfoOrBuilder.getIos();
        }
        return null;
    }
}
