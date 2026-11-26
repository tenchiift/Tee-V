package d2;

import a1.h;
import android.content.ContentValues;
import android.os.Build;
import com.huawei.openalliance.ad.constant.w;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f21295b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ContentValues f21296a;

    public static abstract class a<T extends a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ContentValues f21297a;
    }

    static {
        int i10 = Build.VERSION.SDK_INT;
        String[] strArr = {com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "package_name", w.ck, "episode_title", i10 >= 24 ? "season_display_number" : "season_number", i10 >= 24 ? "episode_display_number" : "episode_number", "short_description", "long_description", "poster_art_uri", "thumbnail_uri", "audio_language", "canonical_genre", "content_rating", "video_width", "video_height", "internal_provider_data", "series_id"};
        String[] strArr2 = {"searchable", "internal_provider_flag1", "internal_provider_flag2", "internal_provider_flag3", "internal_provider_flag4"};
        String[] strArr3 = {"season_title"};
        if (i10 >= 26) {
            strArr = (String[]) h.g(strArr, strArr2, strArr3, new String[]{"review_rating", "review_rating_style"});
        } else if (i10 >= 24) {
            strArr = (String[]) h.g(strArr, strArr2, strArr3);
        } else if (i10 >= 23) {
            strArr = (String[]) h.g(strArr, strArr2);
        }
        f21295b = strArr;
    }

    public final int hashCode() {
        return this.f21296a.hashCode();
    }
}
