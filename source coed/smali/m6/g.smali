###### Class m6.g (m6.g)
.class public final Lm6/g;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/z$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/z$a<",
        "Lm6/f;",
        ">;"
    }
.end annotation


# static fields
.field public static final A:Ljava/util/regex/Pattern;

.field public static final B:Ljava/util/regex/Pattern;

.field public static final C:Ljava/util/regex/Pattern;

.field public static final D:Ljava/util/regex/Pattern;

.field public static final E:Ljava/util/regex/Pattern;

.field public static final F:Ljava/util/regex/Pattern;

.field public static final G:Ljava/util/regex/Pattern;

.field public static final H:Ljava/util/regex/Pattern;

.field public static final I:Ljava/util/regex/Pattern;

.field public static final J:Ljava/util/regex/Pattern;

.field public static final K:Ljava/util/regex/Pattern;

.field public static final L:Ljava/util/regex/Pattern;

.field public static final M:Ljava/util/regex/Pattern;

.field public static final N:Ljava/util/regex/Pattern;

.field public static final O:Ljava/util/regex/Pattern;

.field public static final P:Ljava/util/regex/Pattern;

.field public static final Q:Ljava/util/regex/Pattern;

.field public static final R:Ljava/util/regex/Pattern;

.field public static final S:Ljava/util/regex/Pattern;

.field public static final T:Ljava/util/regex/Pattern;

.field public static final U:Ljava/util/regex/Pattern;

.field public static final V:Ljava/util/regex/Pattern;

.field public static final W:Ljava/util/regex/Pattern;

.field public static final X:Ljava/util/regex/Pattern;

.field public static final Y:Ljava/util/regex/Pattern;

.field public static final Z:Ljava/util/regex/Pattern;

.field public static final a0:Ljava/util/regex/Pattern;

.field public static final b0:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final c0:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;

.field public static final f:Ljava/util/regex/Pattern;

.field public static final g:Ljava/util/regex/Pattern;

.field public static final h:Ljava/util/regex/Pattern;

.field public static final i:Ljava/util/regex/Pattern;

.field public static final j:Ljava/util/regex/Pattern;

.field public static final k:Ljava/util/regex/Pattern;

.field public static final l:Ljava/util/regex/Pattern;

.field public static final m:Ljava/util/regex/Pattern;

.field public static final n:Ljava/util/regex/Pattern;

.field public static final o:Ljava/util/regex/Pattern;

.field public static final p:Ljava/util/regex/Pattern;

.field public static final q:Ljava/util/regex/Pattern;

.field public static final r:Ljava/util/regex/Pattern;

.field public static final s:Ljava/util/regex/Pattern;

.field public static final t:Ljava/util/regex/Pattern;

.field public static final u:Ljava/util/regex/Pattern;

.field public static final v:Ljava/util/regex/Pattern;

.field public static final w:Ljava/util/regex/Pattern;

.field public static final x:Ljava/util/regex/Pattern;

.field public static final y:Ljava/util/regex/Pattern;

.field public static final z:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Lm6/d;

