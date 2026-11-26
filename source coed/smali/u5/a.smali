###### Class u5.a (u5.a)
.class public final Lu5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:Ld7/x;

.field public c:Ll5/w;

.field public d:I

.field public e:I

.field public f:J

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu5/a;->a:Lcom/google/android/exoplayer2/Format;

    new-instance p1, Ld7/x;

    const/16 v0, 0x9

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lu5/a;->b:Ld7/x;

    const/4 p1, 0x0

    iput p1, p0, Lu5/a;->d:I

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 5

    const/4 p1, 0x0

    iput p1, p0, Lu5/a;->d:I

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 5

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lu5/a;->c:Ll5/w;

    iget-object v1, p0, Lu5/a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v0, v1}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    invoke-interface {p1}, Ll5/j;->e()V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lu5/a;->b:Ld7/x;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    iget-object v2, v0, Ld7/x;->a:[B

    check-cast p1, Ll5/e;

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v1, v3}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result p1

    const v0, 0x52434301

    if-ne p1, v0, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    return v3
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p2, p0, Lu5/a;->c:Ll5/w;

    invoke-static {p2}, Ld7/a;->e(Ljava/lang/Object;)V

    :goto_5
    iget p2, p0, Lu5/a;->d:I

    const/4 v0, -0x1

    iget-object v1, p0, Lu5/a;->b:Ld7/x;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p2, :cond_a0

    const/4 v4, 0x2

    if-eq p2, v3, :cond_47

    if-ne p2, v4, :cond_41

    :goto_13
    iget p2, p0, Lu5/a;->g:I

    if-lez p2, :cond_30

    const/4 p2, 0x3

    invoke-virtual {v1, p2}, Ld7/x;->x(I)V

    iget-object v0, v1, Ld7/x;->a:[B

    invoke-interface {p1, v0, v2, p2}, Ll5/i;->readFully([BII)V

    iget-object v0, p0, Lu5/a;->c:Ll5/w;

    invoke-interface {v0, p2, v1}, Ll5/w;->a(ILd7/x;)V

    iget v0, p0, Lu5/a;->h:I

    add-int/2addr v0, p2

    iput v0, p0, Lu5/a;->h:I

    iget p2, p0, Lu5/a;->g:I

    sub-int/2addr p2, v3

    iput p2, p0, Lu5/a;->g:I

    goto :goto_13

    :cond_30
    iget v8, p0, Lu5/a;->h:I

    if-lez v8, :cond_3e

    iget-object v4, p0, Lu5/a;->c:Ll5/w;

    iget-wide v5, p0, Lu5/a;->f:J

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x1

    invoke-interface/range {v4 .. v10}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_3e
    iput v3, p0, Lu5/a;->d:I

    return v2

    :cond_41
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_47
    iget p2, p0, Lu5/a;->e:I

    if-nez p2, :cond_66

    const/4 p2, 0x5

    invoke-virtual {v1, p2}, Ld7/x;->x(I)V

    iget-object v5, v1, Ld7/x;->a:[B

    invoke-interface {p1, v5, v2, p2, v3}, Ll5/i;->e([BIIZ)Z

    move-result p2

    if-nez p2, :cond_58

    goto :goto_75

    :cond_58
    invoke-virtual {v1}, Ld7/x;->r()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    const-wide/16 v7, 0x2d

    div-long/2addr v5, v7

    iput-wide v5, p0, Lu5/a;->f:J

    goto :goto_7e

    :cond_66
    if-ne p2, v3, :cond_8a

    const/16 p2, 0x9

    invoke-virtual {v1, p2}, Ld7/x;->x(I)V

    iget-object v5, v1, Ld7/x;->a:[B

    invoke-interface {p1, v5, v2, p2, v3}, Ll5/i;->e([BIIZ)Z

    move-result p2

    if-nez p2, :cond_78

    :goto_75
    iput v2, p0, Lu5/a;->d:I

    return v0

    :cond_78
    invoke-virtual {v1}, Ld7/x;->k()J

    move-result-wide v5

    iput-wide v5, p0, Lu5/a;->f:J

    :goto_7e
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result p2

    iput p2, p0, Lu5/a;->g:I

    iput v2, p0, Lu5/a;->h:I

    iput v4, p0, Lu5/a;->d:I

    goto/16 :goto_5

    :cond_8a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unsupported version number: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lu5/a;->e:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_a0
    const/16 p2, 0x8

    invoke-virtual {v1, p2}, Ld7/x;->x(I)V

    iget-object v4, v1, Ld7/x;->a:[B

    invoke-interface {p1, v4, v2, p2, v3}, Ll5/i;->e([BIIZ)Z

    move-result p2

    if-eqz p2, :cond_c8

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result p2

    const v0, 0x52434301

    if-ne p2, v0, :cond_c0

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result p2

    iput p2, p0, Lu5/a;->e:I

    iput v3, p0, Lu5/a;->d:I

    goto/16 :goto_5

    :cond_c0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Input not RawCC"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c8
    return v0
.end method

.method public final release()V
    .registers 1

    return-void
.end method
