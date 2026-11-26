###### Class g6.m (g6.m)
.class public final Lg6/m;
.super Lg6/f;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg6/f<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field public final j:Lg6/q;

.field public final k:Z

.field public final l:Lc5/q1$c;

.field public final m:Lc5/q1$b;

.field public n:Lg6/m$a;

.field public o:Lg6/l;

.field public p:Z

.field public q:Z

.field public r:Z


# direct methods
.method public constructor <init>(Lg6/q;Z)V
    .registers 5

    invoke-direct {p0}, Lg6/f;-><init>()V

    iput-object p1, p0, Lg6/m;->j:Lg6/q;

    if-eqz p2, :cond_c

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p2, 0x1

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :goto_d
    iput-boolean p2, p0, Lg6/m;->k:Z

    new-instance p2, Lc5/q1$c;

    invoke-direct {p2}, Lc5/q1$c;-><init>()V

    iput-object p2, p0, Lg6/m;->l:Lc5/q1$c;

    new-instance p2, Lc5/q1$b;

    invoke-direct {p2}, Lc5/q1$b;-><init>()V

    iput-object p2, p0, Lg6/m;->m:Lc5/q1$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Lg6/q;->c()Lc5/t0;

    move-result-object p1

    new-instance p2, Lg6/m$a;

    new-instance v0, Lg6/m$b;

    invoke-direct {v0, p1}, Lg6/m$b;-><init>(Lc5/t0;)V

    sget-object p1, Lc5/q1$c;->r:Ljava/lang/Object;

    sget-object v1, Lg6/m$a;->e:Ljava/lang/Object;

    invoke-direct {p2, v0, p1, v1}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p2, p0, Lg6/m;->n:Lg6/m$a;

    return-void
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lg6/m;->j:Lg6/q;

    invoke-interface {v0}, Lg6/q;->c()Lc5/t0;

    move-result-object v0

    return-object v0
.end method

.method public final k()V
    .registers 1

    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 4

    move-object v0, p1

    check-cast v0, Lg6/l;

    iget-object v1, v0, Lg6/l;->e:Lg6/o;

    if-eqz v1, :cond_11

    iget-object v1, v0, Lg6/l;->d:Lg6/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lg6/l;->e:Lg6/o;

    invoke-interface {v1, v0}, Lg6/q;->l(Lg6/o;)V

    :cond_11
    iget-object v0, p0, Lg6/m;->o:Lg6/l;

    if-ne p1, v0, :cond_18

    const/4 p1, 0x0

    iput-object p1, p0, Lg6/m;->o:Lg6/l;

    :cond_18
    return-void
.end method

.method public final bridge synthetic n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 5

    invoke-virtual {p0, p1, p2, p3, p4}, Lg6/m;->y(Lg6/q$a;Lc7/m;J)Lg6/l;

    move-result-object p1

    return-object p1
.end method

.method public final s(Lc7/c0;)V
    .registers 3

    iput-object p1, p0, Lg6/f;->i:Lc7/c0;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lg6/f;->h:Landroid/os/Handler;

    iget-boolean v0, p0, Lg6/m;->k:Z

    if-nez v0, :cond_15

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg6/m;->p:Z

    iget-object v0, p0, Lg6/m;->j:Lg6/q;

    invoke-virtual {p0, p1, v0}, Lg6/f;->x(Ljava/lang/Object;Lg6/q;)V

    :cond_15
    return-void
.end method

.method public final u()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg6/m;->q:Z

    iput-boolean v0, p0, Lg6/m;->p:Z

    invoke-super {p0}, Lg6/f;->u()V

    return-void
.end method

.method public final v(Ljava/lang/Object;Lg6/q$a;)Lg6/q$a;
    .registers 4

    check-cast p1, Ljava/lang/Void;

    iget-object p1, p2, Lg6/p;->a:Ljava/lang/Object;

    iget-object v0, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v0, v0, Lg6/m$a;->d:Ljava/lang/Object;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object p1, Lg6/m$a;->e:Ljava/lang/Object;

    :cond_12
    invoke-virtual {p2, p1}, Lg6/q$a;->b(Ljava/lang/Object;)Lg6/q$a;

    move-result-object p1

    return-object p1