.field public final b:Lm6/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "AVERAGE-BANDWIDTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->c:Ljava/util/regex/Pattern;

    const-string v0, "VIDEO=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->d:Ljava/util/regex/Pattern;

    const-string v0, "AUDIO=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->e:Ljava/util/regex/Pattern;

    const-string v0, "SUBTITLES=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->f:Ljava/util/regex/Pattern;

    const-string v0, "CLOSED-CAPTIONS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->g:Ljava/util/regex/Pattern;

    const-string v0, "[^-]BANDWIDTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->h:Ljava/util/regex/Pattern;

    const-string v0, "CHANNELS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->i:Ljava/util/regex/Pattern;

    const-string v0, "CODECS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->j:Ljava/util/regex/Pattern;

    const-string v0, "RESOLUTION=(\\d+x\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->k:Ljava/util/regex/Pattern;

    const-string v0, "FRAME-RATE=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->l:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-TARGETDURATION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->m:Ljava/util/regex/Pattern;

    const-string v0, "DURATION=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->n:Ljava/util/regex/Pattern;

    const-string v0, "PART-TARGET=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->o:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-VERSION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->p:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-PLAYLIST-TYPE:(.+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->q:Ljava/util/regex/Pattern;

    const-string v0, "CAN-SKIP-UNTIL=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->r:Ljava/util/regex/Pattern;

    const-string v0, "CAN-SKIP-DATERANGES"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->s:Ljava/util/regex/Pattern;

    const-string v0, "SKIPPED-SEGMENTS=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->t:Ljava/util/regex/Pattern;

    const-string v0, "[:|,]HOLD-BACK=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->u:Ljava/util/regex/Pattern;

    const-string v0, "PART-HOLD-BACK=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->v:Ljava/util/regex/Pattern;

    const-string v0, "CAN-BLOCK-RELOAD"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->w:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->x:Ljava/util/regex/Pattern;

    const-string v0, "#EXTINF:([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->y:Ljava/util/regex/Pattern;

    const-string v0, "#EXTINF:(\\s)*([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->z:Ljava/util/regex/Pattern;

    const-string v0, "#EXTINF:[\\d\\.]+\\b,(.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->A:Ljava/util/regex/Pattern;

    const-string v0, "LAST-MSN=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->B:Ljava/util/regex/Pattern;

    const-string v0, "LAST-PART=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->C:Ljava/util/regex/Pattern;

    const-string v0, "TIME-OFFSET=(-?[\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->D:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->E:Ljava/util/regex/Pattern;

    const-string v0, "BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->F:Ljava/util/regex/Pattern;

    const-string v0, "BYTERANGE-START=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->G:Ljava/util/regex/Pattern;

    const-string v0, "BYTERANGE-LENGTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->H:Ljava/util/regex/Pattern;

    const-string v0, "METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->I:Ljava/util/regex/Pattern;

    const-string v0, "KEYFORMAT=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->J:Ljava/util/regex/Pattern;

    const-string v0, "KEYFORMATVERSIONS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->K:Ljava/util/regex/Pattern;

    const-string v0, "URI=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->L:Ljava/util/regex/Pattern;

    const-string v0, "IV=([^,.*]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->M:Ljava/util/regex/Pattern;

    const-string v0, "TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->N:Ljava/util/regex/Pattern;

    const-string v0, "TYPE=(PART|MAP)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->O:Ljava/util/regex/Pattern;

    const-string v0, "LANGUAGE=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->P:Ljava/util/regex/Pattern;

    const-string v0, "NAME=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->Q:Ljava/util/regex/Pattern;

    const-string v0, "GROUP-ID=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->R:Ljava/util/regex/Pattern;

    const-string v0, "CHARACTERISTICS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->S:Ljava/util/regex/Pattern;

    const-string v0, "INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->T:Ljava/util/regex/Pattern;

    const-string v0, "AUTOSELECT"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->U:Ljava/util/regex/Pattern;

    const-string v0, "DEFAULT"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->V:Ljava/util/regex/Pattern;

    const-string v0, "FORCED"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->W:Ljava/util/regex/Pattern;

    const-string v0, "INDEPENDENT"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->X:Ljava/util/regex/Pattern;

    const-string v0, "GAP"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->Y:Ljava/util/regex/Pattern;

    const-string v0, "PRECISE"

    invoke-static {v0}, Lm6/g;->c(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->Z:Ljava/util/regex/Pattern;

    const-string v0, "VALUE=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->a0:Ljava/util/regex/Pattern;

    const-string v0, "IMPORT=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->b0:Ljava/util/regex/Pattern;

    const-string v0, "\\{\\$([a-zA-Z0-9\\-_]+)\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lm6/g;->c0:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lm6/d;Lm6/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/g;->a:Lm6/d;

    iput-object p2, p0, Lm6/g;->b:Lm6/e;

    return-void
.end method

.method public static b([B)Ljava/util/UUID;
    .registers 11

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v3, v0

    :goto_4
    const-wide/16 v5, 0xff

    const/16 v7, 0x8

    if-ge v2, v7, :cond_13

    shl-long/2addr v3, v7

    aget-byte v7, p0, v2

    int-to-long v7, v7

    and-long/2addr v5, v7

    or-long/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_13
    const/16 v2, 0x8

    :goto_15
    const/16 v8, 0x10

    if-ge v2, v8, :cond_22

    shl-long/2addr v0, v7

    aget-byte v8, p0, v2

    int-to-long v8, v8

    and-long/2addr v8, v5

    or-long/2addr v0, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_22
    new-instance p0, Ljava/util/UUID;

    invoke-direct {p0, v3, v4, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .registers 2

    const-string v0, "=(NO|YES)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Lcom/google/android/exoplayer2/drm/DrmInitData;
    .registers 9

    array-length v0, p1

    new-array v0, v0, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const/4 v1, 0x0

    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_1a

    aget-object v2, p1, v1

    new-instance v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    iget-object v4, v2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->b:Ljava/util/UUID;

    iget-object v5, v2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->c:Ljava/lang/String;

    iget-object v2, v2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->d:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v2, v6}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1a
    new-instance p1, Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v1, 0x1

    invoke-direct {p1, p0, v1, v0}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    return-object p1
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lm6/g;->K:Ljava/util/regex/Pattern;

    const-string v2, "1"

    invoke-static {p0, v1, v2, p2}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/16 v5, 0x2c

    sget-object v6, Lm6/g;->L:Ljava/util/regex/Pattern;

    const-string v7, "video/mp4"

    const/4 v8, 0x0

    if-eqz v3, :cond_38

    invoke-static {p0, v6, p2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    new-instance p1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object p2, Lc5/f;->d:Ljava/util/UUID;

    invoke-direct {p1, p2, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_38
    const-string v3, "PRMNAGRA"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9e

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9e

    invoke-static {p0, v6, p2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    :try_start_4a
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "key-id"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_196

    const-string p1, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_196

    const-string p1, "\\s+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    new-array p1, p1, [Ljava/util/UUID;

    :goto_81
    array-length p2, p0

    if-ge v4, p2, :cond_8f

    aget-object p2, p0, v4

    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    aput-object p2, p1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    :cond_8f
    sget-object p0, Lc5/f;->b:Ljava/util/UUID;

    invoke-static {p0, p1, v8}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object p1

    new-instance p2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p2, p0, v8, v7, p1}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_9d
    .catchall {:try_start_4a .. :try_end_9d} :catchall_196

    return-object v0

    :cond_9e
    const-string v3, "urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v9, 0xa

    const-string v10, ","

    const/4 v11, 0x1

    const/16 v12, 0x10

    if-eqz v3, :cond_fa

    invoke-static {p0, v6, p2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    :try_start_b1
    invoke-virtual {p0, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c0

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    add-int/2addr p1, v11

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_c0} :catch_196

    :cond_c0
    :try_start_c0
    invoke-static {p0, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_c4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c0 .. :try_end_c4} :catch_c5
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_c4} :catch_196

    goto :goto_cc

    :catch_c5
    :try_start_c5
    invoke-static {p0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_c9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c5 .. :try_end_c9} :catch_ca
    .catch Ljava/lang/Exception; {:try_start_c5 .. :try_end_c9} :catch_196

    goto :goto_cc

    :catch_ca
    nop

    move-object p0, v8

    :goto_cc
    if-eqz p0, :cond_e9

    :try_start_ce
    array-length p1, p0

    if-ne p1, v12, :cond_e9

    invoke-static {p0}, Lm6/g;->b([B)Ljava/util/UUID;

    move-result-object p0

    sget-object p1, Lc5/f;->c:Ljava/util/UUID;

    new-array p2, v11, [Ljava/util/UUID;

    aput-object p0, p2, v4

    invoke-static {p1, p2, v8}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object p0

    new-instance p2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p2, p1, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_196

    :cond_e9
    if-eqz p0, :cond_196

    array-length p1, p0

    if-le p1, v12, :cond_196

    new-instance p1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object p2, Lc5/f;->c:Ljava/util/UUID;

    invoke-direct {p1, p2, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_f8} :catch_196

    goto/16 :goto_196

    :cond_fa
    const-string v3, "urn:uuid:1077efec-c0b2-4d02-ace3-3c1e52e2fb4b"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14d

    invoke-static {p0, v6, p2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    :try_start_106
    invoke-virtual {p0, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_115

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    add-int/2addr p1, v11

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_115} :catch_196

    :cond_115
    :try_start_115
    invoke-static {p0, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_119
    .catch Ljava/lang/IllegalArgumentException; {:try_start_115 .. :try_end_119} :catch_11a
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_119} :catch_196

    goto :goto_121

    :catch_11a
    :try_start_11a
    invoke-static {p0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_11e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11a .. :try_end_11e} :catch_11f
    .catch Ljava/lang/Exception; {:try_start_11a .. :try_end_11e} :catch_196

    goto :goto_121

    :catch_11f
    nop

    move-object p0, v8

    :goto_121
    if-eqz p0, :cond_13d

    :try_start_123
    array-length p1, p0

    if-ne p1, v12, :cond_13d

    invoke-static {p0}, Lm6/g;->b([B)Ljava/util/UUID;

    move-result-object p0

    sget-object p1, Lc5/f;->c:Ljava/util/UUID;

    new-array p2, v11, [Ljava/util/UUID;

    aput-object p0, p2, v4

    invoke-static {p1, p2, v8}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object p0

    new-instance p2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p2, p1, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_196

    :cond_13d
    if-eqz p0, :cond_196

    array-length p1, p0

    if-le p1, v12, :cond_196

    new-instance p1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object p2, Lc5/f;->c:Ljava/util/UUID;

    invoke-direct {p1, p2, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_14c
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_14c} :catch_196

    goto :goto_196

    :cond_14d
    const-string v3, "com.widevine"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16a

    new-instance p1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object p2, Lc5/f;->d:Ljava/util/UUID;

    sget v1, Ld7/j0;->a:I

    sget-object v1, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v1, "hls"

    invoke-direct {p1, p2, v8, v1, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_16a
    const-string v3, "com.microsoft.playready"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_196

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_196

    invoke-static {p0, v6, p2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    sget-object p1, Lc5/f;->e:Ljava/util/UUID;

    invoke-static {p1, v8, p0}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object p0

    new-instance p2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p2, p1, v8, v7, p0}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :catch_196
    :catchall_196
    :cond_196
    :goto_196
    return-object v0
.end method

.method public static f(Lm6/g$b;Ljava/lang/String;)Lm6/d;
    .registers 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x0

    const/4 v13, 0x0

    :goto_36
    invoke-virtual/range {p0 .. p0}, Lm6/g$b;->a()Z

    move-result v14

    const-string v15, "application/x-mpegURL"

    sget-object v9, Lm6/g;->L:Ljava/util/regex/Pattern;

    move-object/from16 v17, v7

    sget-object v7, Lm6/g;->Q:Ljava/util/regex/Pattern;

    move/from16 v18, v10

    if-eqz v14, :cond_21d

    invoke-virtual/range {p0 .. p0}, Lm6/g$b;->b()Ljava/lang/String;

    move-result-object v14

    const-string v10, "#EXT"

    invoke-virtual {v14, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_55

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_55
    const-string v10, "#EXT-X-I-FRAME-STREAM-INF"

    invoke-virtual {v14, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    move-object/from16 v21, v8

    const-string v8, "#EXT-X-DEFINE"

    invoke-virtual {v14, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_74

    invoke-static {v14, v7, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lm6/g;->a0:Ljava/util/regex/Pattern;

    invoke-static {v14, v8, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_eb

    :cond_74
    const-string v7, "#EXT-X-INDEPENDENT-SEGMENTS"

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8b

    move-object/from16 v35, v3

    move-object/from16 v34, v4

    move-object/from16 v33, v5

    move-object/from16 v32, v6

    move-object/from16 v30, v12

    move/from16 v10, v18

    const/4 v13, 0x1

    goto/16 :goto_205

    :cond_8b
    const-string v7, "#EXT-X-MEDIA"

    invoke-virtual {v14, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_97

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    :cond_97
    const-string v7, "#EXT-X-SESSION-KEY"

    invoke-virtual {v14, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e0

    sget-object v7, Lm6/g;->J:Ljava/util/regex/Pattern;

    const-string v8, "identity"

    invoke-static {v14, v7, v8, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7, v11}, Lm6/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_eb

    sget-object v8, Lm6/g;->I:Ljava/util/regex/Pattern;

    invoke-static {v14, v8, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "SAMPLE-AES-CENC"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_cb

    const-string v9, "SAMPLE-AES-CTR"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c8

    goto :goto_cb

    :cond_c8
    const-string v8, "cbcs"

    goto :goto_cd

    :cond_cb
    :goto_cb
    const-string v8, "cenc"

    :goto_cd
    new-instance v9, Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v10, 0x0

    new-array v14, v10, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const/4 v10, 0x1

    invoke-direct {v9, v8, v10, v7}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    :cond_e0
    const-string v7, "#EXT-X-STREAM-INF"

    invoke-virtual {v14, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f9

    if-eqz v10, :cond_eb

    goto :goto_f9

    :cond_eb
    :goto_eb
    move-object/from16 v35, v3

    move-object/from16 v34, v4

    move-object/from16 v33, v5

    move-object/from16 v32, v6

    move-object/from16 v30, v12

    move/from16 v10, v18

    goto/16 :goto_205

    :cond_f9
    :goto_f9
    const-string v7, "CLOSED-CAPTIONS=NONE"

    invoke-virtual {v14, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    or-int v7, v18, v7

    if-eqz v10, :cond_108

    const/16 v8, 0x4000

    :goto_105
    move/from16 v18, v7

    goto :goto_10a

    :cond_108
    const/4 v8, 0x0

    goto :goto_105

    :goto_10a
    sget-object v7, Lm6/g;->h:Ljava/util/regex/Pattern;

    move/from16 v22, v10

    const/4 v10, -0x1

    invoke-static {v14, v7, v10}, Lm6/g;->j(Ljava/lang/String;Ljava/util/regex/Pattern;I)I

    move-result v7

    move-object/from16 v30, v12

    sget-object v12, Lm6/g;->c:Ljava/util/regex/Pattern;

    invoke-static {v14, v12, v10}, Lm6/g;->j(Ljava/lang/String;Ljava/util/regex/Pattern;I)I

    move-result v12

    sget-object v10, Lm6/g;->j:Ljava/util/regex/Pattern;

    move/from16 v31, v13

    const/4 v13, 0x0

    invoke-static {v14, v10, v13, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v32, v6

    sget-object v6, Lm6/g;->k:Ljava/util/regex/Pattern;

    invoke-static {v14, v6, v13, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_160

    sget v13, Ld7/j0;->a:I

    const-string v13, "x"

    move-object/from16 v33, v5

    const/4 v5, -0x1

    invoke-virtual {v6, v13, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    const/16 v16, 0x0

    aget-object v5, v6, v16

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/16 v20, 0x1

    aget-object v6, v6, v20

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    if-lez v5, :cond_15a

    if-gtz v6, :cond_14e

    goto :goto_15a

    :cond_14e
    rem-int/lit8 v13, v5, 0x2

    if-nez v13, :cond_15a

    rem-int/lit8 v13, v6, 0x2

    if-eqz v13, :cond_157

    goto :goto_15a

    :cond_157
    move/from16 v19, v5

    goto :goto_15d

    :cond_15a
    :goto_15a
    const/4 v6, -0x1

    const/16 v19, -0x1

    :goto_15d
    move/from16 v5, v19

    goto :goto_164

    :cond_160
    move-object/from16 v33, v5

    const/4 v5, -0x1

    const/4 v6, -0x1

    :goto_164
    sget-object v13, Lm6/g;->l:Ljava/util/regex/Pattern;

    move-object/from16 v34, v4

    const/4 v4, 0x0

    invoke-static {v14, v13, v4, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_176

    invoke-static {v13}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v13

    :goto_173
    move-object/from16 v35, v3

    goto :goto_179

    :cond_176
    const/high16 v13, -0x40800000    # -1.0f

    goto :goto_173

    :goto_179
    sget-object v3, Lm6/g;->d:Ljava/util/regex/Pattern;

    invoke-static {v14, v3, v4, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v26

    sget-object v3, Lm6/g;->e:Ljava/util/regex/Pattern;

    invoke-static {v14, v3, v4, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v27

    sget-object v3, Lm6/g;->f:Ljava/util/regex/Pattern;

    invoke-static {v14, v3, v4, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v28

    sget-object v3, Lm6/g;->g:Ljava/util/regex/Pattern;

    invoke-static {v14, v3, v4, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v29

    if-eqz v22, :cond_19e

    invoke-static {v14, v9, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    :goto_19b
    move-object/from16 v24, v3

    goto :goto_1b1

    :cond_19e
    invoke-virtual/range {p0 .. p0}, Lm6/g$b;->a()Z

    move-result v3

    if-eqz v3, :cond_215

    invoke-virtual/range {p0 .. p0}, Lm6/g$b;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v11}, Lm6/g;->n(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    goto :goto_19b

    :goto_1b1
    new-instance v3, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v3}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v15, v3, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    iput-object v10, v3, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iput v12, v3, Lcom/google/android/exoplayer2/Format$b;->f:I

    iput v7, v3, Lcom/google/android/exoplayer2/Format$b;->g:I

    iput v5, v3, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v6, v3, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v13, v3, Lcom/google/android/exoplayer2/Format$b;->r:F

    iput v8, v3, Lcom/google/android/exoplayer2/Format$b;->e:I

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v3}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v23, Lm6/d$b;

    move-object/from16 v25, v4

    invoke-direct/range {v23 .. v29}, Lm6/d$b;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v4, v23

    move-object/from16 v3, v24

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    if-nez v4, :cond_1f3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f3
    new-instance v23, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry$VariantInfo;

    move/from16 v25, v7

    move/from16 v24, v12

    invoke-direct/range {v23 .. v29}, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry$VariantInfo;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v3, v23

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v10, v18

    move/from16 v13, v31

    :goto_205
    move-object/from16 v7, v17

    move-object/from16 v8, v21

    move-object/from16 v12, v30

    move-object/from16 v6, v32

    move-object/from16 v5, v33

    move-object/from16 v4, v34

    move-object/from16 v3, v35

    goto/16 :goto_36

    :cond_215
    const-string v0, "#EXT-X-STREAM-INF must be followed by another line"

    const/4 v4, 0x0

    invoke-static {v4, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_21d
    move-object/from16 v35, v3

    move-object/from16 v34, v4

    move-object/from16 v33, v5

    move-object/from16 v32, v6

    move-object/from16 v21, v8

    move-object/from16 v30, v12

    move/from16 v31, v13

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/4 v5, 0x0

    :goto_236
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_2a1

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lm6/d$b;

    iget-object v8, v6, Lm6/d$b;->a:Landroid/net/Uri;

    iget-object v10, v6, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_29e

    iget-object v8, v10, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v8, :cond_252

    const/4 v8, 0x1

    goto :goto_253

    :cond_252
    const/4 v8, 0x0

    :goto_253
    invoke-static {v8}, Ld7/a;->d(Z)V

    new-instance v8, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    iget-object v12, v6, Lm6/d$b;->a:Landroid/net/Uri;

    invoke-virtual {v0, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x0

    invoke-direct {v8, v13, v13, v12}, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    new-instance v12, Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v13, 0x1

    new-array v14, v13, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/16 v16, 0x0

    aput-object v8, v14, v16

    invoke-direct {v12, v14}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    invoke-virtual {v10}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v8

    iput-object v12, v8, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v10, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v10, v8}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v22, Lm6/d$b;

    iget-object v8, v6, Lm6/d$b;->a:Landroid/net/Uri;

    iget-object v12, v6, Lm6/d$b;->c:Ljava/lang/String;

    iget-object v13, v6, Lm6/d$b;->d:Ljava/lang/String;

    iget-object v14, v6, Lm6/d$b;->e:Ljava/lang/String;

    iget-object v6, v6, Lm6/d$b;->f:Ljava/lang/String;

    move-object/from16 v28, v6

    move-object/from16 v23, v8

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-object/from16 v27, v14

    invoke-direct/range {v22 .. v28}, Lm6/d$b;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v6, v22

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29e
    add-int/lit8 v5, v5, 0x1

    goto :goto_236

    :cond_2a1
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    :goto_2a4
    invoke-virtual/range {v35 .. v35}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v10, v0, :cond_51f

    move-object/from16 v0, v35

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lm6/g;->R:Ljava/util/regex/Pattern;

    invoke-static {v4, v5, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v7, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    new-instance v12, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v12}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v14, ":"

    invoke-static {v5, v14, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v12, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v6, v12, Lcom/google/android/exoplayer2/Format$b;->b:Ljava/lang/String;

    iput-object v15, v12, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    sget-object v14, Lm6/g;->V:Ljava/util/regex/Pattern;

    invoke-static {v4, v14}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v14

    sget-object v0, Lm6/g;->W:Ljava/util/regex/Pattern;

    invoke-static {v4, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v0

    if-eqz v0, :cond_2dd

    or-int/lit8 v14, v14, 0x2

    :cond_2dd
    sget-object v0, Lm6/g;->U:Ljava/util/regex/Pattern;

    invoke-static {v4, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v0

    if-eqz v0, :cond_2e7

    or-int/lit8 v14, v14, 0x4

    :cond_2e7
    iput v14, v12, Lcom/google/android/exoplayer2/Format$b;->d:I

    sget-object v0, Lm6/g;->S:Ljava/util/regex/Pattern;

    const/4 v14, 0x0

    invoke-static {v4, v0, v14, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_2fa

    move-object/from16 p0, v3

    const/4 v14, 0x0

    goto :goto_331

    :cond_2fa
    sget v14, Ld7/j0;->a:I

    const-string v14, ","

    move-object/from16 p0, v3

    const/4 v3, -0x1

    invoke-virtual {v0, v14, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const-string v14, "public.accessibility.describes-video"

    invoke-static {v0, v14}, Ld7/j0;->m([Ljava/lang/Object;Ljava/lang/Comparable;)Z

    move-result v14

    if-eqz v14, :cond_310

    const/16 v14, 0x200

    goto :goto_311

    :cond_310
    const/4 v14, 0x0

    :goto_311
    const-string v3, "public.accessibility.transcribes-spoken-dialog"

    invoke-static {v0, v3}, Ld7/j0;->m([Ljava/lang/Object;Ljava/lang/Comparable;)Z

    move-result v3

    if-eqz v3, :cond_31b

    or-int/lit16 v14, v14, 0x1000

    :cond_31b
    const-string v3, "public.accessibility.describes-music-and-sound"

    invoke-static {v0, v3}, Ld7/j0;->m([Ljava/lang/Object;Ljava/lang/Comparable;)Z

    move-result v3

    if-eqz v3, :cond_326

    or-int/lit16 v3, v14, 0x400

    move v14, v3

    :cond_326
    const-string v3, "public.easy-to-read"

    invoke-static {v0, v3}, Ld7/j0;->m([Ljava/lang/Object;Ljava/lang/Comparable;)Z

    move-result v0

    if-eqz v0, :cond_331

    or-int/lit16 v0, v14, 0x2000

    move v14, v0

    :cond_331
    :goto_331
    iput v14, v12, Lcom/google/android/exoplayer2/Format$b;->e:I

    sget-object v0, Lm6/g;->P:Ljava/util/regex/Pattern;

    const/4 v14, 0x0

    invoke-static {v4, v0, v14, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    invoke-static {v4, v9, v14, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_344

    const/4 v0, 0x0

    goto :goto_348

    :cond_344
    invoke-static {v1, v0}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_348
    new-instance v3, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v14, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v14, v5, v6, v1}, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    move-object/from16 v22, v7

    const/4 v1, 0x1

    new-array v7, v1, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/16 v16, 0x0

    aput-object v14, v7, v16

    invoke-direct {v3, v7}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    sget-object v1, Lm6/g;->N:Ljava/util/regex/Pattern;

    invoke-static {v4, v1, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v14, 0x2

    sparse-switch v7, :sswitch_data_540

    :goto_36b
    const/4 v1, -0x1

    goto :goto_398

    :sswitch_36d
    const-string v7, "VIDEO"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_376

    goto :goto_36b

    :cond_376
    const/4 v1, 0x3

    goto :goto_398

    :sswitch_378
    const-string v7, "AUDIO"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_381

    goto :goto_36b

    :cond_381
    const/4 v1, 0x2

    goto :goto_398

    :sswitch_383
    const-string v7, "CLOSED-CAPTIONS"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38c

    goto :goto_36b

    :cond_38c
    const/4 v1, 0x1

    goto :goto_398

    :sswitch_38e
    const-string v7, "SUBTITLES"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_397

    goto :goto_36b

    :cond_397
    const/4 v1, 0x0

    :goto_398
    packed-switch v1, :pswitch_data_552

    :goto_39b
    move-object/from16 v6, v32

    move-object/from16 v7, v33

    const/16 v16, 0x0

    goto/16 :goto_47a

    :pswitch_3a3
    const/4 v1, 0x0

    :goto_3a4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_3bc

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/d$b;

    iget-object v7, v4, Lm6/d$b;->c:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b9

    goto :goto_3bd

    :cond_3b9
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a4

    :cond_3bc
    const/4 v4, 0x0

    :goto_3bd
    if-eqz v4, :cond_3db

    iget-object v1, v4, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v4, v1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    invoke-static {v14, v4}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    invoke-static {v4}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget v4, v1, Lcom/google/android/exoplayer2/Format;->q:I

    iput v4, v12, Lcom/google/android/exoplayer2/Format$b;->p:I

    iget v4, v1, Lcom/google/android/exoplayer2/Format;->r:I

    iput v4, v12, Lcom/google/android/exoplayer2/Format$b;->q:I

    iget v1, v1, Lcom/google/android/exoplayer2/Format;->s:F

    iput v1, v12, Lcom/google/android/exoplayer2/Format$b;->r:F

    :cond_3db
    if-nez v0, :cond_3de

    goto :goto_39b

    :cond_3de
    iput-object v3, v12, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v1, Lm6/d$a;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v12}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-direct {v1, v0, v3, v6}, Lm6/d$a;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;)V

    move-object/from16 v7, v34

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_39b

    :pswitch_3f0
    move-object/from16 v7, v34

    const/4 v1, 0x0

    :goto_3f3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v1, v14, :cond_40d

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lm6/d$b;

    move/from16 v23, v1

    iget-object v1, v14, Lm6/d$b;->d:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40a

    goto :goto_40e

    :cond_40a
    add-int/lit8 v1, v23, 0x1

    goto :goto_3f3

    :cond_40d
    const/4 v14, 0x0

    :goto_40e
    if-eqz v14, :cond_420

    iget-object v1, v14, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-static {v5, v1}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_421

    :cond_420
    const/4 v1, 0x0

    :goto_421
    sget-object v5, Lm6/g;->i:Ljava/util/regex/Pattern;

    move-object/from16 v34, v7

    const/4 v7, 0x0

    invoke-static {v4, v5, v7, v11}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_456

    sget v5, Ld7/j0;->a:I

    const-string v5, "/"

    const/4 v7, 0x2

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    const/16 v16, 0x0

    aget-object v5, v5, v16

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v12, Lcom/google/android/exoplayer2/Format$b;->x:I

    const-string v5, "audio/eac3"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_458

    const-string v5, "/JOC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_458

    const-string v1, "ec+3"

    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    const-string v1, "audio/eac3-joc"

    goto :goto_458

    :cond_456
    const/16 v16, 0x0

    :cond_458
    :goto_458
    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    if-eqz v0, :cond_46e

    iput-object v3, v12, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v1, Lm6/d$a;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v12}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-direct {v1, v0, v3, v6}, Lm6/d$a;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;)V

    move-object/from16 v7, v33

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_478

    :cond_46e
    move-object/from16 v7, v33

    if-eqz v14, :cond_478

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v12}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object v8, v0

    :cond_478
    :goto_478
    move-object/from16 v6, v32

    :goto_47a
    const/16 v20, 0x1

    goto/16 :goto_511

    :pswitch_47e
    move-object/from16 v7, v33

    const/16 v16, 0x0

    sget-object v0, Lm6/g;->T:Ljava/util/regex/Pattern;

    invoke-static {v4, v0, v11}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49c

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "application/cea-608"

    goto :goto_4a7

    :cond_49c
    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "application/cea-708"

    :goto_4a7
    if-nez v13, :cond_4ae

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    :cond_4ae
    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v0, v12, Lcom/google/android/exoplayer2/Format$b;->C:I

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v12}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_478

    :pswitch_4bb
    move-object/from16 v7, v33

    const/16 v16, 0x0

    const/16 v20, 0x1

    const/4 v1, 0x0

    :goto_4c2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_4da

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/d$b;

    iget-object v14, v4, Lm6/d$b;->e:Ljava/lang/String;

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4d7

    goto :goto_4db

    :cond_4d7
    add-int/lit8 v1, v1, 0x1

    goto :goto_4c2

    :cond_4da
    const/4 v4, 0x0

    :goto_4db
    if-eqz v4, :cond_4ed

    iget-object v1, v4, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-static {v4, v1}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4ee

    :cond_4ed
    const/4 v1, 0x0

    :goto_4ee
    if-nez v1, :cond_4f2

    const-string v1, "text/vtt"

    :cond_4f2
    iput-object v1, v12, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v3, v12, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz v0, :cond_508

    new-instance v1, Lm6/d$a;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v12}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-direct {v1, v0, v3, v6}, Lm6/d$a;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;)V

    move-object/from16 v6, v32

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_511

    :cond_508
    move-object/from16 v6, v32

    const-string v0, "HlsPlaylistParser"

    const-string v1, "EXT-X-MEDIA tag with missing mandatory URI attribute: skipping"

    invoke-static {v0, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_511
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, p0

    move-object/from16 v1, p1

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v7, v22

    goto/16 :goto_2a4

    :cond_51f
    move-object/from16 p0, v3

    move-object/from16 v6, v32

    move-object/from16 v7, v33

    if-eqz v18, :cond_529

    sget-object v13, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_529
    move-object v9, v13

    new-instance v0, Lm6/d;

    move-object/from16 v3, p0

    move-object/from16 v1, p1

    move-object v5, v7

    move-object/from16 v7, v17

    move-object/from16 v2, v21

    move-object/from16 v12, v30

    move/from16 v10, v31

    move-object/from16 v4, v34

    invoke-direct/range {v0 .. v12}, Lm6/d;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/google/android/exoplayer2/Format;Ljava/util/List;ZLjava/util/Map;Ljava/util/List;)V

    return-object v0

    nop

    :sswitch_data_540
    .sparse-switch
        -0x392db8c5 -> :sswitch_38e
        -0x13dc6572 -> :sswitch_383
        0x3bba3b6 -> :sswitch_378
        0x4de1c5b -> :sswitch_36d
    .end sparse-switch

    :pswitch_data_552
    .packed-switch 0x0
        :pswitch_4bb
        :pswitch_47e
        :pswitch_3f0
        :pswitch_3a3
    .end packed-switch
.end method

.method public static g(Lm6/d;Lm6/e;Lm6/g$b;Ljava/lang/String;)Lm6/e;
    .registers 113
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-boolean v0, v1, Lm6/f;->c:Z

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Lm6/e$e;

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v17, 0x0

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v12, 0x0

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v9 .. v17}, Lm6/e$e;-><init>(JZJJZ)V

    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10}, Ljava/util/TreeMap;-><init>()V

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v18, 0x0

    const-string v14, ""

    const/4 v15, 0x0

    move/from16 v23, v0

    move-object/from16 v71, v14

    move-wide/from16 v43, v16

    move-wide/from16 v45, v43

    move-wide/from16 v47, v45

    move-wide/from16 v74, v47

    move-wide/from16 v16, v18

    move-wide/from16 v27, v16

    move-wide/from16 v51, v27

    move-wide/from16 v55, v51

    move-wide/from16 v59, v55

    move-wide/from16 v65, v59

    move-wide/from16 v69, v65

    move-wide/from16 v72, v69

    move-wide/from16 v76, v72

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const/16 v37, 0x0

    const/16 v42, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const-wide/16 v53, -0x1

    const-wide/16 v63, -0x1

    const/16 v67, 0x0

    const/16 v68, 0x0

    :cond_8b
    :goto_8b
    invoke-virtual/range {p2 .. p2}, Lm6/g$b;->a()Z

    move-result v0

    if-eqz v0, :cond_888

    invoke-virtual/range {p2 .. p2}, Lm6/g$b;->b()Ljava/lang/String;

    move-result-object v13

    const-string v0, "#EXT"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a0

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a0
    const-string v0, "#EXT-X-PLAYLIST-TYPE"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c5

    sget-object v0, Lm6/g;->q:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    const-string v13, "VOD"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b9

    const/16 v42, 0x1

    goto :goto_8b

    :cond_b9
    const-string v13, "EVENT"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    const/4 v0, 0x2

    const/16 v42, 0x2

    goto :goto_8b

    :cond_c5
    const-string v0, "#EXT-X-I-FRAMES-ONLY"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d0

    const/16 v67, 0x1

    goto :goto_8b

    :cond_d0
    const-string v0, "#EXT-X-START"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-wide v30, 0x412e848000000000L    # 1000000.0

    if-eqz v0, :cond_fd

    sget-object v0, Lm6/g;->D:Ljava/util/regex/Pattern;

    move-object/from16 v78, v8

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v34

    move-object/from16 v79, v9

    mul-double v8, v34, v30

    double-to-long v8, v8

    sget-object v0, Lm6/g;->Z:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v22

    move-wide/from16 v43, v8

    :goto_f8
    move-object/from16 v8, v78

    move-object/from16 v9, v79

    goto :goto_8b

    :cond_fd
    move-object/from16 v78, v8

    move-object/from16 v79, v9

    const-string v0, "#EXT-X-SERVER-CONTROL"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_153

    sget-object v0, Lm6/g;->r:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->i(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v8

    const-wide/high16 v34, -0x3c20000000000000L    # -9.223372036854776E18

    cmpl-double v0, v8, v34

    if-nez v0, :cond_118

    move-wide/from16 v80, v74

    goto :goto_11d

    :cond_118
    mul-double v8, v8, v30

    double-to-long v8, v8

    move-wide/from16 v80, v8

    :goto_11d
    sget-object v0, Lm6/g;->s:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v82

    sget-object v0, Lm6/g;->u:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->i(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v8

    cmpl-double v0, v8, v34

    if-nez v0, :cond_130

    move-wide/from16 v83, v74

    goto :goto_135

    :cond_130
    mul-double v8, v8, v30

    double-to-long v8, v8

    move-wide/from16 v83, v8

    :goto_135
    sget-object v0, Lm6/g;->v:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->i(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v8

    cmpl-double v0, v8, v34

    if-nez v0, :cond_142

    move-wide/from16 v85, v74

    goto :goto_147

    :cond_142
    mul-double v8, v8, v30

    double-to-long v8, v8

    move-wide/from16 v85, v8

    :goto_147
    sget-object v0, Lm6/g;->w:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v87

    new-instance v79, Lm6/e$e;

    invoke-direct/range {v79 .. v87}, Lm6/e$e;-><init>(JZJJZ)V

    goto :goto_f8

    :cond_153
    const-string v0, "#EXT-X-PART-INF"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16d

    sget-object v0, Lm6/g;->o:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    mul-double v8, v8, v30

    double-to-long v8, v8

    move-wide/from16 v47, v8

    goto :goto_f8

    :cond_16d
    const-string v0, "#EXT-X-MAP"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sget-object v8, Lm6/g;->F:Ljava/util/regex/Pattern;

    const-string v9, "@"

    move/from16 v25, v0

    sget-object v0, Lm6/g;->L:Ljava/util/regex/Pattern;

    if-eqz v25, :cond_1d1

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v25, v12

    const/4 v12, 0x0

    invoke-static {v13, v8, v12, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a1

    sget v8, Ld7/j0;->a:I

    const/4 v8, -0x1

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v8, v0, v21

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v53

    array-length v8, v0

    const/4 v9, 0x1

    if-le v8, v9, :cond_1a1

    aget-object v0, v0, v9

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v59

    :cond_1a1
    move-wide/from16 v34, v53

    cmp-long v0, v34, v63

    if-nez v0, :cond_1a9

    move-wide/from16 v59, v76

    :cond_1a9
    if-eqz v33, :cond_1b6

    if-eqz v37, :cond_1ae

    goto :goto_1b6

    :cond_1ae
    const-string v0, "The encryption IV attribute must be present when an initialization segment is encrypted with METHOD=AES-128."

    const/4 v12, 0x0

    invoke-static {v12, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_1b6
    :goto_1b6
    new-instance v30, Lm6/e$c;

    move-object/from16 v36, v33

    move-wide/from16 v32, v59

    invoke-direct/range {v30 .. v37}, Lm6/e$c;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v33, v36

    move-object/from16 v12, v37

    if-eqz v0, :cond_1c7

    add-long v59, v59, v34

    :cond_1c7
    move-object/from16 v37, v12

    move-object/from16 v12, v25

    move-object/from16 v24, v30

    move-wide/from16 v53, v63

    goto/16 :goto_f8

    :cond_1d1
    move-object/from16 v25, v12

    move-object/from16 v80, v37

    const-string v12, "#EXT-X-TARGETDURATION"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    move-object/from16 v81, v11

    move/from16 v34, v12

    const-wide/32 v11, 0xf4240

    if-eqz v34, :cond_1ff

    sget-object v0, Lm6/g;->m:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v8, v0

    mul-long v45, v8, v11

    :goto_1f3
    move-object/from16 v12, v25

    :goto_1f5
    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    goto/16 :goto_8b

    :cond_1ff
    const-string v11, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_22c

    :try_start_207
    sget-object v0, Lm6/g;->x:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_213
    .catch Lc5/c1; {:try_start_207 .. :try_end_213} :catch_216

    :goto_213
    move-wide/from16 v55, v8

    goto :goto_226

    :catch_216
    move-exception v0

    const/16 v8, 0x16

    :try_start_219
    invoke-virtual {v13, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_225
    .catch Ljava/lang/NumberFormatException; {:try_start_219 .. :try_end_225} :catch_22b

    goto :goto_213

    :goto_226
    move-object/from16 v12, v25

    move-wide/from16 v16, v55

    goto :goto_1f5

    :catch_22b
    throw v0

    :cond_22c
    const-string v11, "#EXT-X-VERSION"

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_241

    sget-object v0, Lm6/g;->p:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v18

    goto :goto_1f3

    :cond_241
    const-string v11, "#EXT-X-DEFINE"

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_284

    sget-object v0, Lm6/g;->b0:Ljava/util/regex/Pattern;

    const/4 v12, 0x0

    invoke-static {v13, v0, v12, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_260

    iget-object v8, v1, Lm6/d;->l:Ljava/util/Map;

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_26f

    invoke-virtual {v3, v0, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26f

    :cond_260
    sget-object v0, Lm6/g;->Q:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sget-object v8, Lm6/g;->a0:Ljava/util/regex/Pattern;

    invoke-static {v13, v8, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v0, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26f
    :goto_26f
    move-object/from16 v8, v24

    move-object/from16 v12, v25

    move-wide/from16 v30, v27

    move-object/from16 v34, v33

    move-wide/from16 v38, v53

    move/from16 v40, v68

    move-object/from16 v27, v71

    move-object/from16 v1, v81

    const/4 v13, 0x1

    move-object/from16 v81, v10

    goto/16 :goto_86d

    :cond_284
    const-string v11, "#EXTINF"

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2d4

    :try_start_28c
    sget-object v0, Lm6/g;->y:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/math/BigDecimal;

    invoke-direct {v8, v0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/math/BigDecimal;

    const-wide/32 v11, 0xf4240

    invoke-direct {v0, v11, v12}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-virtual {v8, v0}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v8
    :try_end_2a9
    .catch Lc5/c1; {:try_start_28c .. :try_end_2a9} :catch_2ac

    :goto_2a9
    move-wide/from16 v69, v8

    goto :goto_2cb

    :catch_2ac
    move-exception v0

    :try_start_2ad
    sget-object v8, Lm6/g;->z:Ljava/util/regex/Pattern;

    sget-object v9, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v8, v9}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/math/BigDecimal;

    invoke-direct {v9, v8}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    new-instance v8, Ljava/math/BigDecimal;

    const-wide/32 v11, 0xf4240

    invoke-direct {v8, v11, v12}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-virtual {v9, v8}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v8

    invoke-virtual {v8}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v8
    :try_end_2ca
    .catch Ljava/lang/Exception; {:try_start_2ad .. :try_end_2ca} :catch_2d3

    goto :goto_2a9

    :goto_2cb
    sget-object v0, Lm6/g;->A:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v14, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v71

    goto/16 :goto_1f3

    :catch_2d3
    throw v0

    :cond_2d4
    const-string v11, "#EXT-X-SKIP"

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    const-wide/16 v34, 0x1

    if-eqz v11, :cond_40e

    sget-object v0, Lm6/g;->t:Ljava/util/regex/Pattern;

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v8}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-eqz v2, :cond_2f4

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2f4

    const/4 v8, 0x1

    goto :goto_2f5

    :cond_2f4
    const/4 v8, 0x0

    :goto_2f5
    invoke-static {v8}, Ld7/a;->d(Z)V

    sget v8, Ld7/j0;->a:I

    iget-wide v8, v2, Lm6/e;->k:J

    iget-object v11, v2, Lm6/e;->r:Lq9/r;

    sub-long v8, v16, v8

    long-to-int v9, v8

    add-int/2addr v0, v9

    if-ltz v9, :cond_408

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v8

    if-gt v0, v8, :cond_408

    move-object/from16 v12, v25

    move-wide/from16 v89, v65

    move-object/from16 v37, v80

    :goto_310
    if-ge v9, v0, :cond_3fc

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lm6/e$c;

    iget-wide v12, v2, Lm6/e;->k:J

    cmp-long v24, v16, v12

    if-eqz v24, :cond_3bb

    iget v12, v2, Lm6/e;->j:I

    sub-int v12, v12, v50

    iget v13, v8, Lm6/e$d;->d:I

    add-int v96, v12, v13

    iget-object v12, v8, Lm6/e$c;->m:Lq9/r;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move/from16 v30, v0

    move-wide/from16 v97, v89

    const/4 v0, 0x0

    :goto_332
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_385

    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/e$a;

    new-instance v91, Lm6/e$a;

    move/from16 v24, v0

    iget-object v0, v1, Lm6/e$d;->a:Ljava/lang/String;

    move-object/from16 v92, v0

    iget-object v0, v1, Lm6/e$d;->b:Lm6/e$c;

    move-object/from16 v31, v11

    move-object/from16 v25, v12

    iget-wide v11, v1, Lm6/e$d;->c:J

    move-object/from16 v93, v0

    iget-object v0, v1, Lm6/e$d;->f:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v99, v0

    iget-object v0, v1, Lm6/e$d;->g:Ljava/lang/String;

    move-object/from16 v100, v0

    iget-object v0, v1, Lm6/e$d;->h:Ljava/lang/String;

    move-wide/from16 v94, v11

    iget-wide v11, v1, Lm6/e$d;->i:J

    move-wide/from16 v102, v11

    iget-wide v11, v1, Lm6/e$d;->j:J

    move-object/from16 v101, v0

    iget-boolean v0, v1, Lm6/e$d;->k:Z

    move/from16 v106, v0

    iget-boolean v0, v1, Lm6/e$a;->l:Z

    move/from16 v107, v0

    iget-boolean v0, v1, Lm6/e$a;->m:Z

    move/from16 v108, v0

    move-wide/from16 v104, v11

    invoke-direct/range {v91 .. v108}, Lm6/e$a;-><init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object/from16 v0, v91

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v0, v1, Lm6/e$d;->c:J

    add-long v97, v97, v0

    add-int/lit8 v0, v24, 0x1

    move-object/from16 v12, v25

    move-object/from16 v11, v31

    goto :goto_332

    :cond_385
    move-object/from16 v31, v11

    new-instance v82, Lm6/e$c;

    iget-object v0, v8, Lm6/e$d;->a:Ljava/lang/String;

    iget-object v1, v8, Lm6/e$d;->b:Lm6/e$c;

    iget-object v11, v8, Lm6/e$c;->l:Ljava/lang/String;

    move-object/from16 v83, v0

    move-object/from16 v84, v1

    iget-wide v0, v8, Lm6/e$d;->c:J

    iget-object v12, v8, Lm6/e$d;->f:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-wide/from16 v86, v0

    iget-object v0, v8, Lm6/e$d;->g:Ljava/lang/String;

    iget-object v1, v8, Lm6/e$d;->h:Ljava/lang/String;

    move-object/from16 v92, v0

    move-object/from16 v93, v1

    iget-wide v0, v8, Lm6/e$d;->i:J

    move-wide/from16 v94, v0

    iget-wide v0, v8, Lm6/e$d;->j:J

    iget-boolean v8, v8, Lm6/e$d;->k:Z

    move/from16 v98, v8

    move-object/from16 v85, v11

    move-object/from16 v91, v12

    move-object/from16 v99, v13

    move/from16 v88, v96

    move-wide/from16 v96, v0

    invoke-direct/range {v82 .. v99}, Lm6/e$c;-><init>(Ljava/lang/String;Lm6/e$c;Ljava/lang/String;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    move-object/from16 v8, v82

    goto :goto_3bf

    :cond_3bb
    move/from16 v30, v0

    move-object/from16 v31, v11

    :goto_3bf
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v0, v8, Lm6/e$d;->c:J

    iget-object v11, v8, Lm6/e$d;->h:Ljava/lang/String;

    add-long v89, v89, v0

    iget-wide v0, v8, Lm6/e$d;->j:J

    cmp-long v12, v0, v63

    if-eqz v12, :cond_3d2

    iget-wide v12, v8, Lm6/e$d;->i:J

    add-long v59, v12, v0

    :cond_3d2
    iget v0, v8, Lm6/e$d;->d:I

    iget-object v1, v8, Lm6/e$d;->b:Lm6/e$c;

    iget-object v12, v8, Lm6/e$d;->f:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iget-object v8, v8, Lm6/e$d;->g:Ljava/lang/String;

    if-eqz v11, :cond_3e6

    invoke-static/range {v55 .. v56}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_3e8

    :cond_3e6
    move-object/from16 v37, v11

    :cond_3e8
    add-long v55, v55, v34

    add-int/lit8 v9, v9, 0x1

    move/from16 v29, v0

    move-object/from16 v24, v1

    move-object/from16 v33, v8

    move/from16 v0, v30

    move-object/from16 v11, v31

    move-wide/from16 v27, v89

    move-object/from16 v1, p0

    goto/16 :goto_310

    :cond_3fc
    move-object/from16 v1, p0

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v11, v81

    move-wide/from16 v65, v89

    goto/16 :goto_8b

    :cond_408
    new-instance v0, Lm6/g$a;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_40e
    const-string v1, "#EXT-X-KEY"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4d0

    sget-object v1, Lm6/g;->I:Ljava/util/regex/Pattern;

    invoke-static {v13, v1, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    sget-object v8, Lm6/g;->J:Ljava/util/regex/Pattern;

    const-string v9, "identity"

    invoke-static {v13, v8, v9, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "NONE"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_438

    invoke-virtual {v10}, Ljava/util/TreeMap;->clear()V

    move-object/from16 v11, v81

    const/4 v12, 0x0

    const/16 v33, 0x0

    const/16 v37, 0x0

    goto/16 :goto_4c6

    :cond_438
    sget-object v11, Lm6/g;->M:Ljava/util/regex/Pattern;

    const/4 v12, 0x0

    invoke-static {v13, v11, v12, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_464

    const-string v8, "AES-128"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45b

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v33, v0

    move-object/from16 v37, v11

    move-object/from16 v12, v25

    move-object/from16 v11, v81

    goto/16 :goto_4c6

    :cond_45b
    move-object/from16 v37, v11

    move-object/from16 v12, v25

    move-object/from16 v11, v81

    const/16 v33, 0x0

    goto :goto_4c6

    :cond_464
    if-nez v81, :cond_47d

    const-string v0, "SAMPLE-AES-CENC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47a

    const-string v0, "SAMPLE-AES-CTR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_477

    goto :goto_47a

    :cond_477
    const-string v0, "cbcs"

    goto :goto_47f

    :cond_47a
    :goto_47a
    const-string v0, "cenc"

    goto :goto_47f

    :cond_47d
    move-object/from16 v0, v81

    :goto_47f
    invoke-static {v13, v8, v3}, Lm6/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4c1

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {v10, v8, v12}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v9, 0x1

    :goto_494
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v9, v12, :cond_4ba

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "_clearkey_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {v10, v12, v13}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_494

    :cond_4ba
    move-object/from16 v37, v11

    const/4 v12, 0x0

    :goto_4bd
    const/16 v33, 0x0

    move-object v11, v0

    goto :goto_4c6

    :cond_4c1
    move-object/from16 v37, v11

    move-object/from16 v12, v25

    goto :goto_4bd

    :goto_4c6
    move-object/from16 v1, p0

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    :goto_4cc
    const/16 v21, 0x0

    goto/16 :goto_8b

    :cond_4d0
    const-string v1, "#EXT-X-BYTERANGE"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_506

    sget-object v0, Lm6/g;->E:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sget v1, Ld7/j0;->a:I

    const/4 v8, -0x1

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/16 v21, 0x0

    aget-object v1, v0, v21

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v53

    array-length v1, v0

    const/4 v11, 0x1

    if-le v1, v11, :cond_4f9

    aget-object v0, v0, v11

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    move-wide/from16 v59, v0

    :cond_4f9
    :goto_4f9
    move-object/from16 v1, p0

    move-object/from16 v12, v25

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    goto :goto_4cc

    :cond_506
    const/4 v11, 0x1

    const-string v1, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v12, 0x3a

    if-eqz v1, :cond_530

    invoke-virtual {v13, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/2addr v0, v11

    invoke-virtual {v13, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v50

    move-object/from16 v1, p0

    move-object/from16 v12, v25

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    const/16 v21, 0x0

    const/16 v49, 0x1

    goto/16 :goto_8b

    :cond_530
    const-string v1, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53b

    add-int/lit8 v29, v29, 0x1

    goto :goto_4f9

    :cond_53b
    const-string v1, "#EXT-X-PROGRAM-DATE-TIME"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_55e

    cmp-long v0, v51, v76

    if-nez v0, :cond_26f

    invoke-virtual {v13, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/16 v20, 0x1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v13, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lc5/f;->b(J)J

    move-result-wide v0

    sub-long v51, v0, v65

    goto :goto_4f9

    :cond_55e
    const-string v1, "#EXT-X-GAP"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_578

    move-object/from16 v1, p0

    move-object/from16 v12, v25

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    const/16 v21, 0x0

    const/16 v68, 0x1

    goto/16 :goto_8b

    :cond_578
    const-string v1, "#EXT-X-INDEPENDENT-SEGMENTS"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_592

    move-object/from16 v1, p0

    move-object/from16 v12, v25

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    const/16 v21, 0x0

    const/16 v23, 0x1

    goto/16 :goto_8b

    :cond_592
    const-string v1, "#EXT-X-ENDLIST"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5aa

    move-object/from16 v1, p0

    move-object/from16 v12, v25

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v11, v81

    const/16 v19, 0x1

    goto/16 :goto_4cc

    :cond_5aa
    const-string v1, "#EXT-X-RENDITION-REPORT"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_601

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    int-to-long v8, v1

    add-long v8, v16, v8

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    int-to-long v11, v1

    sub-long/2addr v8, v11

    sget-object v1, Lm6/g;->B:Ljava/util/regex/Pattern;

    invoke-static {v13, v1, v8, v9}, Lm6/g;->k(Ljava/lang/String;Ljava/util/regex/Pattern;J)J

    move-result-wide v8

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5d4

    invoke-static {v5}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/e$c;

    iget-object v1, v1, Lm6/e$c;->m:Lq9/r;

    goto :goto_5d5

    :cond_5d4
    move-object v1, v6

    :goto_5d5
    cmp-long v11, v47, v74

    if-eqz v11, :cond_5e2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v20, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_5e3

    :cond_5e2
    const/4 v1, -0x1

    :goto_5e3
    sget-object v11, Lm6/g;->C:Ljava/util/regex/Pattern;

    invoke-static {v13, v11, v1}, Lm6/g;->j(Ljava/lang/String;Ljava/util/regex/Pattern;I)I

    move-result v1

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v11, p3

    invoke-static {v11, v0}, Ld7/h0;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v12, Lm6/e$b;

    invoke-direct {v12, v1, v8, v9}, Lm6/e$b;-><init>(IJ)V

    invoke-virtual {v7, v0, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_26f

    :cond_601
    move-object/from16 v11, p3

    const-string v1, "#EXT-X-PRELOAD-HINT"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6af

    if-eqz v15, :cond_60f

    goto/16 :goto_26f

    :cond_60f
    sget-object v1, Lm6/g;->O:Ljava/util/regex/Pattern;

    invoke-static {v13, v1, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "PART"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61f

    goto/16 :goto_26f

    :cond_61f
    move-object/from16 v12, v25

    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v25

    sget-object v0, Lm6/g;->G:Ljava/util/regex/Pattern;

    move-wide/from16 v8, v63

    invoke-static {v13, v0, v8, v9}, Lm6/g;->k(Ljava/lang/String;Ljava/util/regex/Pattern;J)J

    move-result-wide v0

    move-wide/from16 v30, v0

    sget-object v0, Lm6/g;->H:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v8, v9}, Lm6/g;->k(Ljava/lang/String;Ljava/util/regex/Pattern;J)J

    move-result-wide v37

    if-nez v33, :cond_63a

    const/16 v34, 0x0

    goto :goto_645

    :cond_63a
    if-eqz v80, :cond_63f

    move-object/from16 v34, v80

    goto :goto_645

    :cond_63f
    invoke-static/range {v55 .. v56}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v34, v0

    :goto_645
    if-nez v12, :cond_672

    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_672

    invoke-virtual {v10}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v9, 0x0

    new-array v1, v9, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    new-instance v12, Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v1, v81

    const/4 v9, 0x1

    invoke-direct {v12, v1, v9, v0}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    if-nez v26, :cond_66d

    invoke-static {v1, v0}, Lm6/g;->d(Ljava/lang/String;[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v0

    move-object/from16 v32, v12

    :goto_66a
    const-wide/16 v63, -0x1

    goto :goto_675

    :cond_66d
    :goto_66d
    move-object/from16 v32, v12

    move-object/from16 v0, v26

    goto :goto_66a

    :cond_672
    move-object/from16 v1, v81

    goto :goto_66d

    :goto_675
    cmp-long v8, v30, v63

    if-eqz v8, :cond_67d

    cmp-long v9, v37, v63

    if-eqz v9, :cond_69c

    :cond_67d
    move-object/from16 v26, v24

    new-instance v24, Lm6/e$a;

    if-eqz v8, :cond_686

    move-wide/from16 v35, v30

    goto :goto_688

    :cond_686
    move-wide/from16 v35, v76

    :goto_688
    const/16 v40, 0x0

    const/16 v41, 0x1

    move-wide/from16 v30, v27

    const-wide/16 v27, 0x0

    const/16 v39, 0x0

    invoke-direct/range {v24 .. v41}, Lm6/e$a;-><init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object/from16 v8, v24

    move-object/from16 v24, v26

    move-wide/from16 v27, v30

    move-object v15, v8

    :cond_69c
    move-object/from16 v26, v0

    move-object v11, v1

    move-object/from16 v12, v32

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    const/16 v21, 0x0

    const-wide/16 v63, -0x1

    :goto_6ab
    move-object/from16 v1, p0

    goto/16 :goto_8b

    :cond_6af
    move-object/from16 v12, v25

    move-object/from16 v1, v81

    const-string v2, "#EXT-X-PART"

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_78b

    if-nez v33, :cond_6c0

    const/16 v34, 0x0

    goto :goto_6cb

    :cond_6c0
    if-eqz v80, :cond_6c5

    move-object/from16 v34, v80

    goto :goto_6cb

    :cond_6c5
    invoke-static/range {v55 .. v56}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v34, v37

    :goto_6cb
    invoke-static {v13, v0, v3}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v25

    sget-object v0, Lm6/g;->n:Ljava/util/regex/Pattern;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-static {v13, v0, v2}, Lm6/g;->m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v35

    move-object v2, v10

    mul-double v10, v35, v30

    double-to-long v10, v10

    sget-object v0, Lm6/g;->X:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v0

    if-eqz v23, :cond_6f0

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v30

    if-eqz v30, :cond_6f0

    const/16 v30, 0x1

    goto :goto_6f2

    :cond_6f0
    const/16 v30, 0x0

    :goto_6f2
    or-int v40, v0, v30

    sget-object v0, Lm6/g;->Y:Ljava/util/regex/Pattern;

    invoke-static {v13, v0}, Lm6/g;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v39

    move-object/from16 v81, v2

    const/4 v2, 0x0

    invoke-static {v13, v8, v2, v3}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_721

    sget v8, Ld7/j0;->a:I

    const/4 v8, -0x1

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/16 v21, 0x0

    aget-object v8, v0, v21

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    array-length v13, v0

    const/4 v2, 0x1

    if-le v13, v2, :cond_71c

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v72

    :cond_71c
    move-wide/from16 v37, v8

    :goto_71e
    const-wide/16 v63, -0x1

    goto :goto_724

    :cond_721
    const-wide/16 v37, -0x1

    goto :goto_71e

    :goto_724
    cmp-long v0, v37, v63

    if-nez v0, :cond_72b

    move-wide/from16 v35, v76

    goto :goto_72d

    :cond_72b
    move-wide/from16 v35, v72

    :goto_72d
    if-nez v12, :cond_753

    invoke-virtual/range {v81 .. v81}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_753

    invoke-virtual/range {v81 .. v81}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v2

    const/4 v9, 0x0

    new-array v8, v9, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {v2, v8}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    new-instance v12, Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v9, 0x1

    invoke-direct {v12, v1, v9, v2}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    if-nez v26, :cond_753

    invoke-static {v1, v2}, Lm6/g;->d(Ljava/lang/String;[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v2

    move-object/from16 v32, v12

    :goto_750
    move-object/from16 v26, v24

    goto :goto_758

    :cond_753
    move-object/from16 v32, v12

    move-object/from16 v2, v26

    goto :goto_750

    :goto_758
    new-instance v24, Lm6/e$a;

    const/16 v41, 0x0

    move-wide/from16 v30, v27

    move-wide/from16 v27, v10

    invoke-direct/range {v24 .. v41}, Lm6/e$a;-><init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object/from16 v9, v24

    move-object/from16 v8, v26

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-long v27, v30, v27

    if-eqz v0, :cond_770

    add-long v35, v35, v37

    :cond_770
    move-wide/from16 v72, v35

    move-object v11, v1

    move-object/from16 v26, v2

    move-object/from16 v24, v8

    move-object/from16 v12, v32

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v10, v81

    const/16 v21, 0x0

    const-wide/16 v63, -0x1

    :goto_785
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto/16 :goto_8b

    :cond_78b
    move-object/from16 v81, v10

    move-object/from16 v8, v24

    move-wide/from16 v30, v27

    const-string v0, "#"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_862

    if-nez v33, :cond_79e

    const/16 v37, 0x0

    goto :goto_7a7

    :cond_79e
    if-eqz v80, :cond_7a3

    move-object/from16 v37, v80

    goto :goto_7a7

    :cond_7a3
    invoke-static/range {v55 .. v56}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v37

    :goto_7a7
    add-long v9, v55, v34

    invoke-static {v13, v3}, Lm6/g;->n(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/e$c;

    const-wide/16 v63, -0x1

    cmp-long v11, v53, v63

    if-nez v11, :cond_7be

    move-object/from16 v24, v2

    move-wide/from16 v59, v76

    goto :goto_7d8

    :cond_7be
    if-eqz v67, :cond_7d6

    if-nez v8, :cond_7d6

    if-nez v2, :cond_7d6

    new-instance v55, Lm6/e$c;

    const/16 v61, 0x0

    const/16 v62, 0x0

    const-wide/16 v57, 0x0

    move-object/from16 v56, v0

    invoke-direct/range {v55 .. v62}, Lm6/e$c;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v55

    invoke-virtual {v4, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7d6
    move-object/from16 v24, v2

    :goto_7d8
    if-nez v12, :cond_801

    invoke-virtual/range {v81 .. v81}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_801

    invoke-virtual/range {v81 .. v81}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v2

    const/4 v13, 0x0

    new-array v12, v13, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {v2, v12}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    new-instance v12, Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v13, 0x1

    invoke-direct {v12, v1, v13, v2}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    if-nez v26, :cond_7fc

    invoke-static {v1, v2}, Lm6/g;->d(Ljava/lang/String;[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v2

    move-object/from16 v20, v24

    goto :goto_803

    :cond_7fc
    :goto_7fc
    move-object/from16 v20, v24

    move-object/from16 v2, v26

    goto :goto_803

    :cond_801
    const/4 v13, 0x1

    goto :goto_7fc

    :goto_803
    new-instance v24, Lm6/e$c;

    if-eqz v8, :cond_822

    move-object/from16 v26, v8

    :goto_809
    move-object/from16 v25, v0

    move-object/from16 v41, v6

    move/from16 v30, v29

    move-object/from16 v34, v33

    move-object/from16 v35, v37

    move-wide/from16 v38, v53

    move-wide/from16 v36, v59

    move-wide/from16 v31, v65

    move/from16 v40, v68

    move-wide/from16 v28, v69

    move-object/from16 v27, v71

    move-object/from16 v33, v12

    goto :goto_825

    :cond_822
    move-object/from16 v26, v20

    goto :goto_809

    :goto_825
    invoke-direct/range {v24 .. v41}, Lm6/e$c;-><init>(Ljava/lang/String;Lm6/e$c;Ljava/lang/String;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    move-object/from16 v0, v24

    move-wide/from16 v69, v28

    move/from16 v29, v30

    move-wide/from16 v65, v31

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-long v27, v65, v69

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v11, :cond_83f

    add-long v59, v36, v38

    goto :goto_841

    :cond_83f
    move-wide/from16 v59, v36

    :goto_841
    move-object v11, v1

    move-object/from16 v26, v2

    move-object/from16 v24, v8

    move-wide/from16 v55, v9

    move-object/from16 v71, v14

    move-wide/from16 v65, v27

    move-object/from16 v12, v33

    move-object/from16 v33, v34

    move-wide/from16 v53, v63

    move-wide/from16 v69, v76

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v10, v81

    const/16 v21, 0x0

    const/16 v68, 0x0

    goto/16 :goto_785

    :cond_862
    move-object/from16 v34, v33

    move-wide/from16 v38, v53

    move/from16 v40, v68

    move-object/from16 v27, v71

    const/4 v13, 0x1

    const-wide/16 v63, -0x1

    :goto_86d
    move-object/from16 v2, p1

    move-object v11, v1

    move-object/from16 v24, v8

    move-object/from16 v71, v27

    move-wide/from16 v27, v30

    move-object/from16 v33, v34

    move-wide/from16 v53, v38

    move/from16 v68, v40

    move-object/from16 v8, v78

    move-object/from16 v9, v79

    move-object/from16 v37, v80

    move-object/from16 v10, v81

    const/16 v21, 0x0

    goto/16 :goto_6ab

    :cond_888
    move-object/from16 v78, v8

    move-object/from16 v79, v9

    const/4 v13, 0x1

    if-eqz v15, :cond_892

    invoke-interface {v6, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_892
    move-object/from16 v27, v5

    new-instance v5, Lm6/e;

    cmp-long v0, v51, v76

    if-eqz v0, :cond_8b9

    const/16 v25, 0x1

    :goto_89c
    move-object/from16 v28, v6

    move-object/from16 v30, v7

    move/from16 v24, v19

    move/from16 v11, v22

    move/from16 v6, v42

    move-wide/from16 v9, v43

    move-wide/from16 v19, v45

    move-wide/from16 v21, v47

    move/from16 v14, v49

    move/from16 v15, v50

    move-wide/from16 v12, v51

    move-object/from16 v8, v78

    move-object/from16 v29, v79

    move-object/from16 v7, p3

    goto :goto_8bc

    :cond_8b9
    const/16 v25, 0x0

    goto :goto_89c

    :goto_8bc
    invoke-direct/range {v5 .. v30}, Lm6/e;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/List;Ljava/util/List;Lm6/e$e;Ljava/util/Map;)V

    return-object v5
.end method

.method public static h(Ljava/lang/String;Ljava/util/regex/Pattern;)Z
    .registers 2

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "YES"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static i(Ljava/lang/String;Ljava/util/regex/Pattern;)D
    .registers 2

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    return-wide p0

    :cond_17
    const-wide/high16 p0, -0x3c20000000000000L    # -9.223372036854776E18

    return-wide p0
.end method

.method public static j(Ljava/lang/String;Ljava/util/regex/Pattern;I)I
    .registers 3

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_17
    return p2
.end method

.method public static k(Ljava/lang/String;Ljava/util/regex/Pattern;J)J
    .registers 4

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0

    :cond_17
    return-wide p2
.end method

.method public static l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_12
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_20

    if-nez p2, :cond_1b

    goto :goto_20

    :cond_1b
    invoke-static {p2, p3}, Lm6/g;->n(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_20
    :goto_20
    return-object p2
.end method

.method public static m(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lm6/g;->l(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8

    return-object p2

    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Couldn\'t match "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " in "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method

.method public static n(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    sget-object v0, Lm6/g;->c0:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    :cond_b
    :goto_b
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    goto :goto_b

    :cond_2a
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance p2, Ljava/util/ArrayDeque;

    invoke-direct {p2}, Ljava/util/ArrayDeque;-><init>()V

    :try_start_f
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    const/16 v2, 0xef

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_2e

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    const/16 v2, 0xbb

    if-ne v1, v2, :cond_6e

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    const/16 v2, 0xbf

    if-eq v1, v2, :cond_2a

    goto :goto_6e

    :cond_2a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    :cond_2e
    :goto_2e
    if-eq v1, v3, :cond_3b

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    goto :goto_2e

    :cond_3b
    const/4 v2, 0x0

    :goto_3c
    const/4 v5, 0x7

    if-ge v2, v5, :cond_4f

    const-string v5, "#EXTM3U"

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v1, v5, :cond_48

    goto :goto_6e

    :cond_48
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_4f
    :goto_4f
    const/16 v2, 0xd

    const/16 v5, 0xa

    if-eq v1, v3, :cond_67

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v6

    if-eqz v6, :cond_67

    sget v6, Ld7/j0;->a:I

    if-eq v1, v5, :cond_67

    if-ne v1, v2, :cond_62

    goto :goto_67

    :cond_62
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    goto :goto_4f

    :cond_67
    :goto_67
    sget v6, Ld7/j0;->a:I

    if-eq v1, v5, :cond_8c

    if-ne v1, v2, :cond_6e

    goto :goto_8c

    :cond_6e
    :goto_6e
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/io/BufferedReader;->mark(I)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    move-result p1

    invoke-virtual {v0}, Ljava/io/BufferedReader;->reset()V

    if-ne p1, v3, :cond_85

    const-string p1, "Manifest playlist is empty."

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :catchall_82
    move-exception p1

    goto/16 :goto_132

    :cond_85
    const-string p1, "Input does not start with the #EXTM3U header."

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_8c
    :goto_8c
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_116

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9d

    goto :goto_8c

    :cond_9d
    const-string v2, "#EXT-X-STREAM-INF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b9

    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    new-instance v1, Lm6/g$b;

    invoke-direct {v1, p2, v0}, Lm6/g$b;-><init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lm6/g;->f(Lm6/g$b;Ljava/lang/String;)Lm6/d;

    move-result-object p1
    :try_end_b5
    .catchall {:try_start_f .. :try_end_b5} :catchall_82

    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    return-object p1

    :cond_b9
    :try_start_b9
    const-string v2, "#EXT-X-TARGETDURATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXTINF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-KEY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-BYTERANGE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "#EXT-X-ENDLIST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_fa

    goto :goto_fe

    :cond_fa
    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    :cond_fe
    :goto_fe
    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lm6/g;->a:Lm6/d;

    iget-object v2, p0, Lm6/g;->b:Lm6/e;

    new-instance v3, Lm6/g$b;

    invoke-direct {v3, p2, v0}, Lm6/g$b;-><init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, v3, p1}, Lm6/g;->g(Lm6/d;Lm6/e;Lm6/g$b;Ljava/lang/String;)Lm6/e;

    move-result-object p1
    :try_end_112
    .catchall {:try_start_b9 .. :try_end_112} :catchall_82

    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    return-object p1

    :cond_116
    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to parse the playlist, could not identify any tags."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "\n"

    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :goto_132
    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    throw p1
.end method

###### Class m6.g.a (m6.g$a)
.class public final Lm6/g$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

###### Class m6.g.b (m6.g$b)
.class public final Lm6/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/io/BufferedReader;

.field public final b:Ljava/util/ArrayDeque;

.field public c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/g$b;->b:Ljava/util/ArrayDeque;

    iput-object p2, p0, Lm6/g$b;->a:Ljava/io/BufferedReader;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "next"
        }
        result = true
    .end annotation

    iget-object v0, p0, Lm6/g$b;->c:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    goto :goto_30

    :cond_6
    iget-object v0, p0, Lm6/g$b;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lm6/g$b;->c:Ljava/lang/String;

    return v1

    :cond_1a
    iget-object v0, p0, Lm6/g$b;->a:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lm6/g$b;->c:Ljava/lang/String;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lm6/g$b;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    :goto_30
    return v1

    :cond_31
    const/4 v0, 0x0

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lm6/g$b;->a()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lm6/g$b;->c:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lm6/g$b;->c:Ljava/lang/String;

    return-object v0

    :cond_c
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
