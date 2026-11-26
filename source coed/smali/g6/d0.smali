###### Class g6.d0 (g6.d0)
.class public final Lg6/d0;
.super Lc5/q1;


# static fields
.field public static final o:Ljava/lang/Object;


# instance fields
.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:J

.field public final f:J

.field public final g:J

.field public final h:J

.field public final i:Z

.field public final j:Z

.field public final k:Z

.field public final l:Ljava/lang/Object;

.field public final m:Lc5/t0;

.field public final n:Lc5/t0$e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg6/d0;->o:Ljava/lang/Object;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    new-instance v0, Lc5/t0;

    sget-object v0, Lc5/u0;->s:Lc5/u0;

    return-void
.end method

.method public constructor <init>(JJJJJJZZZLjava/lang/Object;Lc5/t0;Lc5/t0$e;)V
    .registers 19

    invoke-direct {p0}, Lc5/q1;-><init>()V

    iput-wide p1, p0, Lg6/d0;->b:J

    iput-wide p3, p0, Lg6/d0;->c:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lg6/d0;->d:J

    iput-wide p5, p0, Lg6/d0;->e:J

    iput-wide p7, p0, Lg6/d0;->f:J

    iput-wide p9, p0, Lg6/d0;->g:J

    iput-wide p11, p0, Lg6/d0;->h:J

    iput-boolean p13, p0, Lg6/d0;->i:Z

    iput-boolean p14, p0, Lg6/d0;->j:Z

    iput-boolean p15, p0, Lg6/d0;->k:Z

    move-object/from16 p1, p16

    iput-object p1, p0, Lg6/d0;->l:Ljava/lang/Object;

    invoke-virtual/range {p17 .. p17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 p1, p17

    iput-object p1, p0, Lg6/d0;->m:Lc5/t0;

    move-object/from16 p1, p18

    iput-object p1, p0, Lg6/d0;->n:Lc5/t0$e;

    return-void
.end method

.method public constructor <init>(JJJJZZZLjava/lang/Object;Lc5/t0;)V
    .registers 33

    move-object/from16 v0, p13

    if-eqz p11, :cond_9

    iget-object v1, v0, Lc5/t0;->c:Lc5/t0$e;

    :goto_6
    move-object/from16 v18, v1

    goto :goto_b

    :cond_9
    const/4 v1, 0x0

    goto :goto_6

    :goto_b
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v15, 0x0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move-wide/from16 v11, p7

    move/from16 v13, p9

    move/from16 v14, p10

    move-object/from16 v16, p12

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v18}, Lg6/d0;-><init>(JJJJJJZZZLjava/lang/Object;Lc5/t0;Lc5/t0$e;)V

    return-void
.end method

.method public constructor <init>(JZZLc5/t0;)V
    .registers 20

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-wide v3, p1

    move-object v0, p0

    move-wide v1, p1

    move/from16 v9, p3

    move/from16 v11, p4

    move-object/from16 v13, p5

    invoke-direct/range {v0 .. v13}, Lg6/d0;-><init>(JJJJZZZLjava/lang/Object;Lc5/t0;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 3

    sget-object v0, Lg6/d0;->o:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    const/4 p1, -0x1

    return p1
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 9

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ld7/a;->c(II)V

    const/4 p1, 0x0

    if-eqz p3, :cond_a

    sget-object p3, Lg6/d0;->o:Ljava/lang/Object;

    goto :goto_b

    :cond_a
    move-object p3, p1

    :goto_b
    iget-wide v0, p0, Lg6/d0;->g:J

    neg-long v0, v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lh6/a;->c:Lh6/a;

    iput-object p1, p2, Lc5/q1$b;->a:Ljava/lang/Object;

    iput-object p3, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p2, Lc5/q1$b;->c:I

    iget-wide v3, p0, Lg6/d0;->e:J

    iput-wide v3, p2, Lc5/q1$b;->d:J

    iput-wide v0, p2, Lc5/q1$b;->e:J

    iput-object v2, p2, Lc5/q1$b;->g:Lh6/a;

    iput-boolean p1, p2, Lc5/q1$b;->f:Z

    return-object p2
.end method

.method public final h()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ld7/a;->c(II)V

    sget-object p1, Lg6/d0;->o:Ljava/lang/Object;

    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 29

    move-object/from16 v0, p0

    const/4 v1, 0x1

    move/from16 v2, p1

    invoke-static {v2, v1}, Ld7/a;->c(II)V

    iget-wide v1, v0, Lg6/d0;->h:J

    iget-boolean v14, v0, Lg6/d0;->j:Z

    if-eqz v14, :cond_2d

    iget-boolean v3, v0, Lg6/d0;->k:Z

    if-nez v3, :cond_2d

    const-wide/16 v3, 0x0

    cmp-long v5, p3, v3

    if-eqz v5, :cond_2d

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v5, v0, Lg6/d0;->f:J

    cmp-long v7, v5, v3

    if-nez v7, :cond_26

    :goto_23
    move-wide/from16 v16, v3

    goto :goto_2f

    :cond_26
    add-long v1, v1, p3

    cmp-long v7, v1, v5

    if-lez v7, :cond_2d

    goto :goto_23

    :cond_2d
    move-wide/from16 v16, v1

    :goto_2f
    sget-object v4, Lc5/q1$c;->r:Ljava/lang/Object;

    const/16 v21, 0x0

    iget-wide v1, v0, Lg6/d0;->g:J

    iget-object v5, v0, Lg6/d0;->m:Lc5/t0;

    iget-object v6, v0, Lg6/d0;->l:Ljava/lang/Object;

    iget-wide v7, v0, Lg6/d0;->b:J

    iget-wide v9, v0, Lg6/d0;->c:J

    iget-wide v11, v0, Lg6/d0;->d:J

    iget-boolean v13, v0, Lg6/d0;->i:Z

    iget-object v15, v0, Lg6/d0;->n:Lc5/t0$e;

    move-wide/from16 v22, v1

    iget-wide v1, v0, Lg6/d0;->f:J

    const/16 v20, 0x0

    move-object/from16 v3, p2

    move-wide/from16 v18, v1

    invoke-virtual/range {v3 .. v23}, Lc5/q1$c;->b(Ljava/lang/Object;Lc5/t0;Ljava/lang/Object;JJJZZLc5/t0$e;JJIIJ)V

    return-object p2
.end method

.method public final o()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
