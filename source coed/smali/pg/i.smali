###### Class pg.i (pg.i)
.class public final Lpg/i;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;


# instance fields
.field public final a:Lc7/i;

.field public final b:Ljava/lang/String;

.field public c:[B

.field public d:I

.field public e:Lc7/l;


# direct methods
.method public constructor <init>(Lc7/i;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/i;->a:Lc7/i;

    iput-object p2, p0, Lpg/i;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lpg/i;->c:[B

    if-eqz v0, :cond_7

    sget-object v0, Ldc/v;->a:Ldc/v;

    return-object v0

    :cond_7
    iget-object v0, p0, Lpg/i;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/i;->c:[B

    const/4 v1, 0x0

    iput v1, p0, Lpg/i;->d:I

    iput-object v0, p0, Lpg/i;->e:Lc7/l;

    iget-object v0, p0, Lpg/i;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->close()V

    return-void
.end method

.method public final g(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    const-string v0, "KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\""

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    goto/16 :goto_f3

    :cond_b
    const-string v0, "METHOD=AES-128"

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    goto/16 :goto_f3

    :cond_15
    const-string v0, "#EXTM3U"

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_1f

    goto/16 :goto_f3

    :cond_1f
    :try_start_1f
    iget-object v2, p0, Lpg/i;->b:Ljava/lang/String;

    const-string v3, "-"

    const-string v4, ""

    invoke-static {v2, v3, v4, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3, v3}, Lb5/i;->a(II)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v4, v3, 0x2

    rem-int/lit8 v5, v3, 0x2

    const/4 v6, 0x1

    if-nez v5, :cond_3a

    const/4 v5, 0x0

    goto :goto_3b

    :cond_3a
    const/4 v5, 0x1

    :goto_3b
    add-int/2addr v4, v5

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_42
    if-ltz v4, :cond_5d

    if-ge v4, v3, :cond_5d

    add-int/lit8 v7, v4, 0x2

    if-ltz v7, :cond_4f

    if-le v7, v3, :cond_4d

    goto :goto_4f

    :cond_4d
    move v8, v7

    goto :goto_50

    :cond_4f
    :goto_4f
    move v8, v3

    :goto_50
    invoke-virtual {v2, v4, v8}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v4, v7

    goto :goto_42

    :cond_5d
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_6b
    const/16 v7, 0x10

    if-ge v4, v3, :cond_87

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v4, v4, 0x1

    check-cast v8, Ljava/lang/String;

    invoke-static {v7}, La4/c;->e(I)V

    invoke-static {v8, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v7

    int-to-byte v7, v7

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    :cond_87
    invoke-static {v2}, Ldc/s;->u0(Ljava/util/ArrayList;)[B

    move-result-object v2
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_8b} :catch_f3

    array-length v3, v2

    if-eq v3, v7, :cond_8f

    goto :goto_f3

    :cond_8f
    const/16 v3, 0xa

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    const-string v3, "#EXT-X-STREAM-INF"

    invoke-static {p1, v3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_af

    const-string v3, "#EXT-X-MEDIA"

    invoke-static {p1, v3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_ae

    const-string v3, "#EXTINF"

    invoke-static {p1, v3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_ae

    goto :goto_af

    :cond_ae
    const/4 v6, 0x0

    :cond_af
    :goto_af
    if-eqz v6, :cond_b4

    const-string v3, "EXT-X-SESSION-KEY"

    goto :goto_b6

    :cond_b4
    const-string v3, "EXT-X-KEY"

    :goto_b6
    const-string v4, ":METHOD=SAMPLE-AES,KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\",URI=\"data:text/plain;base64,"

    const-string v5, "\"\n"

    const-string v7, "\n#"

    invoke-static {v7, v3, v4, v2, v5}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v0, v3, v1}, Lxc/l;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    if-nez v6, :cond_f3

    const-string v0, "#EXT-X-DISCONTINUITY"

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_f3

    const-string v0, "#EXT-X-KEY:METHOD=SAMPLE-AES,KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\",URI=\"data:text/plain;base64,"

    const-string v1, "\""

    invoke-static {v0, v2, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lxc/g;

    const-string v2, "#EXT-X-DISCONTINUITY(\r?\n)"

    invoke-direct {v1, v2}, Lxc/g;-><init>(Ljava/lang/String;)V

    new-instance v2, Lch/g;

    const/4 v3, 0x6

    invoke-direct {v2, v0, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, p1, v2}, Lxc/g;->b(Ljava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object p1

    :catch_f3
    :cond_f3
    :goto_f3
    return-object p1
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lpg/i;->c:[B

    if-eqz v0, :cond_10

    iget-object v0, p0, Lpg/i;->e:Lc7/l;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lc7/l;->a:Landroid/net/Uri;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-nez v0, :cond_f

    goto :goto_10

    :cond_f
    return-object v0

    :cond_10
    :goto_10
    iget-object v0, p0, Lpg/i;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 3

    iget-object v0, p0, Lpg/i;->a:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->h(Lc7/c0;)V

    return-void
.end method

.method public final m(Lc7/l;)J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p1, p0, Lpg/i;->e:Lc7/l;

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    const-string v0, ""

    :cond_c
    const-string v1, ".m3u8"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iget-wide v3, p1, Lc7/l;->e:J

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x1

    const/4 v1, 0x0

    cmp-long v9, v3, v5

    if-nez v9, :cond_26

    iget-wide v3, p1, Lc7/l;->f:J

    cmp-long v5, v3, v7

    if-nez v5, :cond_26

    const/4 v3, 0x1

    goto :goto_27

    :cond_26
    const/4 v3, 0x0

    :goto_27
    iget-object v4, p0, Lpg/i;->a:Lc7/i;

    if-eqz v0, :cond_8a

    if-eqz v3, :cond_8a

    invoke-interface {v4, p1}, Lc7/i;->m(Lc7/l;)J

    move-result-wide v5

    cmp-long p1, v5, v7

    if-eqz p1, :cond_3d

    const-wide/32 v7, 0xf00000

    cmp-long p1, v5, v7

    if-lez p1, :cond_3d

    return-wide v5

    :cond_3d
    const/16 p1, 0x2000

    :try_start_3f
    new-array v0, p1, [B

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v5, 0x0

    :cond_47
    :goto_47
    invoke-interface {v4, v0, v1, p1}, Lc7/g;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_64

    add-int/2addr v5, v6

    const/high16 v7, 0xf00000

    if-gt v5, v7, :cond_5c

    invoke-virtual {v3, v0, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/high16 v6, 0x800000

    if-le v5, v6, :cond_47

    const/4 v2, 0x0

    goto :goto_47

    :cond_5c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Manifest exceeds maximum size: 15728640 bytes"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_64
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    if-eqz v2, :cond_7c

    new-instance v0, Ljava/lang/String;

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0, v0}, Lpg/i;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    goto :goto_7c

    :catchall_7a
    move-exception p1

    goto :goto_86

    :cond_7c
    :goto_7c
    iput-object p1, p0, Lpg/i;->c:[B

    iput v1, p0, Lpg/i;->d:I

    array-length p1, p1
    :try_end_81
    .catchall {:try_start_3f .. :try_end_81} :catchall_7a

    int-to-long v0, p1

    invoke-interface {v4}, Lc7/i;->close()V

    return-wide v0

    :goto_86
    invoke-interface {v4}, Lc7/i;->close()V

    throw p1

    :cond_8a
    const/4 v0, 0x0

    iput-object v0, p0, Lpg/i;->c:[B

    invoke-interface {v4, p1}, Lc7/i;->m(Lc7/l;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lpg/i;->c:[B

    if-eqz v0, :cond_1c

    iget v1, p0, Lpg/i;->d:I

    array-length v2, v0

    if-lt v1, v2, :cond_b

    const/4 p1, -0x1

    return p1

    :cond_b
    array-length v2, v0

    sub-int/2addr v2, v1

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget v1, p0, Lpg/i;->d:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lpg/i;->d:I

    add-int/2addr p1, p3

    iput p1, p0, Lpg/i;->d:I

    return p3

    :cond_1c
    iget-object v0, p0, Lpg/i;->a:Lc7/i;

    invoke-interface {v0, p1, p2, p3}, Lc7/g;->read([BII)I

    move-result p1

    return p1
.end method
