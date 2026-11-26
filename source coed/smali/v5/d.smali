###### Class v5.d (v5.d)
.class public final Lv5/d;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ld7/w;

.field public final b:Ld7/x;

.field public final c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ll5/w;

.field public f:I

.field public g:I

.field public h:Z

.field public i:J

.field public j:Lcom/google/android/exoplayer2/Format;

.field public k:I

.field public l:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/w;

    const/16 v1, 0x10

    new-array v2, v1, [B

    invoke-direct {v0, v2, v1}, Ld7/w;-><init>([BI)V

    iput-object v0, p0, Lv5/d;->a:Ld7/w;

    new-instance v0, Ld7/x;

    invoke-direct {v0, v2}, Ld7/x;-><init>([B)V

    iput-object v0, p0, Lv5/d;->b:Ld7/x;

    const/4 v0, 0x0

    iput v0, p0, Lv5/d;->f:I

    iput v0, p0, Lv5/d;->g:I

    iput-boolean v0, p0, Lv5/d;->h:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/d;->l:J

    iput-object p1, p0, Lv5/d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lv5/d;->f:I

    iput v0, p0, Lv5/d;->g:I

    iput-boolean v0, p0, Lv5/d;->h:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/d;->l:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 14

    iget-object v0, p0, Lv5/d;->e:Ll5/w;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    :cond_5
    :goto_5
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    if-lez v0, :cond_110

    iget v0, p0, Lv5/d;->f:I

    iget-object v1, p0, Lv5/d;->b:Ld7/x;

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_cd

    if-eq v0, v3, :cond_51

    if-eq v0, v2, :cond_19

    goto :goto_5

    :cond_19
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    iget v1, p0, Lv5/d;->k:I

    iget v2, p0, Lv5/d;->g:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lv5/d;->e:Ll5/w;

    invoke-interface {v1, v0, p1}, Ll5/w;->a(ILd7/x;)V

    iget v1, p0, Lv5/d;->g:I

    add-int/2addr v1, v0

    iput v1, p0, Lv5/d;->g:I

    iget v9, p0, Lv5/d;->k:I

    if-ne v1, v9, :cond_5

    iget-wide v6, p0, Lv5/d;->l:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v6, v0

    if-eqz v2, :cond_4e

    iget-object v5, p0, Lv5/d;->e:Ll5/w;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v0, p0, Lv5/d;->l:J

    iget-wide v2, p0, Lv5/d;->i:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lv5/d;->l:J

    :cond_4e
    iput v4, p0, Lv5/d;->f:I

    goto :goto_5

    :cond_51
    iget-object v0, v1, Ld7/x;->a:[B

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v3

    iget v5, p0, Lv5/d;->g:I

    const/16 v6, 0x10

    rsub-int/lit8 v5, v5, 0x10

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v5, p0, Lv5/d;->g:I

    invoke-virtual {p1, v5, v0, v3}, Ld7/x;->c(I[BI)V

    iget v0, p0, Lv5/d;->g:I

    add-int/2addr v0, v3

    iput v0, p0, Lv5/d;->g:I

    if-ne v0, v6, :cond_5

    iget-object v0, p0, Lv5/d;->a:Ld7/w;

    invoke-virtual {v0, v4}, Ld7/w;->j(I)V

    invoke-static {v0}, Le5/c;->b(Ld7/w;)Le5/c$a;

    move-result-object v0

    iget v3, v0, Le5/c$a;->a:I

    iget-object v5, p0, Lv5/d;->j:Lcom/google/android/exoplayer2/Format;

    const-string v7, "audio/ac4"

    if-eqz v5, :cond_8e

    iget v8, v5, Lcom/google/android/exoplayer2/Format;->y:I

    if-ne v2, v8, :cond_8e

    iget v8, v5, Lcom/google/android/exoplayer2/Format;->z:I

    if-ne v3, v8, :cond_8e

    iget-object v5, v5, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ad

    :cond_8e
    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v8, p0, Lv5/d;->d:Ljava/lang/String;

    iput-object v8, v5, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v7, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v2, v5, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v3, v5, Lcom/google/android/exoplayer2/Format$b;->y:I

    iget-object v3, p0, Lv5/d;->c:Ljava/lang/String;

    iput-object v3, v5, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object v3, p0, Lv5/d;->j:Lcom/google/android/exoplayer2/Format;

    iget-object v5, p0, Lv5/d;->e:Ll5/w;

    invoke-interface {v5, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_ad
    iget v3, v0, Le5/c$a;->b:I

    iput v3, p0, Lv5/d;->k:I

    iget v0, v0, Le5/c$a;->c:I

    int-to-long v7, v0

    const-wide/32 v9, 0xf4240

    mul-long v7, v7, v9

    iget-object v0, p0, Lv5/d;->j:Lcom/google/android/exoplayer2/Format;

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v9, v0

    div-long/2addr v7, v9

    iput-wide v7, p0, Lv5/d;->i:J

    invoke-virtual {v1, v4}, Ld7/x;->A(I)V

    iget-object v0, p0, Lv5/d;->e:Ll5/w;

    invoke-interface {v0, v6, v1}, Ll5/w;->a(ILd7/x;)V

    iput v2, p0, Lv5/d;->f:I

    goto/16 :goto_5

    :cond_cd
    :goto_cd
    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    if-lez v0, :cond_5

    iget-boolean v0, p0, Lv5/d;->h:Z

    const/16 v5, 0xac

    if-nez v0, :cond_e5

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    if-ne v0, v5, :cond_e1

    const/4 v0, 0x1

    goto :goto_e2

    :cond_e1
    const/4 v0, 0x0

    :goto_e2
    iput-boolean v0, p0, Lv5/d;->h:Z

    goto :goto_cd

    :cond_e5
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    if-ne v0, v5, :cond_ed

    const/4 v5, 0x1

    goto :goto_ee

    :cond_ed
    const/4 v5, 0x0

    :goto_ee
    iput-boolean v5, p0, Lv5/d;->h:Z

    const/16 v5, 0x40

    const/16 v6, 0x41

    if-eq v0, v5, :cond_f8

    if-ne v0, v6, :cond_cd

    :cond_f8
    if-ne v0, v6, :cond_fc

    const/4 v0, 0x1

    goto :goto_fd

    :cond_fc
    const/4 v0, 0x0

    :goto_fd
    iput v3, p0, Lv5/d;->f:I

    iget-object v1, v1, Ld7/x;->a:[B

    const/16 v7, -0x54

    aput-byte v7, v1, v4

    if-eqz v0, :cond_109

    const/16 v5, 0x41

    :cond_109
    int-to-byte v0, v5

    aput-byte v0, v1, v3

    iput v2, p0, Lv5/d;->g:I

    goto/16 :goto_5

    :cond_110
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 4

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/d;->d:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget p2, p2, Lv5/d0$c;->d:I

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/d;->e:Ll5/w;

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

    iput-wide p2, p0, Lv5/d;->l:J

    :cond_b
    return-void
.end method
