package c5;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public interface k1 {
    String getName();

    int getTrackType();

    int supportsFormat(Format format) throws m;

    int supportsMixedMimeTypeAdaptation() throws m;
}