.end method

.method public final w(Ljava/lang/Object;Lg6/a;Lc5/q1;)V
    .registers 15

    move-object v1, p1

    check-cast v1, Ljava/lang/Void;

    iget-boolean v1, p0, Lg6/m;->q:Z

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    new-instance v2, Lg6/m$a;

    iget-object v3, v1, Lg6/m$a;->c:Ljava/lang/Object;

    iget-object v1, v1, Lg6/m$a;->d:Ljava/lang/Object;

    invoke-direct {v2, p3, v3, v1}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v0, p0, Lg6/m;->o:Lg6/l;

    if-eqz v0, :cond_bf

    iget-wide v0, v0, Lg6/l;->h:J

    invoke-virtual {p0, v0, v1}, Lg6/m;->z(J)V

    goto/16 :goto_bf

    :cond_1f
    invoke-virtual {p3}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_43

    iget-boolean v1, p0, Lg6/m;->r:Z

    if-eqz v1, :cond_35

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    new-instance v2, Lg6/m$a;

    iget-object v3, v1, Lg6/m$a;->c:Ljava/lang/Object;

    iget-object v1, v1, Lg6/m$a;->d:Ljava/lang/Object;

    invoke-direct {v2, p3, v3, v1}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3f

    :cond_35
    sget-object v1, Lc5/q1$c;->r:Ljava/lang/Object;

    sget-object v2, Lg6/m$a;->e:Ljava/lang/Object;

    new-instance v3, Lg6/m$a;

    invoke-direct {v3, p3, v1, v2}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v3

    :goto_3f
    iput-object v2, p0, Lg6/m;->n:Lg6/m$a;

    goto/16 :goto_bf

    :cond_43
    const/4 v1, 0x0

    iget-object v2, p0, Lg6/m;->l:Lc5/q1$c;

    invoke-virtual {p3, v1, v2}, Lc5/q1;->n(ILc5/q1$c;)V

    iget-wide v3, v2, Lc5/q1$c;->m:J

    iget-object v6, v2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget-object v5, p0, Lg6/m;->o:Lg6/l;

    if-eqz v5, :cond_70

    iget-wide v7, v5, Lg6/l;->b:J

    iget-object v9, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v5, v5, Lg6/l;->a:Lg6/q$a;

    iget-object v5, v5, Lg6/p;->a:Ljava/lang/Object;

    iget-object v10, p0, Lg6/m;->m:Lc5/q1$b;

    invoke-virtual {v9, v5, v10}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-wide v9, v10, Lc5/q1$b;->e:J

    add-long/2addr v9, v7

    iget-object v5, p0, Lg6/m;->n:Lg6/m$a;

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v1, v2, v7, v8}, Lg6/m$a;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-wide v1, v2, Lc5/q1$c;->m:J

    cmp-long v5, v9, v1

    if-eqz v5, :cond_70

    move-wide v4, v9

    goto :goto_71

    :cond_70
    move-wide v4, v3

    :goto_71
    iget-object v2, p0, Lg6/m;->m:Lc5/q1$b;

    const/4 v3, 0x0

    iget-object v1, p0, Lg6/m;->l:Lc5/q1$c;

    move-object v0, p3

    invoke-virtual/range {v0 .. v5}, Lc5/q1;->i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;

    move-result-object v1

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget-boolean v1, p0, Lg6/m;->r:Z

    if-eqz v1, :cond_95

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    new-instance v2, Lg6/m$a;

    iget-object v5, v1, Lg6/m$a;->c:Ljava/lang/Object;

    iget-object v1, v1, Lg6/m$a;->d:Ljava/lang/Object;

    invoke-direct {v2, p3, v5, v1}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_9b

    :cond_95
    new-instance v1, Lg6/m$a;

    invoke-direct {v1, p3, v6, v2}, Lg6/m$a;-><init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v1

    :goto_9b
    iput-object v2, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v0, p0, Lg6/m;->o:Lg6/l;

    if-eqz v0, :cond_bf

    invoke-virtual {p0, v3, v4}, Lg6/m;->z(J)V

    iget-object v0, v0, Lg6/l;->a:Lg6/q$a;

    iget-object v1, v0, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v2, v2, Lg6/m$a;->d:Ljava/lang/Object;

    if-eqz v2, :cond_ba

    sget-object v2, Lg6/m$a;->e:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ba

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v1, v1, Lg6/m$a;->d:Ljava/lang/Object;

    :cond_ba
    invoke-virtual {v0, v1}, Lg6/q$a;->b(Ljava/lang/Object;)Lg6/q$a;

    move-result-object v0

    goto :goto_c0

    :cond_bf
    :goto_bf
    const/4 v0, 0x0

    :goto_c0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lg6/m;->r:Z

    iput-boolean v1, p0, Lg6/m;->q:Z

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    invoke-virtual {p0, v1}, Lg6/a;->t(Lc5/q1;)V

    if-eqz v0, :cond_d4

    iget-object v1, p0, Lg6/m;->o:Lg6/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v0}, Lg6/l;->b(Lg6/q$a;)V

    :cond_d4
    return-void
