###### Class l5.p (l5.p)
.class public final Ll5/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:J

.field public final k:Ll5/p$a;

.field public final l:Lcom/google/android/exoplayer2/metadata/Metadata;


# direct methods
.method public constructor <init>(IIIIIIIJLl5/p$a;Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll5/p;->a:I

    iput p2, p0, Ll5/p;->b:I

    iput p3, p0, Ll5/p;->c:I

    iput p4, p0, Ll5/p;->d:I

    iput p5, p0, Ll5/p;->e:I

    invoke-static {p5}, Ll5/p;->e(I)I

    move-result p1

    iput p1, p0, Ll5/p;->f:I

    iput p6, p0, Ll5/p;->g:I

    iput p7, p0, Ll5/p;->h:I

    invoke-static {p7}, Ll5/p;->b(I)I

    move-result p1

    iput p1, p0, Ll5/p;->i:I

    iput-wide p8, p0, Ll5/p;->j:J

    iput-object p10, p0, Ll5/p;->k:Ll5/p$a;

    iput-object p11, p0, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/w;

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Ld7/w;-><init>([BI)V

    mul-int/lit8 p2, p2, 0x8

    invoke-virtual {v0, p2}, Ld7/w;->j(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p2

    iput p2, p0, Ll5/p;->a:I

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    iput p1, p0, Ll5/p;->b:I

    const/16 p1, 0x18

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p2

    iput p2, p0, Ll5/p;->c:I

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    iput p1, p0, Ll5/p;->d:I

    const/16 p1, 0x14

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    iput p1, p0, Ll5/p;->e:I

    invoke-static {p1}, Ll5/p;->e(I)I

    move-result p1

    iput p1, p0, Ll5/p;->f:I

    const/4 p1, 0x3

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ll5/p;->g:I

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ll5/p;->h:I

    invoke-static {p1}, Ll5/p;->b(I)I

    move-result p1

    iput p1, p0, Ll5/p;->i:I

    const/4 p1, 0x4

    invoke-virtual {v0, p1}, Ld7/w;->f(I)I

    move-result p1

    const/16 p2, 0x20

    invoke-virtual {v0, p2}, Ld7/w;->f(I)I

    move-result v0

    sget v1, Ld7/j0;->a:I

    int-to-long v1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    shl-long p1, v1, p2

    int-to-long v0, v0

    and-long/2addr v0, v3

    or-long/2addr p1, v0

    iput-wide p1, p0, Ll5/p;->j:J

    const/4 p1, 0x0

    iput-object p1, p0, Ll5/p;->k:Ll5/p$a;

    iput-object p1, p0, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    return-void
.end method

.method public static a(Ljava/util/List;Ljava/util/List;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/flac/PictureFrame;",
            ">;)",
            "Lcom/google/android/exoplayer2/metadata/Metadata;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_51

    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_48

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget v4, Ld7/j0;->a:I

    const-string v4, "="

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    if-eq v6, v5, :cond_38

    const-string v4, "Failed to parse Vorbis comment: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "FlacStreamMetadata"

    invoke-static {v4, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_45

    :cond_38
    new-instance v3, Lcom/google/android/exoplayer2/metadata/flac/VorbisComment;

    aget-object v5, v4, v1

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-direct {v3, v5, v4}, Lcom/google/android/exoplayer2/metadata/flac/VorbisComment;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_48
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_53

    :goto_51
    const/4 p0, 0x0

    return-object p0

    :cond_53
    new-instance p0, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p0, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public static b(I)I
    .registers 2

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1e

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1c

    const/16 v0, 0x10

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x14

    if-eq p0, v0, :cond_18

    const/16 v0, 0x18

    if-eq p0, v0, :cond_16

    const/4 p0, -0x1

    return p0

    :cond_16
    const/4 p0, 0x6

    return p0

    :cond_18
    const/4 p0, 0x5

    return p0

    :cond_1a
    const/4 p0, 0x4

    return p0

    :cond_1c
    const/4 p0, 0x2

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method public static e(I)I
    .registers 1

    sparse-switch p0, :sswitch_data_20

    const/4 p0, -0x1

    return p0

    :sswitch_5
    const/4 p0, 0x3

    return p0

    :sswitch_7
    const/4 p0, 0x2

    return p0

    :sswitch_9
    const/16 p0, 0xb

    return p0

    :sswitch_c
    const/4 p0, 0x1

    return p0

    :sswitch_e
    const/16 p0, 0xa

    return p0

    :sswitch_11
    const/16 p0, 0x9

    return p0

    :sswitch_14
    const/16 p0, 0x8

    return p0

    :sswitch_17
    const/4 p0, 0x7

    return p0

    :sswitch_19
    const/4 p0, 0x6

    return p0

    :sswitch_1b
    const/4 p0, 0x5

    return p0

    :sswitch_1d
    const/4 p0, 0x4

    return p0

    nop

    :sswitch_data_20
    .sparse-switch
        0x1f40 -> :sswitch_1d
        0x3e80 -> :sswitch_1b
        0x5622 -> :sswitch_19
        0x5dc0 -> :sswitch_17
        0x7d00 -> :sswitch_14
        0xac44 -> :sswitch_11
        0xbb80 -> :sswitch_e
        0x15888 -> :sswitch_c
        0x17700 -> :sswitch_9
        0x2b110 -> :sswitch_7
        0x2ee00 -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public final c()J
    .registers 6

    const-wide/16 v0, 0x0

    iget-wide v2, p0, Ll5/p;->j:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_e

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    :cond_e
    const-wide/32 v0, 0xf4240

    mul-long v2, v2, v0

    iget v0, p0, Ll5/p;->e:I

    int-to-long v0, v0

    div-long/2addr v2, v0

    return-wide v2
.end method

.method public final d([BLcom/google/android/exoplayer2/metadata/Metadata;)Lcom/google/android/exoplayer2/Format;
    .registers 9

    const/4 v0, 0x4

    const/16 v1, -0x80

    aput-byte v1, p1, v0

    iget v0, p0, Ll5/p;->d:I

    if-lez v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, -0x1

    :goto_b
    iget-object v1, p0, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v1, :cond_10

    goto :goto_33

    :cond_10
    if-nez p2, :cond_13

    goto :goto_18

    :cond_13
    iget-object p2, p2, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v2, p2

    if-nez v2, :cond_1a

    :goto_18
    move-object p2, v1

    goto :goto_33

    :cond_1a
    new-instance v2, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v1, v1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    sget v3, Ld7/j0;->a:I

    array-length v3, v1

    array-length v4, p2

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    array-length v1, v1

    array-length v4, p2

    const/4 v5, 0x0

    invoke-static {p2, v5, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v3, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v2, v3}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object p2, v2

    :goto_33
    new-instance v1, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v1}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v2, "audio/flac"

    iput-object v2, v1, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v0, v1, Lcom/google/android/exoplayer2/Format$b;->l:I

    iget v0, p0, Ll5/p;->g:I

    iput v0, v1, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v0, p0, Ll5/p;->e:I

    iput v0, v1, Lcom/google/android/exoplayer2/Format$b;->y:I

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v1, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iput-object p2, v1, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    return-object p1
.end method

###### Class l5.p.a (l5.p$a)
.class public final Ll5/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:[J

.field public final b:[J


# direct methods
.method public constructor <init>([J[J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/p$a;->a:[J

    iput-object p2, p0, Ll5/p$a;->b:[J

    return-void
.end method
