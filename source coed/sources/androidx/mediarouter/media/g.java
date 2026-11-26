package androidx.mediarouter.media;

import j$.util.function.Function$CC;
import java.util.function.Function;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Function {
    public /* synthetic */ Function andThen(Function function) {
        return Function$CC.$default$andThen(this, function);
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        String str = (String) obj;
        str.getClass();
        switch (str) {
            case "android.media.route.feature.REMOTE_PLAYBACK":
                return "android.media.intent.category.REMOTE_PLAYBACK";
            case "android.media.route.feature.LIVE_AUDIO":
                return "android.media.intent.category.LIVE_AUDIO";
            case "android.media.route.feature.LIVE_VIDEO":
                return "android.media.intent.category.LIVE_VIDEO";
            default:
                return str;
        }
    }

    public /* synthetic */ Function compose(Function function) {
        return Function$CC.$default$compose(this, function);
    }
}
