###### Class k6.k (k6.k)
.class public abstract Lk6/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lk6/i;

.field public final b:J

.field public final c:J


# direct methods
.method public constructor <init>(Lk6/i;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk6/k;->a:Lk6/i;

    iput-wide p2, p0, Lk6/k;->b:J

    iput-wide p4, p0, Lk6/k;->c:J

    return-void
.end method


# virtual methods
.method public a(Lk6/j;)Lk6/i;
    .registers 2

    iget-object p1, p0, Lk6/k;->a:Lk6/i;

    return-object p1
.end method

###### Class k6.k.a (k6.k$a)
.class public abstract Lk6/k$a;
.super Lk6/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field public final d:J

.field public final e:J

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk6/k$d;",
            ">;"
        }
    .end annotation
.end field

.field public final g:J

.field public final h:J

.field public final i:J


# direct methods
.method public constructor <init>(Lk6/i;JJJJLjava/util/List;JJJ)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk6/i;",
            "JJJJ",
            "Ljava/util/List<",
            "Lk6/k$d;",
            ">;JJJ)V"
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lk6/k;-><init>(Lk6/i;JJ)V

    iput-wide p6, p0, Lk6/k$a;->d:J

    iput-wide p8, p0, Lk6/k$a;->e:J

    iput-object p10, p0, Lk6/k$a;->f:Ljava/util/List;

    iput-wide p11, p0, Lk6/k$a;->i:J

    iput-wide p13, p0, Lk6/k$a;->g:J

    move-wide p1, p15

    iput-wide p1, p0, Lk6/k$a;->h:J

    return-void
.end method


# virtual methods
.method public final b(JJ)J
    .registers 10

    invoke-virtual {p0, p1, p2}, Lk6/k$a;->d(J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_b

    return-wide v0

    :cond_b
    iget-wide v0, p0, Lk6/k$a;->h:J

    sub-long v0, p3, v0

    iget-wide v2, p0, Lk6/k$a;->i:J

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1, p1, p2}, Lk6/k$a;->f(JJ)J

    move-result-wide v0

    invoke-virtual {p0, p1, p2, p3, p4}, Lk6/k$a;->c(JJ)J

    move-result-wide p1

    sub-long/2addr v0, p1

    long-to-int p1, v0

    int-to-long p1, p1

    return-wide p1
.end method

