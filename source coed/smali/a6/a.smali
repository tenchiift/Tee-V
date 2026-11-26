###### Class a6.a (a6.a)
.class public final La6/a;
.super Lk7/c;


# direct methods
.method public static s(Ld7/x;)Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;
    .registers 9

    invoke-virtual {p0}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ld7/x;->k()J

    move-result-wide v3

    invoke-virtual {p0}, Ld7/x;->k()J

    move-result-wide v5

    iget-object v0, p0, Ld7/x;->a:[B

    iget v7, p0, Ld7/x;->b:I

    iget p0, p0, Ld7/x;->c:I

    invoke-static {v0, v7, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    new-instance v0, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    invoke-direct/range {v0 .. v7}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;-><init>(Ljava/lang/String;Ljava/lang/String;JJ[B)V

    return-object v0
.end method


# virtual methods
.method public final i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 5

    new-instance p1, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v0, Ld7/x;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p2}, Ljava/nio/Buffer;->limit()I

    move-result p2

    invoke-direct {v0, v1, p2}, Ld7/x;-><init>([BI)V

    invoke-static {v0}, La6/a;->s(Ld7/x;)Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object p1
.end method
