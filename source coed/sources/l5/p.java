package l5;

import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.flac.PictureFrame;
import com.google.android.exoplayer2.metadata.flac.VorbisComment;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27342a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f27343b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27344c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27345d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f27346e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f27347f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f27348g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f27349h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f27350i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f27351k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Metadata f27352l;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long[] f27353a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long[] f27354b;

        public a(long[] jArr, long[] jArr2) {
            this.f27353a = jArr;
            this.f27354b = jArr2;
        }
    }

    public p(int i10, int i11, int i12, int i13, int i14, int i15, int i16, long j, a aVar, Metadata metadata) {
        this.f27342a = i10;
        this.f27343b = i11;
        this.f27344c = i12;
        this.f27345d = i13;
        this.f27346e = i14;
        this.f27347f = e(i14);
        this.f27348g = i15;
        this.f27349h = i16;
        this.f27350i = b(i16);
        this.j = j;
        this.f27351k = aVar;
        this.f27352l = metadata;
    }

    public p(byte[] bArr, int i10) {
        d7.w wVar = new d7.w(bArr, bArr.length);
        wVar.j(i10 * 8);
        this.f27342a = wVar.f(16);
        this.f27343b = wVar.f(16);
        this.f27344c = wVar.f(24);
        this.f27345d = wVar.f(24);
        int iF = wVar.f(20);
        this.f27346e = iF;
        this.f27347f = e(iF);
        this.f27348g = wVar.f(3) + 1;
        int iF2 = wVar.f(5) + 1;
        this.f27349h = iF2;
        this.f27350i = b(iF2);
        int iF3 = wVar.f(4);
        int iF4 = wVar.f(32);
        int i11 = j0.f21513a;
        this.j = ((((long) iF3) & 4294967295L) << 32) | (((long) iF4) & 4294967295L);
        this.f27351k = null;
        this.f27352l = null;
    }

    public static Metadata a(List<String> list, List<PictureFrame> list2) {
        if (list.isEmpty() && list2.isEmpty()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < list.size(); i10++) {
            String str = list.get(i10);
            int i11 = j0.f21513a;
            String[] strArrSplit = str.split(ContainerUtils.KEY_VALUE_DELIMITER, 2);
            if (strArrSplit.length != 2) {
                d7.p.f("FlacStreamMetadata", "Failed to parse Vorbis comment: ".concat(str));
            } else {
                arrayList.add(new VorbisComment(strArrSplit[0], strArrSplit[1]));
            }
        }
        arrayList.addAll(list2);
        if (arrayList.isEmpty()) {
            return null;
        }
        return new Metadata(arrayList);
    }

    public static int b(int i10) {
        if (i10 == 8) {
            return 1;
        }
        if (i10 == 12) {
            return 2;
        }
        if (i10 == 16) {
            return 4;
        }
        if (i10 != 20) {
            return i10 != 24 ? -1 : 6;
        }
        return 5;
    }

    public static int e(int i10) {
        switch (i10) {
            case aw.ck /* 8000 */:
                return 4;
            case 16000:
                return 5;
            case 22050:
                return 6;
            case 24000:
                return 7;
            case 32000:
                return 8;
            case 44100:
                return 9;
            case 48000:
                return 10;
            case 88200:
                return 1;
            case 96000:
                return 11;
            case 176400:
                return 2;
            case 192000:
                return 3;
            default:
                return -1;
        }
    }

    public final long c() {
        long j = this.j;
        if (j == 0) {
            return -9223372036854775807L;
        }
        return (j * 1000000) / ((long) this.f27346e);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0018  */
    public final Format d(byte[] bArr, Metadata metadata) {
        bArr[4] = -128;
        int i10 = this.f27345d;
        if (i10 <= 0) {
            i10 = -1;
        }
        Metadata metadata2 = this.f27352l;
        if (metadata2 != null) {
            if (metadata == null) {
                metadata = metadata2;
            } else {
                Metadata.Entry[] entryArr = metadata.f9548a;
                if (entryArr.length == 0) {
                    metadata = metadata2;
                } else {
                    Metadata.Entry[] entryArr2 = metadata2.f9548a;
                    int i11 = j0.f21513a;
                    Object[] objArrCopyOf = Arrays.copyOf(entryArr2, entryArr2.length + entryArr.length);
                    System.arraycopy(entryArr, 0, objArrCopyOf, entryArr2.length, entryArr.length);
                    metadata = new Metadata((Metadata.Entry[]) objArrCopyOf);
                }
            }
        }
        Format.b bVar = new Format.b();
        bVar.f9448k = "audio/flac";
        bVar.f9449l = i10;
        bVar.f9460x = this.f27348g;
        bVar.f9461y = this.f27346e;
        bVar.f9450m = Collections.singletonList(bArr);
        bVar.f9447i = metadata;
        return new Format(bVar);
    }
}
