###### Class v5.o (v5.o)
.class public final Lv5/o;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ld7/x;

.field public b:Ll5/w;

.field public c:Z

.field public d:J

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lv5/o;->a:Ld7/x;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/o;->d:J

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/o;->c:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/o;->d:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 10

    iget-object v0, p0, Lv5/o;->b:Ll5/w;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lv5/o;->c:Z

    if-nez v0, :cond_a

    return-void

    :cond_a
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    iget v1, p0, Lv5/o;->f:I

    const/16 v2, 0xa

    if-ge v1, v2, :cond_5f

    rsub-int/lit8 v1, v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v3, p1, Ld7/x;->a:[B

    iget v4, p1, Ld7/x;->b:I

    iget-object v5, p0, Lv5/o;->a:Ld7/x;

    iget-object v6, v5, Ld7/x;->a:[B

    iget v7, p0, Lv5/o;->f:I

    invoke-static {v3, v4, v6, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Lv5/o;->f:I

    add-int/2addr v3, v1

    if-ne v3, v2, :cond_5f

    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Ld7/x;->A(I)V

    const/16 v3, 0x49

    invoke-virtual {v5}, Ld7/x;->q()I

    move-result v4

    if-ne v3, v4, :cond_55

    const/16 v3, 0x44

    invoke-virtual {v5}, Ld7/x;->q()I

    move-result v4

    if-ne v3, v4, :cond_55

    const/16 v3, 0x33

    invoke-virtual {v5}, Ld7/x;->q()I

    move-result v4

    if-eq v3, v4, :cond_49

    goto :goto_55

    :cond_49
    const/4 v1, 0x3

    invoke-virtual {v5, v1}, Ld7/x;->B(I)V

    invoke-virtual {v5}, Ld7/x;->p()I

    move-result v1

    add-int/2addr v1, v2

    iput v1, p0, Lv5/o;->e:I

    goto :goto_5f

    :cond_55
    :goto_55
    const-string p1, "Id3Reader"

    const-string v0, "Discarding invalid ID3 tag"

    invoke-static {p1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v1, p0, Lv5/o;->c:Z

    return-void

    :cond_5f
    :goto_5f
    iget v1, p0, Lv5/o;->e:I

    iget v2, p0, Lv5/o;->f:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lv5/o;->b:Ll5/w;

    invoke-interface {v1, v0, p1}, Ll5/w;->a(ILd7/x;)V

    iget p1, p0, Lv5/o;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Lv5/o;->f:I

    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x5

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/o;->b:Ll5/w;

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object p2, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object p2, v0, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string p2, "application/id3"

    iput-object p2, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance p2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p2, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final e()V
    .registers 9

    iget-object v0, p0, Lv5/o;->b:Ll5/w;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lv5/o;->c:Z

    if-eqz v0, :cond_28

    iget v5, p0, Lv5/o;->e:I

    if-eqz v5, :cond_28

    iget v0, p0, Lv5/o;->f:I

    if-eq v0, v5, :cond_12

    goto :goto_28

    :cond_12
    iget-wide v2, p0, Lv5/o;->d:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v2, v0

    if-eqz v4, :cond_25

    iget-object v1, p0, Lv5/o;->b:Ll5/w;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    invoke-interface/range {v1 .. v7}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/o;->c:Z

    :cond_28
    :goto_28
    return-void
.end method

.method public final f(IJ)V
    .registers 6

    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/o;->c:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_13

    iput-wide p2, p0, Lv5/o;->d:J

    :cond_13
    const/4 p1, 0x0

    iput p1, p0, Lv5/o;->e:I

    iput p1, p0, Lv5/o;->f:I

    return-void
.end method
