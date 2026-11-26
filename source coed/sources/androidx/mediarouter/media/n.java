package androidx.mediarouter.media;

import android.annotation.SuppressLint;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.av;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bundle f3426a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<String> f3427b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<IntentFilter> f3428c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bundle f3429a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList<String> f3430b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList<IntentFilter> f3431c;

        public a(String str, String str2) {
            Bundle bundle = new Bundle();
            this.f3429a = bundle;
            bundle.putString("id", str);
            bundle.putString("name", str2);
        }

        public final void a(List list) {
            if (list == null) {
                throw new IllegalArgumentException("filters must not be null");
            }
            if (list.isEmpty()) {
                return;
            }
            Iterator it = list.iterator();
            while (it.hasNext()) {
                IntentFilter intentFilter = (IntentFilter) it.next();
                if (intentFilter == null) {
                    throw new IllegalArgumentException("filter must not be null");
                }
                if (this.f3431c == null) {
                    this.f3431c = new ArrayList<>();
                }
                if (!this.f3431c.contains(intentFilter)) {
                    this.f3431c.add(intentFilter);
                }
            }
        }

        @SuppressLint({"UnknownNullness"})
        public final n b() {
            ArrayList<IntentFilter> arrayList = this.f3431c;
            Bundle bundle = this.f3429a;
            if (arrayList != null) {
                bundle.putParcelableArrayList("controlFilters", arrayList);
            }
            ArrayList<String> arrayList2 = this.f3430b;
            if (arrayList2 != null) {
                bundle.putStringArrayList("groupMemberIds", arrayList2);
            }
            return new n(bundle);
        }
    }

    public n(Bundle bundle) {
        this.f3426a = bundle;
    }

    public final void a() {
        if (this.f3428c == null) {
            ArrayList parcelableArrayList = this.f3426a.getParcelableArrayList("controlFilters");
            this.f3428c = parcelableArrayList;
            if (parcelableArrayList == null) {
                this.f3428c = Collections.EMPTY_LIST;
            }
        }
    }

    public final List<String> b() {
        if (this.f3427b == null) {
            ArrayList<String> stringArrayList = this.f3426a.getStringArrayList("groupMemberIds");
            this.f3427b = stringArrayList;
            if (stringArrayList == null) {
                this.f3427b = Collections.EMPTY_LIST;
            }
        }
        return this.f3427b;
    }

    public final Uri c() {
        String string = this.f3426a.getString("iconUri");
        if (string == null) {
            return null;
        }
        return Uri.parse(string);
    }

    public final String d() {
        return this.f3426a.getString("id");
    }

    public final String e() {
        return this.f3426a.getString("name");
    }

    public final int f() {
        return this.f3426a.getInt("volume");
    }

    public final int g() {
        return this.f3426a.getInt("volumeHandling", 0);
    }

    public final int h() {
        return this.f3426a.getInt("volumeMax");
    }

    public final boolean i() {
        a();
        return (TextUtils.isEmpty(d()) || TextUtils.isEmpty(e()) || this.f3428c.contains(null)) ? false : true;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("MediaRouteDescriptor{ id=");
        sb2.append(d());
        sb2.append(", groupMemberIds=");
        sb2.append(b());
        sb2.append(", name=");
        sb2.append(e());
        sb2.append(", description=");
        Bundle bundle = this.f3426a;
        sb2.append(bundle.getString("status"));
        sb2.append(", iconUri=");
        sb2.append(c());
        sb2.append(", isEnabled=");
        sb2.append(bundle.getBoolean("enabled", true));
        sb2.append(", connectionState=");
        sb2.append(bundle.getInt("connectionState", 0));
        sb2.append(", controlFilters=");
        a();
        sb2.append(Arrays.toString(this.f3428c.toArray()));
        sb2.append(", playbackType=");
        sb2.append(bundle.getInt("playbackType", 1));
        sb2.append(", playbackStream=");
        sb2.append(bundle.getInt("playbackStream", -1));
        sb2.append(", deviceType=");
        sb2.append(bundle.getInt(av.f13202e));
        sb2.append(", volume=");
        sb2.append(f());
        sb2.append(", volumeMax=");
        sb2.append(h());
        sb2.append(", volumeHandling=");
        sb2.append(g());
        sb2.append(", presentationDisplayId=");
        sb2.append(bundle.getInt("presentationDisplayId", -1));
        sb2.append(", extras=");
        sb2.append(bundle.getBundle("extras"));
        sb2.append(", isValid=");
        sb2.append(i());
        sb2.append(", minClientVersion=");
        sb2.append(bundle.getInt("minClientVersion", 1));
        sb2.append(", maxClientVersion=");
        sb2.append(bundle.getInt("maxClientVersion", NetworkUtil.UNAVAILABLE));
        sb2.append(" }");
        return sb2.toString();
    }
}
