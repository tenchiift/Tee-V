###### Class xa.h (xa.h)
.class public final Lxa/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lxa/h;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0007context\u0002on%Bundled VLC not supported on your ABI\u0003VLC\u001cFailed to load VLC libraries\u0003VLC\u001cFailed to load VLC libraries\u000f--aout=opensles\u0014--audio-time-stretch\u0010--http-reconnect\u0016--vout=android-display\u0003VLC\u0019--deinterlace-mode=linear\u0018--avcodec-skiploopfilter\u00011\u0011--audio-resampler\u0004soxr\u0003VLC\u0019--deinterlace-mode=linear\u000c--postproc-q\u00013\u0018--avcodec-skiploopfilter\u00011\u0011--audio-resampler\u0004soxr\u0003VLC\u0018--deinterlace-mode=yadif\u000c--postproc-q\u00016\u0011--audio-resampler\u0004soxr\u0003VLC\u0018--avcodec-skiploopfilter\u00011\u0011--audio-resampler\u0004ugly\n--keystore\u000ffile_crypt,none\u000f--keystore-file\u0008keystore\u0004file\u0003VLC\u0007unknown\u0003VLC\nc++_shared\u0003vlc\u0006vlcjni\u000eSUPPORTED_ABIS\u0006x86_64\u0003VLC\u001cFailed to load VLC libraries"

    aput-object v2, v0, v1

    return-void
.end method

.method public static a(J)V
    .registers 3

    sget-object v0, Lxa/h;->a:[Ljava/lang/String;

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