.method public final c(JJ)J
    .registers 12

    invoke-virtual {p0, p1, p2}, Lk6/k$a;->d(J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    iget-wide v4, p0, Lk6/k$a;->d:J

    cmp-long v6, v0, v2

    if-nez v6, :cond_25

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v2, p0, Lk6/k$a;->g:J

    cmp-long v6, v2, v0

    if-nez v6, :cond_18

    goto :goto_25

    :cond_18
    iget-wide v0, p0, Lk6/k$a;->h:J

    sub-long/2addr p3, v0

    sub-long/2addr p3, v2

    invoke-virtual {p0, p3, p4, p1, p2}, Lk6/k$a;->f(JJ)J

    move-result-wide p1

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1

    :cond_25
    :goto_25
    return-wide v4
.end method

.method public abstract d(J)J
.end method

.method public final e(JJ)J
    .registers 16

    iget-wide v0, p0, Lk6/k;->b:J

    const-wide/32 v2, 0xf4240

    iget-wide v4, p0, Lk6/k$a;->d:J

    iget-object v6, p0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v6, :cond_19

    sub-long/2addr p1, v4

    long-to-int p2, p1

    invoke-interface {v6, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk6/k$d;

    iget-wide p1, p1, Lk6/k$d;->b:J

    mul-long p1, p1, v2

    div-long/2addr p1, v0

    return-wide p1

    :cond_19
    invoke-virtual {p0, p3, p4}, Lk6/k$a;->d(J)J

    move-result-wide v6

    const-wide/16 v8, -0x1

    cmp-long v10, v6, v8

    if-eqz v10, :cond_31

    add-long/2addr v4, v6

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    cmp-long v6, p1, v4

    if-nez v6, :cond_31

    invoke-virtual {p0, p1, p2}, Lk6/k$a;->g(J)J

    move-result-wide p1

    sub-long/2addr p3, p1

    return-wide p3

    :cond_31
    iget-wide p1, p0, Lk6/k$a;->e:J

    mul-long p1, p1, v2

    div-long/2addr p1, v0

    return-wide p1
.end method

.method public final f(JJ)J
    .registers 16

    invoke-virtual {p0, p3, p4}, Lk6/k$a;->d(J)J

    move-result-wide p3

    const-wide/16 v0, 0x0

    iget-wide v2, p0, Lk6/k$a;->d:J

    cmp-long v4, p3, v0

    if-nez v4, :cond_d

    goto :goto_23

    :cond_d
    iget-object v0, p0, Lk6/k$a;->f:Ljava/util/List;

    const-wide/16 v4, 0x1

    if-nez v0, :cond_32

    iget-wide v0, p0, Lk6/k$a;->e:J

    const-wide/32 v6, 0xf4240

    mul-long v0, v0, v6

    iget-wide v6, p0, Lk6/k;->b:J

    div-long/2addr v0, v6

    div-long/2addr p1, v0

    add-long/2addr p1, v2

    cmp-long v0, p1, v2

    if-gez v0, :cond_24

    :goto_23
    return-wide v2

    :cond_24
    const-wide/16 v0, -0x1

    cmp-long v6, p3, v0

    if-nez v6, :cond_2b

    return-wide p1

    :cond_2b
    add-long/2addr v2, p3

    sub-long/2addr v2, v4

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1

    :cond_32
    add-long/2addr p3, v2

    sub-long/2addr p3, v4

    move-wide v0, v2

    :goto_35
    cmp-long v6, v0, p3

    if-gtz v6, :cond_50

    sub-long v6, p3, v0

    const-wide/16 v8, 0x2

    div-long/2addr v6, v8

    add-long/2addr v6, v0

    invoke-virtual {p0, v6, v7}, Lk6/k$a;->g(J)J

    move-result-wide v8

    cmp-long v10, v8, p1

    if-gez v10, :cond_4a

    add-long v0, v6, v4

    goto :goto_35

    :cond_4a
    if-lez v10, :cond_4f

    sub-long/2addr v6, v4

    move-wide p3, v6

    goto :goto_35

    :cond_4f
    return-wide v6

    :cond_50
    cmp-long p1, v0, v2

    if-nez p1, :cond_55

    return-wide v0

    :cond_55
    return-wide p3
.end method

.method public final g(J)J
    .registers 9

    iget-wide v0, p0, Lk6/k$a;->d:J

    iget-object v2, p0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v2, :cond_15

    sub-long/2addr p1, v0

    long-to-int p2, p1

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk6/k$d;

    iget-wide p1, p1, Lk6/k$d;->a:J

    iget-wide v0, p0, Lk6/k;->c:J

    sub-long/2addr p1, v0

    :goto_13
    move-wide v0, p1

    goto :goto_1b

    :cond_15
    sub-long/2addr p1, v0

    iget-wide v0, p0, Lk6/k$a;->e:J

    mul-long p1, p1, v0

    goto :goto_13

    :goto_1b
    const-wide/32 v2, 0xf4240

    iget-wide v4, p0, Lk6/k;->b:J

    invoke-static/range {v0 .. v5}, Ld7/j0;->K(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public abstract h(Lk6/j$a;J)Lk6/i;
.end method

.method public i()Z
    .registers 2

    iget-object v0, p0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class k6.k.b (k6.k$b)
.class public final Lk6/k$b;
.super Lk6/k$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk6/i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lk6/i;JJJJLjava/util/List;JLjava/util/List;JJ)V
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk6/i;",
            "JJJJ",
            "Ljava/util/List<",
            "Lk6/k$d;",
            ">;J",
            "Ljava/util/List<",
            "Lk6/i;",
            ">;JJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-object/from16 v10, p10

    move-wide/from16 v11, p11

    move-wide/from16 v13, p14

    move-wide/from16 v15, p16

    invoke-direct/range {v0 .. v16}, Lk6/k$a;-><init>(Lk6/i;JJJJLjava/util/List;JJJ)V

    move-object/from16 v1, p13

    iput-object v1, v0, Lk6/k$b;->j:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final d(J)J
    .registers 3

    iget-object p1, p0, Lk6/k$b;->j:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public final h(Lk6/j$a;J)Lk6/i;
    .registers 6

    iget-wide v0, p0, Lk6/k$a;->d:J

    sub-long/2addr p2, v0

    long-to-int p1, p2

    iget-object p2, p0, Lk6/k$b;->j:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk6/i;

    return-object p1
.end method

.method public final i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class k6.k.c (k6.k$c)
.class public final Lk6/k$c;
.super Lk6/k$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final j:Lg4/j;

.field public final k:Lg4/j;

.field public final l:J


# direct methods
.method public constructor <init>(Lk6/i;JJJJJLjava/util/List;JLg4/j;Lg4/j;JJ)V
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk6/i;",
            "JJJJJ",
            "Ljava/util/List<",
            "Lk6/k$d;",
            ">;J",
            "Lg4/j;",
            "Lg4/j;",
            "JJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p10

    move-object/from16 v10, p12

    move-wide/from16 v11, p13

    move-wide/from16 v13, p17

    move-wide/from16 v15, p19

    invoke-direct/range {v0 .. v16}, Lk6/k$a;-><init>(Lk6/i;JJJJLjava/util/List;JJJ)V

    move-object/from16 v1, p15

    iput-object v1, v0, Lk6/k$c;->j:Lg4/j;

    move-object/from16 v1, p16

    iput-object v1, v0, Lk6/k$c;->k:Lg4/j;

    move-wide/from16 v1, p8

    iput-wide v1, v0, Lk6/k$c;->l:J

    return-void
.end method


# virtual methods
.method public final a(Lk6/j;)Lk6/i;
    .registers 15

    iget-object v0, p0, Lk6/k$c;->j:Lg4/j;

    if-eqz v0, :cond_1c

    iget-object p1, p1, Lk6/j;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v6, p1, Lcom/google/android/exoplayer2/Format;->a:Ljava/lang/String;

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->h:I

    const-wide/16 v4, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual/range {v0 .. v6}, Lg4/j;->b(IJJLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v7, Lk6/i;

    const-wide/16 v9, 0x0

    const-wide/16 v11, -0x1

    invoke-direct/range {v7 .. v12}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v7

    :cond_1c
    iget-object p1, p0, Lk6/k;->a:Lk6/i;

    return-object p1
.end method

.method public final d(J)J
    .registers 8

    iget-object v0, p0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    int-to-long p1, p1

    return-wide p1

    :cond_a
    const-wide/16 v0, -0x1

    iget-wide v2, p0, Lk6/k$c;->l:J

    cmp-long v4, v2, v0

    if-eqz v4, :cond_19

    iget-wide p1, p0, Lk6/k$a;->d:J

    sub-long/2addr v2, p1

    const-wide/16 p1, 0x1

    add-long/2addr v2, p1

    return-wide v2

    :cond_19
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, p1, v2

    if-eqz v4, :cond_5d

    invoke-static {p1, p2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    iget-wide v0, p0, Lk6/k;->b:J

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    iget-wide v0, p0, Lk6/k$a;->e:J

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p2

    const-wide/32 v0, 0xf4240

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    sget-object v0, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    sget v1, Lr9/a;->a:I

    new-instance v1, Ljava/math/BigDecimal;

    invoke-direct {v1, p1}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    new-instance p1, Ljava/math/BigDecimal;

    invoke-direct {p1, p2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2, v0}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toBigIntegerExact()Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_5d
    return-wide v0
.end method

.method public final h(Lk6/j$a;J)Lk6/i;
    .registers 20

    move-object/from16 v0, p0

    iget-wide v1, v0, Lk6/k$a;->d:J

    iget-object v3, v0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v3, :cond_17

    sub-long v1, p2, v1

    long-to-int v2, v1

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/k$d;

    iget-wide v1, v1, Lk6/k$d;->a:J

    :goto_13
    move-wide v7, v1

    move-object/from16 v1, p1

    goto :goto_1e

    :cond_17
    sub-long v1, p2, v1

    iget-wide v3, v0, Lk6/k$a;->e:J

    mul-long v1, v1, v3

    goto :goto_13

    :goto_1e
    iget-object v1, v1, Lk6/j;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v9, v1, Lcom/google/android/exoplayer2/Format;->a:Ljava/lang/String;

    iget v4, v1, Lcom/google/android/exoplayer2/Format;->h:I

    iget-object v3, v0, Lk6/k$c;->k:Lg4/j;

    move-wide/from16 v5, p2

    invoke-virtual/range {v3 .. v9}, Lg4/j;->b(IJJLjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v10, Lk6/i;

    const-wide/16 v12, 0x0

    const-wide/16 v14, -0x1

    invoke-direct/range {v10 .. v15}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v10
.end method

###### Class k6.k.d (k6.k$d)
.class public final Lk6/k$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lk6/k$d;->a:J

    iput-wide p3, p0, Lk6/k$d;->b:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_23

    const-class v2, Lk6/k$d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_23

    :cond_10
    check-cast p1, Lk6/k$d;

    iget-wide v2, p0, Lk6/k$d;->a:J

    iget-wide v4, p1, Lk6/k$d;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_23

    iget-wide v2, p0, Lk6/k$d;->b:J

    iget-wide v4, p1, Lk6/k$d;->b:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_23

    return v0

    :cond_23
    :goto_23
    return v1
.end method

.method public final hashCode()I
    .registers 5

    iget-wide v0, p0, Lk6/k$d;->a:J

    long-to-int v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lk6/k$d;->b:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    return v1
.end method

###### Class k6.k.e (k6.k$e)
.class public final Lk6/k$e;
.super Lk6/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final d:J

.field public final e:J


# direct methods
.method public constructor <init>()V
    .registers 11

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lk6/k$e;-><init>(Lk6/i;JJJJ)V

    return-void
.end method

.method public constructor <init>(Lk6/i;JJJJ)V
    .registers 10

    invoke-direct/range {p0 .. p5}, Lk6/k;-><init>(Lk6/i;JJ)V

    move-object p1, p0

    iput-wide p6, p1, Lk6/k$e;->d:J

    iput-wide p8, p1, Lk6/k$e;->e:J

    return-void
.end method
