###### Class s6.d (s6.d)
.class public abstract Ls6/d;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/e;


# instance fields
.field public final a:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ls6/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lr6/i;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/PriorityQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/PriorityQueue<",
            "Ls6/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public d:Ls6/d$a;

.field public e:J

.field public f:J


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    const/16 v2, 0xa

    if-ge v1, v2, :cond_1d

    iget-object v2, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    new-instance v3, Ls6/d$a;

    invoke-direct {v3}, Ls6/d$a;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1d
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Ls6/d;->b:Ljava/util/ArrayDeque;

    :goto_24
    const/4 v1, 0x2

    if-ge v0, v1, :cond_3c

    iget-object v1, p0, Ls6/d;->b:Ljava/util/ArrayDeque;

    new-instance v2, Ls6/d$b;

    new-instance v3, Lc5/y;

    const/4 v4, 0x4

    invoke-direct {v3, p0, v4}, Lc5/y;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2}, Lr6/i;-><init>()V

    iput-object v3, v2, Ls6/d$b;->f:Lc5/y;

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    :cond_3c
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-direct {v0}, Ljava/util/PriorityQueue;-><init>()V

    iput-object v0, p0, Ls6/d;->c:Ljava/util/PriorityQueue;

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    iput-wide p1, p0, Ls6/d;->e:J

    return-void
.end method

.method public abstract b()Le8/m;
.end method

.method public abstract c(Ls6/d$a;)V
.end method

.method public d()Lr6/i;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    iget-object v0, p0, Ls6/d;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_69

    :cond_9
    :goto_9
    iget-object v1, p0, Ls6/d;->c:Ljava/util/PriorityQueue;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_69

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls6/d$a;

    sget v3, Ld7/j0;->a:I

    iget-wide v2, v2, Lf5/g;->e:J

    iget-wide v4, p0, Ls6/d;->e:J

    cmp-long v6, v2, v4

    if-gtz v6, :cond_69

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls6/d$a;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lf5/a;->g(I)Z

    move-result v3

    iget-object v4, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    if-eqz v3, :cond_40

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr6/i;

    invoke-virtual {v0, v2}, Lf5/a;->c(I)V

    invoke-virtual {v1}, Lf5/g;->f()V

    invoke-virtual {v4, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_40
    invoke-virtual {p0, v1}, Ls6/d;->c(Ls6/d$a;)V

    invoke-virtual {p0}, Ls6/d;->e()Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-virtual {p0}, Ls6/d;->b()Le8/m;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr6/i;

    iget-wide v5, v1, Lf5/g;->e:J

    iput-wide v5, v0, Lf5/i;->b:J

    iput-object v2, v0, Lr6/i;->d:Lr6/d;

    iput-wide v5, v0, Lr6/i;->e:J

    invoke-virtual {v1}, Lf5/g;->f()V

    invoke-virtual {v4, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_62
    invoke-virtual {v1}, Lf5/g;->f()V

    invoke-virtual {v4, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_69
    :goto_69
    const/4 v0, 0x0

    return-object v0
.end method

.method public final dequeueInputBuffer()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    iget-object v0, p0, Ls6/d;->d:Ls6/d$a;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x0

    return-object v0

    :cond_14
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls6/d$a;

    iput-object v0, p0, Ls6/d;->d:Ls6/d$a;

    return-object v0
.end method

.method public bridge synthetic dequeueOutputBuffer()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    invoke-virtual {p0}, Ls6/d;->d()Lr6/i;

    move-result-object v0

    return-object v0
.end method

.method public abstract e()Z
.end method

.method public flush()V
    .registers 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ls6/d;->f:J

    iput-wide v0, p0, Ls6/d;->e:J

    :goto_6
    iget-object v0, p0, Ls6/d;->c:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    iget-object v2, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    if-nez v1, :cond_1f

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls6/d$a;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0}, Lf5/g;->f()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_1f
    iget-object v0, p0, Ls6/d;->d:Ls6/d$a;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lf5/g;->f()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Ls6/d;->d:Ls6/d$a;

    :cond_2c
    return-void
.end method

.method public final queueInputBuffer(Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    check-cast p1, Lr6/h;

    iget-object v0, p0, Ls6/d;->d:Ls6/d$a;

    if-ne p1, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->b(Z)V

    check-cast p1, Ls6/d$a;

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {p1}, Lf5/g;->f()V

    iget-object v0, p0, Ls6/d;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_1f
    iget-wide v0, p0, Ls6/d;->f:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Ls6/d;->f:J

    iput-wide v0, p1, Ls6/d$a;->j:J

    iget-object v0, p0, Ls6/d;->c:Ljava/util/PriorityQueue;

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    :goto_2d
    const/4 p1, 0x0

    iput-object p1, p0, Ls6/d;->d:Ls6/d$a;

    return-void
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class s6.d.a (s6.d$a)
.class public final Ls6/d$a;
.super Lr6/h;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr6/h;",
        "Ljava/lang/Comparable<",
        "Ls6/d$a;",
        ">;"
    }
.end annotation


# instance fields
.field public j:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lr6/h;-><init>()V

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 8

    check-cast p1, Ls6/d$a;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lf5/a;->g(I)Z

    move-result v1

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v2

    if-eq v1, v2, :cond_14

    invoke-virtual {p0, v0}, Lf5/a;->g(I)Z

    move-result p1

    if-eqz p1, :cond_30

    goto :goto_2e

    :cond_14
    iget-wide v0, p0, Lf5/g;->e:J

    iget-wide v2, p1, Lf5/g;->e:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2a

    iget-wide v0, p0, Ls6/d$a;->j:J

    iget-wide v4, p1, Ls6/d$a;->j:J

    sub-long/2addr v0, v4

    cmp-long p1, v0, v2

    if-nez p1, :cond_2a

    const/4 p1, 0x0

    return p1

    :cond_2a
    cmp-long p1, v0, v2

    if-lez p1, :cond_30

    :goto_2e
    const/4 p1, 0x1

    return p1

    :cond_30
    const/4 p1, -0x1

    return p1
.end method

###### Class s6.d.b (s6.d$b)
.class public final Ls6/d$b;
.super Lr6/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public f:Lc5/y;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final h()V
    .registers 2

    iget-object v0, p0, Ls6/d$b;->f:Lc5/y;

    iget-object v0, v0, Lc5/y;->b:Ljava/lang/Object;

    check-cast v0, Ls6/d;

    invoke-virtual {p0}, Lr6/i;->f()V

    iget-object v0, v0, Ls6/d;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-void
.end method
