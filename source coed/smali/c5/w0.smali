###### Class c5.w0 (c5.w0)
.class public final Lc5/w0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lg6/q$a;

.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:J

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:Z


# direct methods
.method public constructor <init>(Lg6/q$a;JJJJZZZZ)V
    .registers 21

    move/from16 v0, p10

    move/from16 v1, p11

    move/from16 v2, p12

    move/from16 v3, p13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_14

    if-eqz v1, :cond_12

    goto :goto_14

    :cond_12
    const/4 v6, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v6, 0x1

    :goto_15
    invoke-static {v6}, Ld7/a;->b(Z)V

    if-eqz v2, :cond_1f

    if-eqz v1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 v6, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v6, 0x1

    :goto_20
    invoke-static {v6}, Ld7/a;->b(Z)V

    if-eqz v0, :cond_2d

    if-nez v1, :cond_2c

    if-nez v2, :cond_2c

    if-nez v3, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v4, 0x0

    :cond_2d
    :goto_2d
    invoke-static {v4}, Ld7/a;->b(Z)V

    iput-object p1, p0, Lc5/w0;->a:Lg6/q$a;

    iput-wide p2, p0, Lc5/w0;->b:J

    iput-wide p4, p0, Lc5/w0;->c:J

    iput-wide p6, p0, Lc5/w0;->d:J

    move-wide p1, p8

    iput-wide p1, p0, Lc5/w0;->e:J

    iput-boolean v0, p0, Lc5/w0;->f:Z

    iput-boolean v1, p0, Lc5/w0;->g:Z

    iput-boolean v2, p0, Lc5/w0;->h:Z

    iput-boolean v3, p0, Lc5/w0;->i:Z

    return-void
.end method


# virtual methods
.method public final a(J)Lc5/w0;
    .registers 21

    move-object/from16 v0, p0

    iget-wide v1, v0, Lc5/w0;->c:J

    cmp-long v3, p1, v1

    if-nez v3, :cond_9

    return-object v0

    :cond_9
    new-instance v4, Lc5/w0;

    iget-boolean v1, v0, Lc5/w0;->h:Z

    iget-boolean v2, v0, Lc5/w0;->i:Z

    iget-object v5, v0, Lc5/w0;->a:Lg6/q$a;

    iget-wide v6, v0, Lc5/w0;->b:J

    iget-wide v10, v0, Lc5/w0;->d:J

    iget-wide v12, v0, Lc5/w0;->e:J

    iget-boolean v14, v0, Lc5/w0;->f:Z

    iget-boolean v15, v0, Lc5/w0;->g:Z

    move-wide/from16 v8, p1

    move/from16 v16, v1

    move/from16 v17, v2

    invoke-direct/range {v4 .. v17}, Lc5/w0;-><init>(Lg6/q$a;JJJJZZZZ)V

    return-object v4
.end method

.method public final b(J)Lc5/w0;
    .registers 21

    move-object/from16 v0, p0

    iget-wide v1, v0, Lc5/w0;->b:J

    cmp-long v3, p1, v1

    if-nez v3, :cond_9

    return-object v0

    :cond_9
    new-instance v4, Lc5/w0;

    iget-boolean v1, v0, Lc5/w0;->h:Z

    iget-boolean v2, v0, Lc5/w0;->i:Z

    iget-object v5, v0, Lc5/w0;->a:Lg6/q$a;

    iget-wide v8, v0, Lc5/w0;->c:J

    iget-wide v10, v0, Lc5/w0;->d:J

    iget-wide v12, v0, Lc5/w0;->e:J

    iget-boolean v14, v0, Lc5/w0;->f:Z

    iget-boolean v15, v0, Lc5/w0;->g:Z

    move-wide/from16 v6, p1

    move/from16 v16, v1

    move/from16 v17, v2

    invoke-direct/range {v4 .. v17}, Lc5/w0;-><init>(Lg6/q$a;JJJJZZZZ)V

    return-object v4
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_55

    const-class v2, Lc5/w0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_55

    :cond_10
    check-cast p1, Lc5/w0;

    iget-wide v2, p0, Lc5/w0;->b:J

    iget-wide v4, p1, Lc5/w0;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_55

    iget-wide v2, p0, Lc5/w0;->c:J

    iget-wide v4, p1, Lc5/w0;->c:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_55

    iget-wide v2, p0, Lc5/w0;->d:J

    iget-wide v4, p1, Lc5/w0;->d:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_55

    iget-wide v2, p0, Lc5/w0;->e:J

    iget-wide v4, p1, Lc5/w0;->e:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_55

    iget-boolean v2, p0, Lc5/w0;->f:Z

    iget-boolean v3, p1, Lc5/w0;->f:Z

    if-ne v2, v3, :cond_55

    iget-boolean v2, p0, Lc5/w0;->g:Z

    iget-boolean v3, p1, Lc5/w0;->g:Z

    if-ne v2, v3, :cond_55

    iget-boolean v2, p0, Lc5/w0;->h:Z

    iget-boolean v3, p1, Lc5/w0;->h:Z

    if-ne v2, v3, :cond_55

    iget-boolean v2, p0, Lc5/w0;->i:Z

    iget-boolean v3, p1, Lc5/w0;->i:Z

    if-ne v2, v3, :cond_55

    iget-object v2, p0, Lc5/w0;->a:Lg6/q$a;

    iget-object p1, p1, Lc5/w0;->a:Lg6/q$a;

    invoke-static {v2, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    return v0

    :cond_55
    :goto_55
    return v1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lc5/w0;->a:Lg6/q$a;

    invoke-virtual {v0}, Lg6/p;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc5/w0;->b:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc5/w0;->c:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc5/w0;->d:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc5/w0;->e:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lc5/w0;->f:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lc5/w0;->g:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lc5/w0;->h:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lc5/w0;->i:Z

    add-int/2addr v0, v1

    return v0
.end method
