package android.support.v4.media.session;

import a0.g;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackStateCompat implements Parcelable {
    public static final Parcelable.Creator<PlaybackStateCompat> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f1214b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f1215c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f1216d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f1217e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f1218f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CharSequence f1219g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f1220h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f1221i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Bundle f1222k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PlaybackState f1223l;

    public static final class CustomAction implements Parcelable {
        public static final Parcelable.Creator<CustomAction> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f1224a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final CharSequence f1225b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f1226c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Bundle f1227d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public PlaybackState.CustomAction f1228e;

        public class a implements Parcelable.Creator<CustomAction> {
            @Override // android.os.Parcelable.Creator
            public final CustomAction createFromParcel(Parcel parcel) {
                return new CustomAction(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final CustomAction[] newArray(int i10) {
                return new CustomAction[i10];
            }
        }

        public CustomAction(Parcel parcel) {
            this.f1224a = parcel.readString();
            this.f1225b = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f1226c = parcel.readInt();
            this.f1227d = parcel.readBundle(MediaSessionCompat.class.getClassLoader());
        }

        public CustomAction(String str, CharSequence charSequence, int i10, Bundle bundle) {
            this.f1224a = str;
            this.f1225b = charSequence;
            this.f1226c = i10;
            this.f1227d = bundle;
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final String toString() {
            return "Action:mName='" + ((Object) this.f1225b) + ", mIcon=" + this.f1226c + ", mExtras=" + this.f1227d;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeString(this.f1224a);
            TextUtils.writeToParcel(this.f1225b, parcel, i10);
            parcel.writeInt(this.f1226c);
            parcel.writeBundle(this.f1227d);
        }
    }

    public class a implements Parcelable.Creator<PlaybackStateCompat> {
        @Override // android.os.Parcelable.Creator
        public final PlaybackStateCompat createFromParcel(Parcel parcel) {
            return new PlaybackStateCompat(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final PlaybackStateCompat[] newArray(int i10) {
            return new PlaybackStateCompat[i10];
        }
    }

    public PlaybackStateCompat(int i10, long j, long j10, float f10, long j11, int i11, CharSequence charSequence, long j12, ArrayList arrayList, long j13, Bundle bundle) {
        this.f1213a = i10;
        this.f1214b = j;
        this.f1215c = j10;
        this.f1216d = f10;
        this.f1217e = j11;
        this.f1218f = i11;
        this.f1219g = charSequence;
        this.f1220h = j12;
        this.f1221i = new ArrayList(arrayList);
        this.j = j13;
        this.f1222k = bundle;
    }

    public PlaybackStateCompat(Parcel parcel) {
        this.f1213a = parcel.readInt();
        this.f1214b = parcel.readLong();
        this.f1216d = parcel.readFloat();
        this.f1220h = parcel.readLong();
        this.f1215c = parcel.readLong();
        this.f1217e = parcel.readLong();
        this.f1219g = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f1221i = parcel.createTypedArrayList(CustomAction.CREATOR);
        this.j = parcel.readLong();
        this.f1222k = parcel.readBundle(MediaSessionCompat.class.getClassLoader());
        this.f1218f = parcel.readInt();
    }

    public static PlaybackStateCompat a(PlaybackState playbackState) {
        ArrayList arrayList;
        CustomAction customAction;
        Bundle extras = null;
        if (playbackState == null) {
            return null;
        }
        List<PlaybackState.CustomAction> customActions = playbackState.getCustomActions();
        if (customActions != null) {
            ArrayList arrayList2 = new ArrayList(customActions.size());
            for (PlaybackState.CustomAction customAction2 : customActions) {
                if (customAction2 != null) {
                    PlaybackState.CustomAction customAction3 = customAction2;
                    Bundle extras2 = customAction3.getExtras();
                    MediaSessionCompat.a(extras2);
                    customAction = new CustomAction(customAction3.getAction(), customAction3.getName(), customAction3.getIcon(), extras2);
                    customAction.f1228e = customAction3;
                } else {
                    customAction = null;
                }
                arrayList2.add(customAction);
            }
            arrayList = arrayList2;
        } else {
            arrayList = null;
        }
        if (Build.VERSION.SDK_INT >= 22) {
            extras = playbackState.getExtras();
            MediaSessionCompat.a(extras);
        }
        PlaybackStateCompat playbackStateCompat = new PlaybackStateCompat(playbackState.getState(), playbackState.getPosition(), playbackState.getBufferedPosition(), playbackState.getPlaybackSpeed(), playbackState.getActions(), 0, playbackState.getErrorMessage(), playbackState.getLastPositionUpdateTime(), arrayList, playbackState.getActiveQueueItemId(), extras);
        playbackStateCompat.f1223l = playbackState;
        return playbackStateCompat;
    }

    public final PlaybackState c() {
        if (this.f1223l == null) {
            PlaybackState.Builder builder = new PlaybackState.Builder();
            builder.setState(this.f1213a, this.f1214b, this.f1216d, this.f1220h);
            builder.setBufferedPosition(this.f1215c);
            builder.setActions(this.f1217e);
            builder.setErrorMessage(this.f1219g);
            ArrayList arrayList = this.f1221i;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                CustomAction customAction = (CustomAction) obj;
                PlaybackState.CustomAction customActionBuild = customAction.f1228e;
                if (customActionBuild == null) {
                    PlaybackState.CustomAction.Builder builder2 = new PlaybackState.CustomAction.Builder(customAction.f1224a, customAction.f1225b, customAction.f1226c);
                    builder2.setExtras(customAction.f1227d);
                    customActionBuild = builder2.build();
                }
                builder.addCustomAction(customActionBuild);
            }
            builder.setActiveQueueItemId(this.j);
            if (Build.VERSION.SDK_INT >= 22) {
                builder.setExtras(this.f1222k);
            }
            this.f1223l = builder.build();
        }
        return this.f1223l;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("PlaybackState {state=");
        sb2.append(this.f1213a);
        sb2.append(", position=");
        sb2.append(this.f1214b);
        sb2.append(", buffered position=");
        sb2.append(this.f1215c);
        sb2.append(", speed=");
        sb2.append(this.f1216d);
        sb2.append(", updated=");
        sb2.append(this.f1220h);
        sb2.append(", actions=");
        sb2.append(this.f1217e);
        sb2.append(", error code=");
        sb2.append(this.f1218f);
        sb2.append(", error message=");
        sb2.append(this.f1219g);
        sb2.append(", custom actions=");
        sb2.append(this.f1221i);
        sb2.append(", active item id=");
        return g.d(sb2, this.j, "}");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f1213a);
        parcel.writeLong(this.f1214b);
        parcel.writeFloat(this.f1216d);
        parcel.writeLong(this.f1220h);
        parcel.writeLong(this.f1215c);
        parcel.writeLong(this.f1217e);
        TextUtils.writeToParcel(this.f1219g, parcel, i10);
        parcel.writeTypedList(this.f1221i);
        parcel.writeLong(this.j);
        parcel.writeBundle(this.f1222k);
        parcel.writeInt(this.f1218f);
    }
}
