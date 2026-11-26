package d2;

import android.media.tv.TvContract;
import android.net.Uri;
import android.os.Build;
import android.provider.BaseColumns;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    public static final class a implements BaseColumns {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Uri f21299a = Uri.parse("content://android.media.tv/channel");

        static {
            HashMap map = new HashMap();
            map.put("VIDEO_FORMAT_480I", "VIDEO_RESOLUTION_SD");
            map.put("VIDEO_FORMAT_480P", "VIDEO_RESOLUTION_ED");
            map.put("VIDEO_FORMAT_576I", "VIDEO_RESOLUTION_SD");
            map.put("VIDEO_FORMAT_576P", "VIDEO_RESOLUTION_ED");
            map.put("VIDEO_FORMAT_720P", "VIDEO_RESOLUTION_HD");
            map.put("VIDEO_FORMAT_1080I", "VIDEO_RESOLUTION_HD");
            map.put("VIDEO_FORMAT_1080P", "VIDEO_RESOLUTION_FHD");
            map.put("VIDEO_FORMAT_2160P", "VIDEO_RESOLUTION_UHD");
            map.put("VIDEO_FORMAT_4320P", "VIDEO_RESOLUTION_UHD");
        }
    }

    public static final class b implements BaseColumns {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Uri f21300a = Uri.parse("content://android.media.tv/preview_program");
    }

    public static Uri a(long j) {
        return b.f21300a.buildUpon().appendQueryParameter(LocalChannelInfo.KEY_CHANNEL, String.valueOf(j)).build();
    }

    public static void b(studio.scillarium.ottnavigator.b bVar, long j) {
        if (Build.VERSION.SDK_INT >= 26) {
            TvContract.requestChannelBrowsable(bVar, j);
        }
    }
}
