package k7;

import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.common.images.WebImage;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public a() {
        new r0(this);
    }

    @RecentlyNullable
    @Deprecated
    public static WebImage a(@RecentlyNonNull MediaMetadata mediaMetadata) {
        List<WebImage> list;
        if (mediaMetadata == null || (list = mediaMetadata.f10435a) == null || list.isEmpty()) {
            return null;
        }
        return list.get(0);
    }
}
