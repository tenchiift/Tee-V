###### Class o6.a (o6.a)
.class public final Lo6/a;
.super Ljava/lang/Object;

# interfaces
.implements Lo6/d;


# instance fields
.field public final a:Ln6/f;

.field public final b:Ld7/w;

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public g:J

.field public h:Ll5/w;

.field public i:J


# direct methods
.method public constructor <init>(Ln6/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo6/a;->a:Ln6/f;

    new-instance v0, Ld7/w;

    invoke-direct {v0}, Ld7/w;-><init>()V

    iput-object v0, p0, Lo6/a;->b:Ld7/w;

    iget v0, p1, Ln6/f;->b:I

    iput v0, p0, Lo6/a;->c:I

    iget-object p1, p1, Ln6/f;->d:Lq9/t;

    const-string v0, "mode"

    invoke-virtual {p1, v0}, Lq9/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "AAC-hbr"

    invoke-static {p1, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const/16 p1, 0xd

    iput p1, p0, Lo6/a;->d:I

    const/4 p1, 0x3

    iput p1, p0, Lo6/a;->e:I

    goto :goto_3b

    :cond_2d
    const-string v0, "AAC-lbr"

    invoke-static {p1, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_43

    const/4 p1, 0x6

    iput p1, p0, Lo6/a;->d:I

    const/4 p1, 0x2

    iput p1, p0, Lo6/a;->e:I

    :goto_3b
    iget p1, p0, Lo6/a;->e:I

    iget v0, p0, Lo6/a;->d:I

    add-int/2addr p1, v0

    iput p1, p0, Lo6/a;->f:I

    return-void

    :cond_43
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "AAC mode not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ll5/j;I)V
    .registers 4

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lo6/a;->h:Ll5/w;

    iget-object p2, p0, Lo6/a;->a:Ln6/f;

    iget-object p2, p2, Ln6/f;->c:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final b(JJ)V
    .registers 5

    iput-wide p1, p0, Lo6/a;->g:J

    iput-wide p3, p0, Lo6/a;->i:J

    return-void
.end method

.method public final c(Ld7/x;JIZ)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lo6/a;->h:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ld7/x;->n()S

    move-result v2

    iget v3, v0, Lo6/a;->f:I

    div-int v3, v2, v3

    iget-wide v4, v0, Lo6/a;->i:J

    iget-wide v6, v0, Lo6/a;->g:J

    sub-long v8, p2, v6

    iget v6, v0, Lo6/a;->c:I

    int-to-long v12, v6

    const-wide/32 v10, 0xf4240

    invoke-static/range {v8 .. v13}, Ld7/j0;->K(JJJ)J

    move-result-wide v6

    add-long v15, v4, v6

    iget-object v4, v0, Lo6/a;->b:Ld7/w;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v1, Ld7/x;->a:[B

    iget v6, v1, Ld7/x;->c:I

    invoke-virtual {v4, v6, v5}, Ld7/w;->i(I[B)V

    iget v5, v1, Ld7/x;->b:I

    mul-int/lit8 v5, v5, 0x8

    invoke-virtual {v4, v5}, Ld7/w;->j(I)V

    const/4 v5, 0x1

    iget v6, v0, Lo6/a;->e:I

    iget v7, v0, Lo6/a;->d:I

    if-ne v3, v5, :cond_5b

    invoke-virtual {v4, v7}, Ld7/w;->f(I)I

    move-result v18

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    iget-object v2, v0, Lo6/a;->h:Ll5/w;

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v3

    invoke-interface {v2, v3, v1}, Ll5/w;->a(ILd7/x;)V

    if-eqz p5, :cond_8e

    iget-object v14, v0, Lo6/a;->h:Ll5/w;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x1

    invoke-interface/range {v14 .. v20}, Ll5/w;->d(JIIILl5/w$a;)V

    return-void

    :cond_5b
    add-int/lit8 v2, v2, 0x7

    div-int/lit8 v2, v2, 0x8

    invoke-virtual {v1, v2}, Ld7/x;->B(I)V

    const/4 v2, 0x0

    :goto_63
    if-ge v2, v3, :cond_8e

    invoke-virtual {v4, v7}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    iget-object v8, v0, Lo6/a;->h:Ll5/w;

    invoke-interface {v8, v5, v1}, Ll5/w;->a(ILd7/x;)V

    iget-object v14, v0, Lo6/a;->h:Ll5/w;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x1

    move/from16 v18, v5

    invoke-interface/range {v14 .. v20}, Ll5/w;->d(JIIILl5/w$a;)V

    move-wide v8, v15

    int-to-long v10, v3

    move-wide v14, v12

    const-wide/32 v12, 0xf4240

    invoke-static/range {v10 .. v15}, Ld7/j0;->K(JJJ)J

    move-result-wide v10

    move-wide v12, v14

    add-long v15, v8, v10

    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    :cond_8e
    return-void
.end method

.method public final d(J)V
    .registers 3

    iput-wide p1, p0, Lo6/a;->g:J

    return-void
.end method
