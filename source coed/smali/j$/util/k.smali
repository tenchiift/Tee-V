###### Class j$.util.k (j$.util.k)
.class public final Lj$/util/k;
.super Lj$/util/i;

# interfaces
.implements Ljava/util/RandomAccess;


# static fields
.field private static final serialVersionUID:J = 0x153e0c6c865668d2L


# direct methods
.method private writeReplace()Ljava/lang/Object;
    .registers 3

    new-instance v0, Lj$/util/i;

    iget-object v1, p0, Lj$/util/i;->c:Ljava/util/List;

    invoke-direct {v0, v1}, Lj$/util/i;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public final subList(II)Ljava/util/List;
    .registers 6

    iget-object v0, p0, Lj$/util/h;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    new-instance v1, Lj$/util/k;

    iget-object v2, p0, Lj$/util/i;->c:Ljava/util/List;

    invoke-interface {v2, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lj$/util/h;->b:Ljava/lang/Object;

    invoke-direct {v1, p1, p2}, Lj$/util/i;-><init>(Ljava/util/List;Ljava/lang/Object;)V

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception p1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw p1
.end method