.end method

.method public final y(Lg6/q$a;Lc7/m;J)Lg6/l;
    .registers 6

    new-instance v0, Lg6/l;

    invoke-direct {v0, p1, p2, p3, p4}, Lg6/l;-><init>(Lg6/q$a;Lc7/m;J)V

    iget-object p2, v0, Lg6/l;->d:Lg6/q;

    const/4 p3, 0x1

    if-nez p2, :cond_c

    const/4 p2, 0x1

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :goto_d
    invoke-static {p2}, Ld7/a;->d(Z)V

    iget-object p2, p0, Lg6/m;->j:Lg6/q;

    iput-object p2, v0, Lg6/l;->d:Lg6/q;

    iget-boolean p4, p0, Lg6/m;->q:Z

    if-eqz p4, :cond_34

    iget-object p2, p1, Lg6/p;->a:Ljava/lang/Object;

    iget-object p3, p0, Lg6/m;->n:Lg6/m$a;

    iget-object p3, p3, Lg6/m$a;->d:Ljava/lang/Object;

    if-eqz p3, :cond_2c

    sget-object p3, Lg6/m$a;->e:Ljava/lang/Object;

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2c

    iget-object p2, p0, Lg6/m;->n:Lg6/m$a;

    iget-object p2, p2, Lg6/m$a;->d:Ljava/lang/Object;

    :cond_2c
    invoke-virtual {p1, p2}, Lg6/q$a;->b(Ljava/lang/Object;)Lg6/q$a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lg6/l;->b(Lg6/q$a;)V

    return-object v0

    :cond_34
    iput-object v0, p0, Lg6/m;->o:Lg6/l;

    iget-boolean p1, p0, Lg6/m;->p:Z

    if-nez p1, :cond_40

    iput-boolean p3, p0, Lg6/m;->p:Z

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Lg6/f;->x(Ljava/lang/Object;Lg6/q;)V

    :cond_40
    return-object v0
.end method

