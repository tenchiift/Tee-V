###### Class v5.q (v5.q)
.class public final Lv5/q;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ld7/x;

.field public final b:Le5/x$a;

.field public final c:Ljava/lang/String;

.field public d:Ll5/w;

.field public e:Ljava/lang/String;

.field public f:I

.field public g:I

.field public h:Z

.field public i:Z

.field public j:J

.field public k:I

.field public l:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lv5/q;->f:I

    new-instance v1, Ld7/x;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ld7/x;-><init>(I)V

    iput-object v1, p0, Lv5/q;->a:Ld7/x;

    iget-object v1, v1, Ld7/x;->a:[B

    const/4 v2, -0x1

    aput-byte v2, v1, v0

    new-instance v0, Le5/x$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lv5/q;->b:Le5/x$a;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/q;->l:J

    iput-object p1, p0, Lv5/q;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lv5/q;->f:I

    iput v0, p0, Lv5/q;->g:I

    iput-boolean v0, p0, Lv5/q;->i:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/q;->l:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 13

    iget-object v0, p0, Lv5/q;->d:Ll5/w;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    :goto_5
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    if-lez v0, :cond_112

    iget v0, p0, Lv5/q;->f:I

    iget-object v1, p0, Lv5/q;->a:Ld7/x;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_d3

    if-eq v0, v4, :cond_59

    if-ne v0, v3, :cond_53

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    iget v1, p0, Lv5/q;->k:I

    iget v3, p0, Lv5/q;->g:I

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lv5/q;->d:Ll5/w;

    invoke-interface {v1, v0, p1}, Ll5/w;->a(ILd7/x;)V

    iget v1, p0, Lv5/q;->g:I

    add-int/2addr v1, v0

    iput v1, p0, Lv5/q;->g:I

    iget v7, p0, Lv5/q;->k:I

    if-ge v1, v7, :cond_34

    goto :goto_5

    :cond_34
    iget-wide v4, p0, Lv5/q;->l:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v4, v0

    if-eqz v3, :cond_4e

    iget-object v3, p0, Lv5/q;->d:Ll5/w;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v0, p0, Lv5/q;->l:J

    iget-wide v3, p0, Lv5/q;->j:J

    add-long/2addr v0, v3

    iput-wide v0, p0, Lv5/q;->l:J

    :cond_4e
    iput v2, p0, Lv5/q;->g:I

    iput v2, p0, Lv5/q;->f:I

    goto :goto_5

    :cond_53
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_59
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    iget v5, p0, Lv5/q;->g:I

    const/4 v6, 0x4

    rsub-int/lit8 v5, v5, 0x4

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v5, v1, Ld7/x;->a:[B

    iget v7, p0, Lv5/q;->g:I

    invoke-virtual {p1, v7, v5, v0}, Ld7/x;->c(I[BI)V

    iget v5, p0, Lv5/q;->g:I

    add-int/2addr v5, v0

    iput v5, p0, Lv5/q;->g:I

    if-ge v5, v6, :cond_75

    goto :goto_5

    :cond_75
    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v0

    iget-object v5, p0, Lv5/q;->b:Le5/x$a;

    invoke-virtual {v5, v0}, Le5/x$a;->a(I)Z

    move-result v0

    if-nez v0, :cond_8a

    iput v2, p0, Lv5/q;->g:I

    iput v4, p0, Lv5/q;->f:I

    goto/16 :goto_5

    :cond_8a
    iget v0, v5, Le5/x$a;->c:I

    iput v0, p0, Lv5/q;->k:I

    iget-boolean v0, p0, Lv5/q;->h:Z

    if-nez v0, :cond_c7

    iget v0, v5, Le5/x$a;->g:I

    int-to-long v7, v0

    const-wide/32 v9, 0xf4240

    mul-long v7, v7, v9

    iget v0, v5, Le5/x$a;->d:I

    int-to-long v9, v0

    div-long/2addr v7, v9

    iput-wide v7, p0, Lv5/q;->j:J

    new-instance v7, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v7}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v8, p0, Lv5/q;->e:Ljava/lang/String;

    iput-object v8, v7, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iget-object v8, v5, Le5/x$a;->b:Ljava/lang/String;

    iput-object v8, v7, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    const/16 v8, 0x1000

    iput v8, v7, Lcom/google/android/exoplayer2/Format$b;->l:I

    iget v5, v5, Le5/x$a;->e:I

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v0, v7, Lcom/google/android/exoplayer2/Format$b;->y:I

    iget-object v0, p0, Lv5/q;->c:Ljava/lang/String;

    iput-object v0, v7, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v7}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v5, p0, Lv5/q;->d:Ll5/w;

    invoke-interface {v5, v0}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v4, p0, Lv5/q;->h:Z

    :cond_c7
    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    iget-object v0, p0, Lv5/q;->d:Ll5/w;

    invoke-interface {v0, v6, v1}, Ll5/w;->a(ILd7/x;)V

    iput v3, p0, Lv5/q;->f:I

    goto/16 :goto_5

    :cond_d3
    iget-object v0, p1, Ld7/x;->a:[B

    iget v5, p1, Ld7/x;->b:I

    iget v6, p1, Ld7/x;->c:I

    :goto_d9
    if-ge v5, v6, :cond_10d

    aget-byte v7, v0, v5

    and-int/lit16 v8, v7, 0xff

    const/16 v9, 0xff

    if-ne v8, v9, :cond_e5

    const/4 v8, 0x1

    goto :goto_e6

    :cond_e5
    const/4 v8, 0x0

    :goto_e6
    iget-boolean v9, p0, Lv5/q;->i:Z

    if-eqz v9, :cond_f2

    and-int/lit16 v7, v7, 0xe0

    const/16 v9, 0xe0

    if-ne v7, v9, :cond_f2

    const/4 v7, 0x1

    goto :goto_f3

    :cond_f2
    const/4 v7, 0x0

    :goto_f3
    iput-boolean v8, p0, Lv5/q;->i:Z

    if-eqz v7, :cond_10a

    add-int/lit8 v6, v5, 0x1

    invoke-virtual {p1, v6}, Ld7/x;->A(I)V

    iput-boolean v2, p0, Lv5/q;->i:Z

    iget-object v1, v1, Ld7/x;->a:[B

    aget-byte v0, v0, v5

    aput-byte v0, v1, v4

    iput v3, p0, Lv5/q;->g:I

    iput v4, p0, Lv5/q;->f:I

    goto/16 :goto_5

    :cond_10a
    add-int/lit8 v5, v5, 0x1

    goto :goto_d9

    :cond_10d
    invoke-virtual {p1, v6}, Ld7/x;->A(I)V

    goto/16 :goto_5

    :cond_112
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 4

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/q;->e:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget p2, p2, Lv5/d0$c;->d:I

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/q;->d:Ll5/w;

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 6

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_b

    iput-wide p2, p0, Lv5/q;->l:J

    :cond_b
    return-void
.end method
