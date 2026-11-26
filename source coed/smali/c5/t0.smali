###### Class c5.t0 (c5.t0)
.class public final Lc5/t0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lc5/t0$f;

.field public final c:Lc5/t0$e;

.field public final d:Lc5/u0;

.field public final e:Lc5/t0$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v0, Lc5/u0;->s:Lc5/u0;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/t0;->a:Ljava/lang/String;

    iput-object p3, p0, Lc5/t0;->b:Lc5/t0$f;

    iput-object p4, p0, Lc5/t0;->c:Lc5/t0$e;

    iput-object p5, p0, Lc5/t0;->d:Lc5/u0;

    iput-object p2, p0, Lc5/t0;->e:Lc5/t0$c;

    return-void
.end method

.method public static b(Landroid/net/Uri;)Lc5/t0;
    .registers 19

    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v0, Lc5/t0$f;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v4, v3

    move-object v6, v5

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v7}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    new-instance v6, Lc5/t0;

    new-instance v8, Lc5/t0$c;

    const-wide/high16 v1, -0x8000000000000000L

    invoke-direct {v8, v1, v2}, Lc5/t0$c;-><init>(J)V

    new-instance v9, Lc5/t0$e;

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const v16, -0x800001

    move-wide v12, v10

    move-wide v14, v10

    move/from16 v17, v16

    invoke-direct/range {v9 .. v17}, Lc5/t0$e;-><init>(JJJFF)V

    sget-object v11, Lc5/u0;->s:Lc5/u0;

    const-string v7, ""

    move-object v10, v9

    move-object v9, v0

    invoke-direct/range {v6 .. v11}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    return-object v6
.end method


