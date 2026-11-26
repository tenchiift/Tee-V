###### Class dd.b (dd.b)
.class public abstract Ldd/b;
.super Ljava/lang/Object;


# instance fields
.field public a:[Ldd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TS;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ldd/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ldd/b;->a:[Ldd/d;

    if-nez v0, :cond_e

    invoke-virtual {p0}, Ldd/b;->d()[Ldd/d;

    move-result-object v0

    iput-object v0, p0, Ldd/b;->a:[Ldd/d;

    goto :goto_21

    :catchall_c
    move-exception v0

    goto :goto_43

    :cond_e
    iget v1, p0, Ldd/b;->b:I

    array-length v2, v0

    if-lt v1, v2, :cond_21

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [Ldd/d;

    iput-object v1, p0, Ldd/b;->a:[Ldd/d;

    check-cast v0, [Ldd/d;

    :cond_21
    :goto_21
    iget v1, p0, Ldd/b;->c:I

    :cond_23
    aget-object v2, v0, v1

    if-nez v2, :cond_2d

    invoke-virtual {p0}, Ldd/b;->b()Ldd/d;

    move-result-object v2

    aput-object v2, v0, v1

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    array-length v3, v0

    if-lt v1, v3, :cond_33

    const/4 v1, 0x0

    :cond_33
    invoke-virtual {v2, p0}, Ldd/d;->a(Ldd/b;)Z

    move-result v3

    if-eqz v3, :cond_23

    iput v1, p0, Ldd/b;->c:I

    iget v0, p0, Ldd/b;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldd/b;->b:I
    :try_end_41
    .catchall {:try_start_1 .. :try_end_41} :catchall_c

    monitor-exit p0

    return-object v2

    :goto_43
    monitor-exit p0

    throw v0
.end method

.method public abstract b()Ldd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation
.end method

.method public abstract d()[Ldd/d;
.end method

.method public final e(Ldd/d;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget v0, p0, Ldd/b;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldd/b;->b:I

    const/4 v1, 0x0

    if-nez v0, :cond_f

    iput v1, p0, Ldd/b;->c:I

    goto :goto_f

    :catchall_d
    move-exception p1

    goto :goto_24

    :cond_f
    :goto_f
    invoke-virtual {p1, p0}, Ldd/d;->b(Ldd/b;)[Lgc/d;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_d

    monitor-exit p0

    array-length v0, p1

    :goto_15
    if-ge v1, v0, :cond_23

    aget-object v2, p1, v1

    if-eqz v2, :cond_20

    sget-object v3, Lcc/r;->a:Lcc/r;

    invoke-interface {v2, v3}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_23
    return-void

    :goto_24
    monitor-exit p0

    throw p1
.end method
