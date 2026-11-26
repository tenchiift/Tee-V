###### Class o6.b (o6.b)
.class public final Lo6/b;
.super Ljava/lang/Object;

# interfaces
.implements Lo6/d;


# instance fields
.field public final a:Ln6/f;

.field public final b:Ld7/w;

.field public c:Ll5/w;

.field public d:I

.field public e:J

.field public f:J

.field public g:J


# direct methods
.method public constructor <init>(Ln6/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo6/b;->a:Ln6/f;

    new-instance p1, Ld7/w;

    invoke-direct {p1}, Ld7/w;-><init>()V

    iput-object p1, p0, Lo6/b;->b:Ld7/w;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lo6/b;->e:J

    return-void
.end method


# virtual methods
.method public final a(Ll5/j;I)V
    .registers 4

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lo6/b;->c:Ll5/w;

    iget-object p2, p0, Lo6/b;->a:Ln6/f;

    iget-object p2, p2, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final b(JJ)V
    .registers 5

    iput-wide p1, p0, Lo6/b;->e:J

    iput-wide p3, p0, Lo6/b;->g:J

    return-void
.end method

.method public final c(Ld7/x;JIZ)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v2

    const/4 v3, 0x3

    and-int/2addr v2, v3

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    iget-wide v5, v0, Lo6/b;->g:J

    iget-wide v7, v0, Lo6/b;->e:J

    iget-object v9, v0, Lo6/b;->a:Ln6/f;

    iget v9, v9, Ln6/f;->b:I

    sub-long v10, p2, v7

    const-wide/32 v12, 0xf4240

    int-to-long v14, v9

    invoke-static/range {v10 .. v15}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    add-long v10, v5, v7

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_71

    if-eq v2, v7, :cond_3a

    if-eq v2, v6, :cond_3a

    if-ne v2, v3, :cond_30

    goto :goto_4e

    :cond_30
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget v4, v0, Lo6/b;->d:I

    if-lez v4, :cond_4e

    iget-object v12, v0, Lo6/b;->c:Ll5/w;

    iget-wide v13, v0, Lo6/b;->f:J

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    move/from16 v16, v4

    invoke-interface/range {v12 .. v18}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v5, v0, Lo6/b;->d:I

    :cond_4e
    :goto_4e
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v4

    iget-object v6, v0, Lo6/b;->c:Ll5/w;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v6, v4, v1}, Ll5/w;->a(ILd7/x;)V

    iget v1, v0, Lo6/b;->d:I

    add-int v13, v1, v4

    iput v13, v0, Lo6/b;->d:I

    iput-wide v10, v0, Lo6/b;->f:J

    if-eqz p5, :cond_d9

    if-ne v2, v3, :cond_d9

    iget-object v9, v0, Lo6/b;->c:Ll5/w;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x1

    invoke-interface/range {v9 .. v15}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v5, v0, Lo6/b;->d:I

    return-void

    :cond_71
    iget v2, v0, Lo6/b;->d:I

    if-lez v2, :cond_85

    iget-object v12, v0, Lo6/b;->c:Ll5/w;

    iget-wide v13, v0, Lo6/b;->f:J

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x1

    move/from16 v16, v2

    invoke-interface/range {v12 .. v18}, Ll5/w;->d(JIIILl5/w$a;)V

    iput v5, v0, Lo6/b;->d:I

    :cond_85
    if-ne v4, v7, :cond_9c

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v13

    iget-object v2, v0, Lo6/b;->c:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2, v13, v1}, Ll5/w;->a(ILd7/x;)V

    iget-object v9, v0, Lo6/b;->c:Ll5/w;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x1

    invoke-interface/range {v9 .. v15}, Ll5/w;->d(JIIILl5/w$a;)V

    return-void

    :cond_9c
    iget-object v2, v1, Ld7/x;->a:[B

    iget-object v3, v0, Lo6/b;->b:Ld7/w;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v7, v2

    invoke-virtual {v3, v7, v2}, Ld7/w;->i(I[B)V

    invoke-virtual {v3, v6}, Ld7/w;->m(I)V

    move-wide v7, v10

    :goto_ab
    if-ge v5, v4, :cond_d9

    invoke-static {v3}, Le5/b;->b(Ld7/w;)Le5/b$a;

    move-result-object v2

    iget v13, v2, Le5/b$a;->d:I

    iget-object v6, v0, Lo6/b;->c:Ll5/w;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v6, v13, v1}, Ll5/w;->a(ILd7/x;)V

    iget-object v6, v0, Lo6/b;->c:Ll5/w;

    sget v9, Ld7/j0;->a:I

    iget v10, v2, Le5/b$a;->d:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    invoke-interface/range {v6 .. v12}, Ll5/w;->d(JIIILl5/w$a;)V

    iget v6, v2, Le5/b$a;->e:I

    iget v2, v2, Le5/b$a;->b:I

    div-int/2addr v6, v2

    int-to-long v9, v6

    const-wide/32 v11, 0xf4240

    mul-long v9, v9, v11

    add-long/2addr v7, v9

    invoke-virtual {v3, v13}, Ld7/w;->m(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_ab

    :cond_d9
    return-void
.end method

.method public final d(J)V
    .registers 8

    iget-wide v0, p0, Lo6/b;->e:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-wide p1, p0, Lo6/b;->e:J

    return-void
.end method
