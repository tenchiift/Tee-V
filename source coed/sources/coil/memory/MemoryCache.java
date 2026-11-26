package coil.memory;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.l;
import m3.j;

/* JADX INFO: loaded from: classes.dex */
public interface MemoryCache {

    public static final class Key implements Parcelable {

        @Deprecated
        public static final Parcelable.Creator<Key> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f5967a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Map<String, String> f5968b;

        public static final class a implements Parcelable.Creator<Key> {
            @Override // android.os.Parcelable.Creator
            public final Key createFromParcel(Parcel parcel) {
                String string = parcel.readString();
                int i10 = parcel.readInt();
                LinkedHashMap linkedHashMap = new LinkedHashMap(i10);
                for (int i11 = 0; i11 < i10; i11++) {
                    linkedHashMap.put(parcel.readString(), parcel.readString());
                }
                return new Key(string, linkedHashMap);
            }

            @Override // android.os.Parcelable.Creator
            public final Key[] newArray(int i10) {
                return new Key[i10];
            }
        }

        public Key(String str, Map<String, String> map) {
            this.f5967a = str;
            this.f5968b = map;
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Key)) {
                return false;
            }
            Key key = (Key) obj;
            return l.a(this.f5967a, key.f5967a) && l.a(this.f5968b, key.f5968b);
        }

        public final int hashCode() {
            return this.f5968b.hashCode() + (this.f5967a.hashCode() * 31);
        }

        public final String toString() {
            return "Key(key=" + this.f5967a + ", extras=" + this.f5968b + ')';
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeString(this.f5967a);
            Map<String, String> map = this.f5968b;
            parcel.writeInt(map.size());
            for (Map.Entry<String, String> entry : map.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                parcel.writeString(key);
                parcel.writeString(value);
            }
        }
    }

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f5969a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public double f5970b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f5971c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f5972d;

        public a(Context context) {
            this.f5969a = context;
            Bitmap.Config[] configArr = j.f28036a;
            double d10 = 0.2d;
            try {
                if (((ActivityManager) j0.a.e(context, ActivityManager.class)).isLowRamDevice()) {
                    d10 = 0.15d;
                }
            } catch (Exception unused) {
            }
            this.f5970b = d10;
            this.f5971c = true;
            this.f5972d = true;
        }

        public final d a() {
            g aVar;
            int i10;
            int largeMemoryClass;
            h fVar = this.f5972d ? new f() : new coil.memory.b();
            if (this.f5971c) {
                double d10 = this.f5970b;
                if (d10 > 0.0d) {
                    Context context = this.f5969a;
                    Bitmap.Config[] configArr = j.f28036a;
                    try {
                        ActivityManager activityManager = (ActivityManager) j0.a.e(context, ActivityManager.class);
                        largeMemoryClass = (context.getApplicationInfo().flags & 1048576) != 0 ? activityManager.getLargeMemoryClass() : activityManager.getMemoryClass();
                    } catch (Exception unused) {
                        largeMemoryClass = 256;
                    }
                    double d11 = d10 * ((double) largeMemoryClass);
                    double d12 = 1024;
                    i10 = (int) (d11 * d12 * d12);
                } else {
                    i10 = 0;
                }
                aVar = i10 > 0 ? new e(i10, fVar) : new coil.memory.a(fVar);
            } else {
                aVar = new coil.memory.a(fVar);
            }
            return new d(aVar, fVar);
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bitmap f5973a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Map<String, Object> f5974b;

        public b(Bitmap bitmap, Map<String, ? extends Object> map) {
            this.f5973a = bitmap;
            this.f5974b = map;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof b)) {
                return false;
            }
            b bVar = (b) obj;
            return l.a(this.f5973a, bVar.f5973a) && l.a(this.f5974b, bVar.f5974b);
        }

        public final int hashCode() {
            return this.f5974b.hashCode() + (this.f5973a.hashCode() * 31);
        }

        public final String toString() {
            return "Value(bitmap=" + this.f5973a + ", extras=" + this.f5974b + ')';
        }
    }

    void a(int i10);

    b b(Key key);

    void c(Key key, b bVar);

    void clear();
}
