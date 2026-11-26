package androidx.mediarouter.media;

import android.content.IntentFilter;
import android.media.MediaRoute2Info;
import android.net.Uri;
import android.os.Bundle;
import com.huawei.openalliance.ad.constant.av;
import j$.util.Collection;
import j$.util.stream.Collectors;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g0 {
    public static List<String> a(List<MediaRoute2Info> list) {
        return list == null ? new ArrayList() : (List) Collection.EL.stream(list).filter(new l()).map(new f0()).collect(Collectors.toList());
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:42:0x0121  */
    public static MediaRoute2Info b(n nVar) {
        if (nVar == null) {
            return null;
        }
        Bundle bundle = nVar.f3426a;
        MediaRoute2Info.Builder volumeMax = new MediaRoute2Info.Builder(nVar.d(), nVar.e()).setDescription(bundle.getString("status")).setConnectionState(bundle.getInt("connectionState", 0)).setVolumeHandling(nVar.g()).setVolume(nVar.f()).setVolumeMax(nVar.h());
        nVar.a();
        List<IntentFilter> list = nVar.f3428c;
        HashSet hashSet = new HashSet();
        for (IntentFilter intentFilter : list) {
            int iCountCategories = intentFilter.countCategories();
            for (int i10 = 0; i10 < iCountCategories; i10++) {
                String category = intentFilter.getCategory(i10);
                category.getClass();
                switch (category) {
                    case "android.media.intent.category.REMOTE_PLAYBACK":
                        category = "android.media.route.feature.REMOTE_PLAYBACK";
                        break;
                    case "android.media.intent.category.LIVE_AUDIO":
                        category = "android.media.route.feature.LIVE_AUDIO";
                        break;
                    case "android.media.intent.category.LIVE_VIDEO":
                        category = "android.media.route.feature.LIVE_VIDEO";
                        break;
                }
                hashSet.add(category);
            }
        }
        MediaRoute2Info.Builder iconUri = volumeMax.addFeatures(hashSet).setIconUri(nVar.c());
        int i11 = bundle.getInt(av.f13202e);
        if (i11 != 1) {
            if (i11 == 2) {
            }
            if (!nVar.b().isEmpty()) {
                iconUri.addFeature("android.media.route.feature.REMOTE_GROUP_PLAYBACK");
            }
            Bundle bundle2 = new Bundle();
            bundle2.putBundle("androidx.mediarouter.media.KEY_EXTRAS", bundle.getBundle("extras"));
            nVar.a();
            bundle2.putParcelableArrayList("androidx.mediarouter.media.KEY_CONTROL_FILTERS", new ArrayList<>(nVar.f3428c));
            bundle2.putInt("androidx.mediarouter.media.KEY_DEVICE_TYPE", bundle.getInt(av.f13202e));
            bundle2.putInt("androidx.mediarouter.media.KEY_PLAYBACK_TYPE", bundle.getInt("playbackType", 1));
            bundle2.putString("androidx.mediarouter.media.KEY_ORIGINAL_ROUTE_ID", nVar.d());
            iconUri.setExtras(bundle2);
            nVar.a();
            if (nVar.f3428c.isEmpty()) {
                iconUri.addFeature("android.media.route.feature.EMPTY");
            }
            return iconUri.build();
        }
        iconUri.addFeature("android.media.route.feature.REMOTE_VIDEO_PLAYBACK");
        iconUri.addFeature("android.media.route.feature.REMOTE_AUDIO_PLAYBACK");
        if (!nVar.b().isEmpty()) {
            iconUri.addFeature("android.media.route.feature.REMOTE_GROUP_PLAYBACK");
        }
        Bundle bundle3 = new Bundle();
        bundle3.putBundle("androidx.mediarouter.media.KEY_EXTRAS", bundle.getBundle("extras"));
        nVar.a();
        bundle3.putParcelableArrayList("androidx.mediarouter.media.KEY_CONTROL_FILTERS", new ArrayList<>(nVar.f3428c));
        bundle3.putInt("androidx.mediarouter.media.KEY_DEVICE_TYPE", bundle.getInt(av.f13202e));
        bundle3.putInt("androidx.mediarouter.media.KEY_PLAYBACK_TYPE", bundle.getInt("playbackType", 1));
        bundle3.putString("androidx.mediarouter.media.KEY_ORIGINAL_ROUTE_ID", nVar.d());
        iconUri.setExtras(bundle3);
        nVar.a();
        if (nVar.f3428c.isEmpty()) {
            iconUri.addFeature("android.media.route.feature.EMPTY");
        }
        return iconUri.build();
    }

    public static n c(MediaRoute2Info mediaRoute2Info) {
        if (mediaRoute2Info == null) {
            return null;
        }
        n.a aVar = new n.a(mediaRoute2Info.getId(), mediaRoute2Info.getName().toString());
        int connectionState = mediaRoute2Info.getConnectionState();
        Bundle bundle = aVar.f3429a;
        bundle.putInt("connectionState", connectionState);
        bundle.putInt("volumeHandling", mediaRoute2Info.getVolumeHandling());
        bundle.putInt("volumeMax", mediaRoute2Info.getVolumeMax());
        bundle.putInt("volume", mediaRoute2Info.getVolume());
        bundle.putBundle("extras", mediaRoute2Info.getExtras());
        bundle.putBoolean("enabled", true);
        bundle.putBoolean("canDisconnect", false);
        CharSequence description = mediaRoute2Info.getDescription();
        if (description != null) {
            bundle.putString("status", description.toString());
        }
        Uri iconUri = mediaRoute2Info.getIconUri();
        if (iconUri != null) {
            bundle.putString("iconUri", iconUri.toString());
        }
        Bundle extras = mediaRoute2Info.getExtras();
        if (extras == null || !extras.containsKey("androidx.mediarouter.media.KEY_EXTRAS") || !extras.containsKey("androidx.mediarouter.media.KEY_DEVICE_TYPE") || !extras.containsKey("androidx.mediarouter.media.KEY_CONTROL_FILTERS")) {
            return null;
        }
        bundle.putBundle("extras", extras.getBundle("androidx.mediarouter.media.KEY_EXTRAS"));
        bundle.putInt(av.f13202e, extras.getInt("androidx.mediarouter.media.KEY_DEVICE_TYPE", 0));
        bundle.putInt("playbackType", extras.getInt("androidx.mediarouter.media.KEY_PLAYBACK_TYPE", 1));
        ArrayList parcelableArrayList = extras.getParcelableArrayList("androidx.mediarouter.media.KEY_CONTROL_FILTERS");
        if (parcelableArrayList != null) {
            aVar.a(parcelableArrayList);
        }
        return aVar.b();
    }
}