# virtual methods
.method public final a()Lc5/t0$b;
    .registers 5

    new-instance v0, Lc5/t0$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, Lc5/t0$b;->d:J

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v1, v0, Lc5/t0$b;->e:Ljava/util/List;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object v1, v0, Lc5/t0$b;->f:Ljava/util/List;

    iput-object v1, v0, Lc5/t0$b;->g:Ljava/util/List;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, v0, Lc5/t0$b;->j:J

    iput-wide v1, v0, Lc5/t0$b;->k:J

    iput-wide v1, v0, Lc5/t0$b;->l:J

    const v1, -0x800001

    iput v1, v0, Lc5/t0$b;->m:F

    iput v1, v0, Lc5/t0$b;->n:F

    iget-object v1, p0, Lc5/t0;->e:Lc5/t0$c;

    iget-wide v1, v1, Lc5/t0$c;->a:J

    iput-wide v1, v0, Lc5/t0$b;->d:J

    iget-object v1, p0, Lc5/t0;->a:Ljava/lang/String;

    iput-object v1, v0, Lc5/t0$b;->a:Ljava/lang/String;

    iget-object v1, p0, Lc5/t0;->d:Lc5/u0;

    iput-object v1, v0, Lc5/t0$b;->i:Lc5/u0;

    iget-object v1, p0, Lc5/t0;->c:Lc5/t0$e;

    iget-wide v2, v1, Lc5/t0$e;->a:J

    iput-wide v2, v0, Lc5/t0$b;->j:J

    iget-wide v2, v1, Lc5/t0$e;->b:J

    iput-wide v2, v0, Lc5/t0$b;->k:J

    iget-wide v2, v1, Lc5/t0$e;->c:J

    iput-wide v2, v0, Lc5/t0$b;->l:J

    iget v2, v1, Lc5/t0$e;->d:F

    iput v2, v0, Lc5/t0$b;->m:F

    iget v1, v1, Lc5/t0$e;->e:F

    iput v1, v0, Lc5/t0$b;->n:F

    iget-object v1, p0, Lc5/t0;->b:Lc5/t0$f;

    if-eqz v1, :cond_61

    iget-object v2, v1, Lc5/t0$f;->b:Ljava/lang/String;

    iput-object v2, v0, Lc5/t0$b;->c:Ljava/lang/String;

    iget-object v2, v1, Lc5/t0$f;->a:Landroid/net/Uri;

    iput-object v2, v0, Lc5/t0$b;->b:Landroid/net/Uri;

    iget-object v2, v1, Lc5/t0$f;->c:Ljava/util/List;

    iput-object v2, v0, Lc5/t0$b;->f:Ljava/util/List;

    iget-object v2, v1, Lc5/t0$f;->d:Ljava/util/List;

    iput-object v2, v0, Lc5/t0$b;->g:Ljava/util/List;

    iget-object v1, v1, Lc5/t0$f;->e:Ljava/lang/Object;

    iput-object v1, v0, Lc5/t0$b;->h:Ljava/lang/Object;

    :cond_61
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lc5/t0;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lc5/t0;

    iget-object v1, p0, Lc5/t0;->a:Ljava/lang/String;

    iget-object v3, p1, Lc5/t0;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lc5/t0;->e:Lc5/t0$c;

    iget-object v3, p1, Lc5/t0;->e:Lc5/t0$c;

    invoke-virtual {v1, v3}, Lc5/t0$c;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lc5/t0;->b:Lc5/t0$f;

    iget-object v3, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-static {v1, v3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lc5/t0;->c:Lc5/t0$e;

    iget-object v3, p1, Lc5/t0;->c:Lc5/t0$e;

    invoke-static {v1, v3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lc5/t0;->d:Lc5/u0;

    iget-object p1, p1, Lc5/t0;->d:Lc5/u0;

    invoke-static {v1, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    return v0

    :cond_3f
    return v2
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lc5/t0;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lc5/t0;->b:Lc5/t0$f;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Lc5/t0$f;->hashCode()I

    move-result v1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lc5/t0;->c:Lc5/t0$e;

    invoke-virtual {v1}, Lc5/t0$e;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lc5/t0;->e:Lc5/t0$c;

    invoke-virtual {v0}, Lc5/t0$c;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lc5/t0;->d:Lc5/u0;

    invoke-virtual {v1}, Lc5/u0;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

###### Class c5.t0.a (c5.t0$a)
.class public final Lc5/t0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

###### Class c5.t0.b (c5.t0$b)
.class public final Lc5/t0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Landroid/net/Uri;

.field public c:Ljava/lang/String;

.field public d:J

.field public e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public h:Ljava/lang/Object;

.field public i:Lc5/u0;

.field public j:J

.field public k:J

.field public l:J

.field public m:F

.field public n:F


# virtual methods
.method public final a()Lc5/t0;
    .registers 19

    move-object/from16 v0, p0

    iget-object v2, v0, Lc5/t0$b;->b:Landroid/net/Uri;

    const/4 v4, 0x0

    if-eqz v2, :cond_17

    new-instance v1, Lc5/t0$f;

    iget-object v3, v0, Lc5/t0$b;->c:Ljava/lang/String;

    iget-object v6, v0, Lc5/t0$b;->f:Ljava/util/List;

    iget-object v7, v0, Lc5/t0$b;->g:Ljava/util/List;

    iget-object v8, v0, Lc5/t0$b;->h:Ljava/lang/Object;

    move-object v5, v4

    invoke-direct/range {v1 .. v8}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    move-object v8, v1

    goto :goto_18

    :cond_17
    move-object v8, v4

    :goto_18
    new-instance v5, Lc5/t0;

    iget-object v1, v0, Lc5/t0$b;->a:Ljava/lang/String;

    if-eqz v1, :cond_20

    :goto_1e
    move-object v6, v1

    goto :goto_23

    :cond_20
    const-string v1, ""

    goto :goto_1e

    :goto_23
    new-instance v7, Lc5/t0$c;

    iget-wide v1, v0, Lc5/t0$b;->d:J

    invoke-direct {v7, v1, v2}, Lc5/t0$c;-><init>(J)V

    new-instance v9, Lc5/t0$e;

    iget-wide v10, v0, Lc5/t0$b;->j:J

    iget-wide v12, v0, Lc5/t0$b;->k:J

    iget-wide v14, v0, Lc5/t0$b;->l:J

    iget v1, v0, Lc5/t0$b;->m:F

    iget v2, v0, Lc5/t0$b;->n:F

    move/from16 v16, v1

    move/from16 v17, v2

    invoke-direct/range {v9 .. v17}, Lc5/t0$e;-><init>(JJJFF)V

    iget-object v1, v0, Lc5/t0$b;->i:Lc5/u0;

    if-eqz v1, :cond_43

    :goto_41
    move-object v10, v1

    goto :goto_46

    :cond_43
    sget-object v1, Lc5/u0;->s:Lc5/u0;

    goto :goto_41

    :goto_46
    invoke-direct/range {v5 .. v10}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    return-object v5
.end method

.method public final b(Ljava/util/List;)V
    .registers 3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    goto :goto_12

    :cond_10
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_12
    iput-object p1, p0, Lc5/t0$b;->f:Ljava/util/List;

    return-void
.end method

###### Class c5.t0.c (c5.t0$c)
.class public final Lc5/t0$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lc5/t0$c;->a:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lc5/t0$c;

    if-nez v1, :cond_9

    goto :goto_14

    :cond_9
    check-cast p1, Lc5/t0$c;

    iget-wide v1, p0, Lc5/t0$c;->a:J

    iget-wide v3, p1, Lc5/t0$c;->a:J

    cmp-long p1, v1, v3

    if-nez p1, :cond_14

    return v0

    :cond_14
    :goto_14
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 7

    const-wide/16 v0, 0x0

    long-to-int v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/t0$c;->a:J

    const/16 v0, 0x20

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v0, v2

    add-int/2addr v1, v0

    mul-int/lit16 v1, v1, 0x745f

    return v1
.end method

###### Class c5.t0.d (c5.t0$d)
.class public final Lc5/t0$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

###### Class c5.t0.e (c5.t0$e)
.class public final Lc5/t0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:J

.field public final b:J

.field public final c:J

.field public final d:F

.field public final e:F


# direct methods
.method public constructor <init>(JJJFF)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lc5/t0$e;->a:J

    iput-wide p3, p0, Lc5/t0$e;->b:J

    iput-wide p5, p0, Lc5/t0$e;->c:J

    iput p7, p0, Lc5/t0$e;->d:F

    iput p8, p0, Lc5/t0$e;->e:F

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lc5/t0$e;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lc5/t0$e;

    iget-wide v3, p0, Lc5/t0$e;->a:J

    iget-wide v5, p1, Lc5/t0$e;->a:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_35

    iget-wide v3, p0, Lc5/t0$e;->b:J

    iget-wide v5, p1, Lc5/t0$e;->b:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_35

    iget-wide v3, p0, Lc5/t0$e;->c:J

    iget-wide v5, p1, Lc5/t0$e;->c:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_35

    iget v1, p0, Lc5/t0$e;->d:F

    iget v3, p1, Lc5/t0$e;->d:F

    cmpl-float v1, v1, v3

    if-nez v1, :cond_35

    iget v1, p0, Lc5/t0$e;->e:F

    iget p1, p1, Lc5/t0$e;->e:F

    cmpl-float p1, v1, p1

    if-nez p1, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method public final hashCode()I
    .registers 8

    iget-wide v0, p0, Lc5/t0$e;->a:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v3, p0, Lc5/t0$e;->b:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v0, v3

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v3, p0, Lc5/t0$e;->c:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v0, v3

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    const/4 v0, 0x0

    iget v2, p0, Lc5/t0$e;->d:F

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-eqz v4, :cond_29

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    goto :goto_2a

    :cond_29
    const/4 v2, 0x0

    :goto_2a
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lc5/t0$e;->e:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_37

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    :cond_37
    add-int/2addr v1, v0

    return v1
.end method

###### Class c5.t0.f (c5.t0$f)
.class public final Lc5/t0$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/t0$f;->a:Landroid/net/Uri;

    iput-object p2, p0, Lc5/t0$f;->b:Ljava/lang/String;

    iput-object p5, p0, Lc5/t0$f;->c:Ljava/util/List;

    iput-object p6, p0, Lc5/t0$f;->d:Ljava/util/List;

    iput-object p7, p0, Lc5/t0$f;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_4c

    :cond_3
    instance-of v0, p1, Lc5/t0$f;

    if-nez v0, :cond_8

    goto :goto_4e

    :cond_8
    check-cast p1, Lc5/t0$f;

    iget-object v0, p0, Lc5/t0$f;->a:Landroid/net/Uri;

    iget-object v1, p1, Lc5/t0$f;->a:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lc5/t0$f;->b:Ljava/lang/String;

    iget-object v1, p1, Lc5/t0$f;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lc5/t0$f;->c:Ljava/util/List;

    iget-object v1, p1, Lc5/t0$f;->c:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lc5/t0$f;->d:Ljava/util/List;

    iget-object v1, p1, Lc5/t0$f;->d:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lc5/t0$f;->e:Ljava/lang/Object;

    iget-object p1, p1, Lc5/t0$f;->e:Ljava/lang/Object;

    invoke-static {v0, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4e

    :goto_4c
    const/4 p1, 0x1

    return p1

    :cond_4e
    :goto_4e
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lc5/t0$f;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x0

    iget-object v2, p0, Lc5/t0$f;->b:Ljava/lang/String;

    if-nez v2, :cond_f

    const/4 v2, 0x0

    goto :goto_13

    :cond_f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_13
    add-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0x745f

    iget-object v2, p0, Lc5/t0$f;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit16 v2, v2, 0x3c1

    iget-object v0, p0, Lc5/t0$f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lc5/t0$f;->e:Ljava/lang/Object;

    if-nez v2, :cond_2d

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_31
    add-int/2addr v0, v1

    return v0
.end method