.method public final z(J)V
    .registers 9
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "unpreparedMaskingMediaPeriod"
        }
    .end annotation

    iget-object v0, p0, Lg6/m;->o:Lg6/l;

    iget-object v1, p0, Lg6/m;->n:Lg6/m$a;

    iget-object v2, v0, Lg6/l;->a:Lg6/q$a;

    iget-object v2, v2, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lg6/m$a;->b(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_10

    return-void

    :cond_10
    iget-object v2, p0, Lg6/m;->n:Lg6/m$a;

    const/4 v3, 0x0

    iget-object v4, p0, Lg6/m;->m:Lc5/q1$b;

    invoke-virtual {v2, v1, v4, v3}, Lg6/m$a;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-wide v1, v4, Lc5/q1$b;->d:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    if-eqz v5, :cond_30

    cmp-long v3, p1, v1

    if-ltz v3, :cond_30

    const-wide/16 p1, 0x1

    sub-long/2addr v1, p1

    const-wide/16 p1, 0x0

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    :cond_30
    iput-wide p1, v0, Lg6/l;->h:J

    return-void
.end method

###### Class g6.m.a (g6.m$a)
.class public final Lg6/m$a;
.super Lg6/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final e:Ljava/lang/Object;


# instance fields
.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg6/m$a;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lc5/q1;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0, p1}, Lg6/i;-><init>(Lc5/q1;)V

    iput-object p2, p0, Lg6/m$a;->c:Ljava/lang/Object;

    iput-object p3, p0, Lg6/m$a;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 3

    sget-object v0, Lg6/m$a;->e:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lg6/m$a;->d:Ljava/lang/Object;

    if-eqz v0, :cond_d

    move-object p1, v0

    :cond_d
    iget-object v0, p0, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v0, p1}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 5

    iget-object v0, p0, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v0, p1, p2, p3}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object p1, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    iget-object v0, p0, Lg6/m$a;->d:Ljava/lang/Object;

    invoke-static {p1, v0}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    if-eqz p3, :cond_15

    sget-object p1, Lg6/m$a;->e:Ljava/lang/Object;

    iput-object p1, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    :cond_15
    return-object p2
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v0, p1}, Lc5/q1;->l(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lg6/m$a;->d:Ljava/lang/Object;

    invoke-static {p1, v0}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object p1, Lg6/m$a;->e:Ljava/lang/Object;

    :cond_10
    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 6

    iget-object v0, p0, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v0, p1, p2, p3, p4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-object p1, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget-object p3, p0, Lg6/m$a;->c:Ljava/lang/Object;

    invoke-static {p1, p3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    sget-object p1, Lc5/q1$c;->r:Ljava/lang/Object;

    iput-object p1, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    :cond_13
    return-object p2
.end method

###### Class g6.m.b (g6.m$b)
.class public final Lg6/m$b;
.super Lc5/q1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Lc5/t0;


# direct methods
.method public constructor <init>(Lc5/t0;)V
    .registers 2

    invoke-direct {p0}, Lc5/q1;-><init>()V

    iput-object p1, p0, Lg6/m$b;->b:Lc5/t0;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 3

    sget-object v0, Lg6/m$a;->e:Ljava/lang/Object;

    if-ne p1, v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    const/4 p1, -0x1

    return p1
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 6

    const/4 p1, 0x0

    const/4 v0, 0x0

    if-eqz p3, :cond_9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_a

    :cond_9
    move-object v1, v0

    :goto_a
    if-eqz p3, :cond_e

    sget-object v0, Lg6/m$a;->e:Ljava/lang/Object;

    :cond_e
    sget-object p3, Lh6/a;->c:Lh6/a;

    iput-object v1, p2, Lc5/q1$b;->a:Ljava/lang/Object;

    iput-object v0, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    iput p1, p2, Lc5/q1$b;->c:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p2, Lc5/q1$b;->d:J

    const-wide/16 v0, 0x0

    iput-wide v0, p2, Lc5/q1$b;->e:J

    iput-object p3, p2, Lc5/q1$b;->g:Lh6/a;

    const/4 p1, 0x1

    iput-boolean p1, p2, Lc5/q1$b;->f:Z

    return-object p2
.end method

.method public final h()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 2

    sget-object p1, Lg6/m$a;->e:Ljava/lang/Object;

    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 26

    sget-object v1, Lc5/q1$c;->r:Ljava/lang/Object;

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    move-object/from16 v0, p0

    iget-object v2, v0, Lg6/m$b;->b:Lc5/t0;

    const/4 v3, 0x0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v17, 0x0

    move-object/from16 v0, p2

    invoke-virtual/range {v0 .. v20}, Lc5/q1$c;->b(Ljava/lang/Object;Lc5/t0;Ljava/lang/Object;JJJZZLc5/t0$e;JJIIJ)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lc5/q1$c;->l:Z

    return-object v0
.end method

.method public final o()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
