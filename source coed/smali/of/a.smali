###### Class of.a (of.a)
.class public final Lof/a;
.super Ljava/io/InputStream;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final synthetic l:I


# instance fields
.field public final a:Ljava/io/DataInputStream;

.field public final b:Lof/a$a;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:[B

.field public i:I

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(Ljava/io/DataInputStream;)V
    .registers 4

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lof/a;->d:I

    const/4 v1, 0x4

    iput v1, p0, Lof/a;->e:I

    iput v0, p0, Lof/a;->f:I

    iput v0, p0, Lof/a;->g:I

    const/high16 v1, 0x10000

    new-array v1, v1, [B

    iput-object v1, p0, Lof/a;->h:[B

    iput v0, p0, Lof/a;->i:I

    iput v0, p0, Lof/a;->j:I

    iput-object p1, p0, Lof/a;->a:Ljava/io/DataInputStream;

    sget-object p1, Lof/a$a;->a:Lof/a$a;

    iput-object p1, p0, Lof/a;->b:Lof/a$a;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lof/a;->h(I)V

    iget-object v2, p0, Lof/a;->h:[B

    iget v3, p0, Lof/a;->j:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lof/a;->j:I

    int-to-byte v4, v0

    aput-byte v4, v2, v3

    iget v2, p0, Lof/a;->f:I

    sub-int/2addr v2, v1

    iput v2, p0, Lof/a;->f:I

    iget v2, p0, Lof/a;->d:I

    add-int/2addr v2, v1

    iput v2, p0, Lof/a;->d:I

    return v0
.end method

.method public final b()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lof/a;->f:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p0, Lof/a;->f:I

    invoke-virtual {p0}, Lof/a;->m()I

    move-result v0

    return v0
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public final d()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lof/a;->h(I)V

    iget-object v3, p0, Lof/a;->h:[B

    iget v4, p0, Lof/a;->j:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lof/a;->j:I

    int-to-byte v6, v1

    aput-byte v6, v3, v4

    add-int/2addr v4, v2

    iput v4, p0, Lof/a;->j:I

    int-to-byte v4, v0

    aput-byte v4, v3, v5

    iget v3, p0, Lof/a;->f:I

    sub-int/2addr v3, v2

    iput v3, p0, Lof/a;->f:I

    iget v3, p0, Lof/a;->d:I

    add-int/2addr v3, v2

    iput v3, p0, Lof/a;->d:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method public final h(I)V
    .registers 6

    iget v0, p0, Lof/a;->j:I

    add-int/2addr v0, p1

    iget-object p1, p0, Lof/a;->h:[B

    array-length v1, p1

    if-le v0, v1, :cond_1a

    array-length p1, p1

    int-to-double v0, p1

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double v0, v0, v2

    double-to-int p1, v0

    new-array p1, p1, [B

    iget-object v0, p0, Lof/a;->h:[B

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p1, p0, Lof/a;->h:[B

    :cond_1a
    return-void
.end method

.method public final i()Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lof/a;->i:I

    iput v0, p0, Lof/a;->j:I

    iget v1, p0, Lof/a;->f:I

    const/4 v2, -0x1

    iget-object v3, p0, Lof/a;->a:Ljava/io/DataInputStream;

    const/4 v4, 0x1

    if-eqz v1, :cond_140

    if-ltz v1, :cond_12b

    invoke-virtual {p0}, Lof/a;->a()I

    move-result v1

    const/16 v5, 0x90

    if-eq v1, v5, :cond_120

    const/16 v5, 0xc3

    if-eq v1, v5, :cond_118

    const/16 v5, 0xfe

    const/4 v6, 0x4

    if-eq v1, v5, :cond_111

    const/16 v5, 0xff

    if-eq v1, v5, :cond_120

    const/16 v5, 0x8

    const/4 v7, 0x2

    packed-switch v1, :pswitch_data_178

    packed-switch v1, :pswitch_data_18c

    packed-switch v1, :pswitch_data_198

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Type "

    const-string v3, " is not supported! "

    invoke-static {v1, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lof/a;->d:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_47
    invoke-virtual {p0}, Lof/a;->b()I

    iget v8, p0, Lof/a;->k:I

    if-ne v8, v5, :cond_51

    invoke-virtual {p0}, Lof/a;->b()I

    :cond_51
    invoke-virtual {p0}, Lof/a;->b()I

    invoke-virtual {p0}, Lof/a;->b()I

    move-result v8

    const/16 v9, 0x23

    if-ne v1, v9, :cond_62

    invoke-virtual {p0}, Lof/a;->a()I

    move-result v1

    int-to-long v9, v1

    goto :goto_74

    :cond_62
    invoke-virtual {p0}, Lof/a;->b()I

    move-result v1

    int-to-long v9, v1

    iget v1, p0, Lof/a;->k:I

    if-ne v1, v5, :cond_74

    const/16 v1, 0x20

    shl-long/2addr v9, v1

    invoke-virtual {p0}, Lof/a;->b()I

    move-result v1

    int-to-long v11, v1

    or-long/2addr v9, v11

    :cond_74
    :goto_74
    long-to-int v1, v9

    packed-switch v1, :pswitch_data_1a8

    const/4 v6, 0x0

    goto :goto_80

    :pswitch_7a
    const/16 v6, 0x8

    goto :goto_80

    :pswitch_7d
    const/4 v6, 0x2

    goto :goto_80

    :pswitch_7f
    const/4 v6, 0x1

    :goto_80
    :pswitch_80
    if-nez v6, :cond_84

    const/4 v1, 0x1

    goto :goto_85

    :cond_84
    const/4 v1, 0x0

    :goto_85
    if-eqz v1, :cond_89

    iget v6, p0, Lof/a;->k:I

    :cond_89
    mul-int v6, v6, v8

    if-eqz v1, :cond_8f

    :cond_8d
    move v0, v6

    goto :goto_b5

    :cond_8f
    iget-object v1, p0, Lof/a;->b:Lof/a$a;

    sget-object v5, Lof/a$a;->a:Lof/a$a;

    if-ne v1, v5, :cond_af

    iget-boolean v1, p0, Lof/a;->c:Z

    if-nez v1, :cond_b5

    move v1, v6

    :goto_9a
    if-lez v1, :cond_b5

    invoke-virtual {v3, v1}, Ljava/io/DataInputStream;->skipBytes(I)I

    move-result v5

    if-eq v5, v2, :cond_a9

    iget v7, p0, Lof/a;->d:I

    add-int/2addr v7, v5

    iput v7, p0, Lof/a;->d:I

    sub-int/2addr v1, v5

    goto :goto_9a

    :cond_a9
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_af
    iget-boolean v1, p0, Lof/a;->c:Z

    if-eqz v1, :cond_8d

    iput v6, p0, Lof/a;->g:I

    :cond_b5
    :goto_b5
    iget v1, p0, Lof/a;->f:I

    sub-int/2addr v1, v6

    iput v1, p0, Lof/a;->f:I

    goto :goto_125

    :pswitch_bb
    iget v1, p0, Lof/a;->k:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v6

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    invoke-virtual {p0}, Lof/a;->b()I

    move-result v1

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    goto :goto_125

    :pswitch_cb
    iget v1, p0, Lof/a;->k:I

    mul-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v5

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    invoke-virtual {p0}, Lof/a;->d()I

    move-result v1

    const/4 v2, 0x0

    :goto_d8
    if-ge v2, v1, :cond_e3

    invoke-virtual {p0, v7}, Lof/a;->p(I)V

    invoke-virtual {p0}, Lof/a;->q()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d8

    :cond_e3
    invoke-virtual {p0}, Lof/a;->d()I

    move-result v1

    const/4 v2, 0x0

    :goto_e8
    if-ge v2, v1, :cond_f5

    iget v3, p0, Lof/a;->k:I

    invoke-virtual {p0, v3}, Lof/a;->p(I)V

    invoke-virtual {p0}, Lof/a;->q()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e8

    :cond_f5
    invoke-virtual {p0}, Lof/a;->d()I

    move-result v1

    iget v2, p0, Lof/a;->k:I

    add-int/2addr v2, v4

    mul-int v2, v2, v1

    invoke-virtual {p0, v2}, Lof/a;->p(I)V

    goto :goto_125

    :pswitch_102
    iget v1, p0, Lof/a;->k:I

    add-int/2addr v1, v5

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    goto :goto_125

    :pswitch_109
    iget v1, p0, Lof/a;->k:I

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    goto :goto_125

    :cond_111
    :pswitch_111
    iget v1, p0, Lof/a;->k:I

    add-int/2addr v1, v6

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    goto :goto_125

    :cond_118
    iget v1, p0, Lof/a;->k:I

    add-int/lit8 v1, v1, 0x9

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    goto :goto_125

    :cond_120
    :pswitch_120
    iget v1, p0, Lof/a;->k:I

    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    :goto_125
    iget v1, p0, Lof/a;->d:I

    add-int/2addr v1, v0

    iput v1, p0, Lof/a;->e:I

    return v4

    :cond_12b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Heap parsing reached "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lof/a;->f:I

    const-string v3, " heap length"

    invoke-static {v1, v2, v3}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_140
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ne v1, v2, :cond_147

    return v0

    :cond_147
    invoke-virtual {p0, v4}, Lof/a;->h(I)V

    iget-object v0, p0, Lof/a;->h:[B

    iget v2, p0, Lof/a;->j:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lof/a;->j:I

    int-to-byte v3, v1

    aput-byte v3, v0, v2

    iget v0, p0, Lof/a;->d:I

    add-int/2addr v0, v4

    iput v0, p0, Lof/a;->d:I

    invoke-virtual {p0}, Lof/a;->m()I

    invoke-virtual {p0}, Lof/a;->m()I

    move-result v0

    const/16 v2, 0xc

    if-eq v1, v2, :cond_170

    const/16 v2, 0x1c

    if-ne v1, v2, :cond_16a

    goto :goto_170

    :cond_16a
    iget v1, p0, Lof/a;->d:I

    add-int/2addr v1, v0

    iput v1, p0, Lof/a;->e:I

    return v4

    :cond_170
    :goto_170
    iget v1, p0, Lof/a;->d:I

    iput v1, p0, Lof/a;->e:I

    iput v0, p0, Lof/a;->f:I

    return v4

    nop

    :pswitch_data_178
    .packed-switch 0x1
        :pswitch_109
        :pswitch_102
        :pswitch_102
        :pswitch_111
        :pswitch_120
        :pswitch_111
        :pswitch_120
        :pswitch_102
    .end packed-switch

    :pswitch_data_18c
    .packed-switch 0x20
        :pswitch_cb
        :pswitch_bb
        :pswitch_47
        :pswitch_47
    .end packed-switch

    :pswitch_data_198
    .packed-switch 0x89
        :pswitch_120
        :pswitch_120
        :pswitch_120
        :pswitch_120
        :pswitch_120
        :pswitch_102
    .end packed-switch

    :pswitch_data_1a8
    .packed-switch 0x4
        :pswitch_7f
        :pswitch_7d
        :pswitch_80
        :pswitch_7a
        :pswitch_7f
        :pswitch_7d
        :pswitch_80
        :pswitch_7a
    .end packed-switch
.end method

.method public final k(I[BI)I
    .registers 6

    iget v0, p0, Lof/a;->j:I

    iget v1, p0, Lof/a;->i:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v0, p0, Lof/a;->h:[B

    iget v1, p0, Lof/a;->i:I

    invoke-static {v0, v1, p2, p1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lof/a;->i:I

    add-int/2addr p1, p3

    iput p1, p0, Lof/a;->i:I

    return p3
.end method

.method public final l()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    const/16 v2, 0x43

    if-ne v1, v2, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    iput-boolean v1, p0, Lof/a;->c:Z

    iget-object v1, p0, Lof/a;->b:Lof/a$a;

    sget-object v3, Lof/a$a;->a:Lof/a$a;

    if-ne v1, v3, :cond_20

    iget-object v1, p0, Lof/a;->h:[B

    iget v3, p0, Lof/a;->j:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lof/a;->j:I

    aput-byte v2, v1, v3

    goto :goto_2c

    :cond_20
    iget-object v1, p0, Lof/a;->h:[B

    iget v2, p0, Lof/a;->j:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lof/a;->j:I

    const/16 v3, 0x4a

    aput-byte v3, v1, v2

    :cond_2c
    :goto_2c
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    iget-object v2, p0, Lof/a;->h:[B

    iget v3, p0, Lof/a;->j:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lof/a;->j:I

    aput-byte v1, v2, v3

    if-nez v1, :cond_2c

    invoke-virtual {p0}, Lof/a;->m()I

    move-result v1

    iput v1, p0, Lof/a;->k:I

    iget-object v1, p0, Lof/a;->h:[B

    iget v2, p0, Lof/a;->j:I

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    iget v0, p0, Lof/a;->j:I

    add-int/2addr v0, v3

    iput v0, p0, Lof/a;->j:I

    iput v0, p0, Lof/a;->d:I

    iput v0, p0, Lof/a;->e:I

    return-void
.end method

.method public final m()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lof/a;->h(I)V

    iget-object v1, p0, Lof/a;->h:[B

    iget v2, p0, Lof/a;->j:I

    iget-object v3, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v3, v1, v2, v0}, Ljava/io/DataInputStream;->readFully([BII)V

    iget-object v1, p0, Lof/a;->h:[B

    iget v2, p0, Lof/a;->j:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lof/a;->j:I

    aget-byte v4, v1, v2

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v2, 0x2

    iput v5, p0, Lof/a;->j:I

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v6, v2, 0x3

    iput v6, p0, Lof/a;->j:I

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v2, v0

    iput v2, p0, Lof/a;->j:I

    aget-byte v1, v1, v6

    and-int/lit16 v1, v1, 0xff

    iget v2, p0, Lof/a;->d:I

    add-int/2addr v2, v0

    iput v2, p0, Lof/a;->d:I

    shl-int/lit8 v0, v4, 0x18

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v0, v2

    shl-int/lit8 v2, v5, 0x8

    or-int/2addr v0, v2

    or-int/2addr v0, v1

    return v0
.end method

.method public final p(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lof/a;->h(I)V

    iget-object v0, p0, Lof/a;->h:[B

    iget v1, p0, Lof/a;->j:I

    iget-object v2, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v2, v0, v1, p1}, Ljava/io/DataInputStream;->readFully([BII)V

    iget v0, p0, Lof/a;->j:I

    add-int/2addr v0, p1

    iput v0, p0, Lof/a;->j:I

    iget v0, p0, Lof/a;->d:I

    add-int/2addr v0, p1

    iput v0, p0, Lof/a;->d:I

    iget v0, p0, Lof/a;->f:I

    sub-int/2addr v0, p1

    iput v0, p0, Lof/a;->f:I

    return-void
.end method

.method public final q()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lof/a;->a()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3e

    const/16 v2, 0x46

    if-eq v0, v2, :cond_3c

    const/16 v2, 0x4c

    if-eq v0, v2, :cond_3e

    const/16 v2, 0x53

    if-eq v0, v2, :cond_40

    const/16 v2, 0x49

    if-eq v0, v2, :cond_3c

    const/16 v2, 0x4a

    if-eq v0, v2, :cond_39

    const/16 v2, 0x5a

    if-eq v0, v2, :cond_37

    const/16 v2, 0x5b

    if-eq v0, v2, :cond_3e

    packed-switch v0, :pswitch_data_44

    packed-switch v0, :pswitch_data_58

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Signature type "

    const-string v3, " is not supported"

    invoke-static {v0, v2, v3}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_37
    :pswitch_37
    const/4 v1, 0x1

    goto :goto_40

    :cond_39
    :pswitch_39
    const/16 v1, 0x8

    goto :goto_40

    :cond_3c
    :pswitch_3c
    const/4 v1, 0x4

    goto :goto_40

    :cond_3e
    iget v1, p0, Lof/a;->k:I

    :cond_40
    :goto_40
    :pswitch_40
    invoke-virtual {p0, v1}, Lof/a;->p(I)V

    return-void

    :pswitch_data_44
    .packed-switch 0x4
        :pswitch_37
        :pswitch_40
        :pswitch_3c
        :pswitch_39
        :pswitch_37
        :pswitch_40
        :pswitch_3c
        :pswitch_39
    .end packed-switch

    :pswitch_data_58
    .packed-switch 0x42
        :pswitch_37
        :pswitch_40
        :pswitch_39
    .end packed-switch
.end method

.method public final read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lof/a;->d:I

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lof/a;->l()V

    iget-object v0, p0, Lof/a;->h:[B

    iget v1, p0, Lof/a;->i:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lof/a;->i:I

    aget-byte v0, v0, v1

    return v0

    :cond_12
    iget v1, p0, Lof/a;->j:I

    iget v2, p0, Lof/a;->i:I

    if-le v1, v2, :cond_21

    iget-object v0, p0, Lof/a;->h:[B

    add-int/lit8 v1, v2, 0x1

    iput v1, p0, Lof/a;->i:I

    aget-byte v0, v0, v2

    return v0

    :cond_21
    iget v1, p0, Lof/a;->g:I

    if-lez v1, :cond_2b

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lof/a;->g:I

    const/4 v0, -0x2

    return v0

    :cond_2b
    iget v1, p0, Lof/a;->e:I

    const/4 v2, -0x1

    if-le v1, v0, :cond_3f

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eq v0, v2, :cond_3e

    iget v1, p0, Lof/a;->d:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lof/a;->d:I

    :cond_3e
    return v0

    :cond_3f
    invoke-virtual {p0}, Lof/a;->i()Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lof/a;->h:[B

    iget v1, p0, Lof/a;->i:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lof/a;->i:I

    aget-byte v0, v0, v1

    return v0

    :cond_50
    return v2
.end method

.method public final read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lof/a;->d:I

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lof/a;->l()V

    invoke-virtual {p0, p2, p1, p3}, Lof/a;->k(I[BI)I

    move-result p1

    return p1

    :cond_c
    iget v1, p0, Lof/a;->j:I

    iget v2, p0, Lof/a;->i:I

    if-le v1, v2, :cond_17

    invoke-virtual {p0, p2, p1, p3}, Lof/a;->k(I[BI)I

    move-result p1

    return p1

    :cond_17
    iget v1, p0, Lof/a;->g:I

    if-lez v1, :cond_2b

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    add-int v0, p2, p3

    const/4 v1, -0x2

    invoke-static {p1, p2, v0, v1}, Ljava/util/Arrays;->fill([BIIB)V

    iget p1, p0, Lof/a;->g:I

    sub-int/2addr p1, p3

    iput p1, p0, Lof/a;->g:I

    return p3

    :cond_2b
    iget v1, p0, Lof/a;->e:I

    const/4 v2, -0x1

    if-le v1, v0, :cond_43

    sub-int/2addr v1, v0

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v0, p0, Lof/a;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/DataInputStream;->read([BII)I

    move-result p1

    if-eq p1, v2, :cond_42

    iget p2, p0, Lof/a;->d:I

    add-int/2addr p2, p1

    iput p2, p0, Lof/a;->d:I

    :cond_42
    return p1

    :cond_43
    invoke-virtual {p0}, Lof/a;->i()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p0, p2, p1, p3}, Lof/a;->k(I[BI)I

    move-result p1

    return p1

    :cond_4e
    return v2
.end method

###### Class of.a.EnumC0294a (of.a$a)
.class public final enum Lof/a$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lof/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lof/a$a;

.field public static final synthetic b:[Lof/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lof/a$a;

    const-string v1, "INFLATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lof/a$a;

    const-string v3, "DEFLATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lof/a$a;->a:Lof/a$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lof/a$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lof/a$a;->b:[Lof/a$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lof/a$a;
    .registers 2

    const-class v0, Lof/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lof/a$a;

    return-object p0
.end method

.method public static values()[Lof/a$a;
    .registers 1

    sget-object v0, Lof/a$a;->b:[Lof/a$a;

    invoke-virtual {v0}, [Lof/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lof/a$a;

    return-object v0
.end method
