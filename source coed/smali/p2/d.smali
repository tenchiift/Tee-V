###### Class p2.d (p2.d)
.class public final Lp2/d;
.super Ljava/lang/Object;

# interfaces
.implements Lq2/c$a;


# static fields
.field public static final synthetic d:I


# instance fields
.field public final a:Lp2/c;

.field public final b:[Lq2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lq2/c<",
            "*>;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkConstraintsTracker"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lw2/a;Lp2/c;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p3, p0, Lp2/d;->a:Lp2/c;

    new-instance p3, Lq2/a;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v0

    iget-object v0, v0, Lr2/g;->a:Lr2/a;

    invoke-direct {p3, v0}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v0, Lq2/b;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v1

    iget-object v1, v1, Lr2/g;->b:Lr2/b;

    invoke-direct {v0, v1}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v1, Lq2/h;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v2

    iget-object v2, v2, Lr2/g;->d:Lr2/f;

    invoke-direct {v1, v2}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v2, Lq2/d;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v3

    iget-object v3, v3, Lr2/g;->c:Lr2/e;

    invoke-direct {v2, v3}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v3, Lq2/g;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v4

    iget-object v4, v4, Lr2/g;->c:Lr2/e;

    invoke-direct {v3, v4}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v4, Lq2/f;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object v5

    iget-object v5, v5, Lr2/g;->c:Lr2/e;

    invoke-direct {v4, v5}, Lq2/c;-><init>(Lr2/d;)V

    new-instance v5, Lq2/e;

    invoke-static {p1, p2}, Lr2/g;->a(Landroid/content/Context;Lw2/a;)Lr2/g;

    move-result-object p1

    iget-object p1, p1, Lr2/g;->c:Lr2/e;

    invoke-direct {v5, p1}, Lq2/c;-><init>(Lr2/d;)V

    const/4 p1, 0x7

    new-array p1, p1, [Lq2/c;

    const/4 p2, 0x0

    aput-object p3, p1, p2

    const/4 p2, 0x1

    aput-object v0, p1, p2

    const/4 p2, 0x2

    aput-object v1, p1, p2

    const/4 p2, 0x3

    aput-object v2, p1, p2

    const/4 p2, 0x4

    aput-object v3, p1, p2

    const/4 p2, 0x5

    aput-object v4, p1, p2

    const/4 p2, 0x6

    aput-object v5, p1, p2

    iput-object p1, p0, Lp2/d;->b:[Lq2/c;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp2/d;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .registers 9

    iget-object v0, p0, Lp2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lp2/d;->b:[Lq2/c;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_2e

    aget-object v5, v1, v4

    iget-object v6, v5, Lq2/c;->b:Ljava/lang/Object;

    if-eqz v6, :cond_2b

    invoke-virtual {v5, v6}, Lq2/c;->c(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2b

    iget-object v5, v5, Lq2/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    new-array v1, v3, [Ljava/lang/Throwable;

    invoke-virtual {p1, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    monitor-exit v0

    return v3

    :catchall_29
    move-exception p1

    goto :goto_31

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_2e
    const/4 p1, 0x1

    monitor-exit v0

    return p1

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_29

    throw p1
.end method

.method public final b(Ljava/util/ArrayList;)V
    .registers 4

    iget-object v0, p0, Lp2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lp2/d;->a:Lp2/c;

    if-eqz v1, :cond_d

    invoke-interface {v1, p1}, Lp2/c;->b(Ljava/util/List;)V

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_f

    :cond_d
    :goto_d
    monitor-exit v0

    return-void

    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_b

    throw p1
.end method

.method public final c(Ljava/util/Collection;)V
    .registers 10

    iget-object v0, p0, Lp2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lp2/d;->b:[Lq2/c;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_1d

    aget-object v5, v1, v4

    iget-object v6, v5, Lq2/c;->d:Lq2/c$a;

    if-eqz v6, :cond_18

    const/4 v6, 0x0

    iput-object v6, v5, Lq2/c;->d:Lq2/c$a;

    iget-object v7, v5, Lq2/c;->b:Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Lq2/c;->e(Lq2/c$a;Ljava/lang/Object;)V

    :cond_18
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :catchall_1b
    move-exception p1

    goto :goto_42

    :cond_1d
    iget-object v1, p0, Lp2/d;->b:[Lq2/c;

    array-length v2, v1

    const/4 v4, 0x0

    :goto_21
    if-ge v4, v2, :cond_2b

    aget-object v5, v1, v4

    invoke-virtual {v5, p1}, Lq2/c;->d(Ljava/lang/Iterable;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    :cond_2b
    iget-object p1, p0, Lp2/d;->b:[Lq2/c;

    array-length v1, p1

    :goto_2e
    if-ge v3, v1, :cond_40

    aget-object v2, p1, v3

    iget-object v4, v2, Lq2/c;->d:Lq2/c$a;

    if-eq v4, p0, :cond_3d

    iput-object p0, v2, Lq2/c;->d:Lq2/c$a;

    iget-object v4, v2, Lq2/c;->b:Ljava/lang/Object;

    invoke-virtual {v2, p0, v4}, Lq2/c;->e(Lq2/c$a;Ljava/lang/Object;)V

    :cond_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    :cond_40
    monitor-exit v0

    return-void

    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_1b

    throw p1
.end method

.method public final d()V
    .registers 8

    iget-object v0, p0, Lp2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lp2/d;->b:[Lq2/c;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_20

    aget-object v4, v1, v3

    iget-object v5, v4, Lq2/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1b

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iget-object v5, v4, Lq2/c;->c:Lr2/d;

    invoke-virtual {v5, v4}, Lr2/d;->b(Lq2/c;)V

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :catchall_1e
    move-exception v1

    goto :goto_22

    :cond_20
    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_1e

    throw v1
.end method
