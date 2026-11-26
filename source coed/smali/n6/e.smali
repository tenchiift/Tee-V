###### Class n6.e (n6.e)
.class public final Ln6/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Ln6/e$a;",
            ">;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Ln6/d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {p0}, Ln6/e;->e()V

    return-void
.end method

.method public static b(II)I
    .registers 6

    sub-int v0, p0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0x3e8

    if-le v1, v2, :cond_1e

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result v3

    sub-int/2addr v1, v3

    const v3, 0xffff

    add-int/2addr v1, v3

    if-ge v1, v2, :cond_1e

    if-ge p0, p1, :cond_1c

    return v1

    :cond_1c
    neg-int p0, v1

    return p0

    :cond_1e
    return v0
.end method


# virtual methods
.method public final declared-synchronized a(Ln6/e$a;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p1, Ln6/e$a;->a:Ln6/c;

    iget v0, v0, Ln6/c;->c:I

    iput v0, p0, Ln6/e;->b:I

    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-void

    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method public final declared-synchronized c(Ln6/c;J)V
    .registers 10

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v0

    const/16 v1, 0x1388

    if-ge v0, v1, :cond_6c

    iget v0, p1, Ln6/c;->c:I

    iget-boolean v1, p0, Ln6/e;->d:Z

    const v2, 0xfffe

    const v3, 0xffff

    const/4 v4, 0x1

    if-nez v1, :cond_31

    invoke-virtual {p0}, Ln6/e;->e()V

    if-nez v0, :cond_1e

    goto :goto_21

    :cond_1e
    sub-int/2addr v0, v4

    rem-int v2, v0, v3

    :goto_21
    iput v2, p0, Ln6/e;->c:I

    iput-boolean v4, p0, Ln6/e;->d:Z

    new-instance v0, Ln6/e$a;

    invoke-direct {v0, p1, p2, p3}, Ln6/e$a;-><init>(Ln6/c;J)V

    invoke-virtual {p0, v0}, Ln6/e;->a(Ln6/e$a;)V
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2f

    monitor-exit p0

    return-void

    :catchall_2f
    move-exception p1

    goto :goto_74

    :cond_31
    :try_start_31
    iget v1, p0, Ln6/e;->b:I

    add-int/2addr v1, v4

    rem-int/2addr v1, v3

    invoke-static {v0, v1}, Ln6/e;->b(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v5, 0x3e8

    if-ge v1, v5, :cond_55

    iget v1, p0, Ln6/e;->c:I

    invoke-static {v0, v1}, Ln6/e;->b(II)I

    move-result v0

    if-lez v0, :cond_53

    new-instance v0, Ln6/e$a;

    invoke-direct {v0, p1, p2, p3}, Ln6/e$a;-><init>(Ln6/c;J)V

    invoke-virtual {p0, v0}, Ln6/e;->a(Ln6/e$a;)V
    :try_end_51
    .catchall {:try_start_31 .. :try_end_51} :catchall_2f

    monitor-exit p0

    return-void

    :cond_53
    monitor-exit p0

    return-void

    :cond_55
    if-nez v0, :cond_58

    goto :goto_5b

    :cond_58
    sub-int/2addr v0, v4

    :try_start_59
    rem-int v2, v0, v3

    :goto_5b
    iput v2, p0, Ln6/e;->c:I

    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    new-instance v0, Ln6/e$a;

    invoke-direct {v0, p1, p2, p3}, Ln6/e$a;-><init>(Ln6/c;J)V

    invoke-virtual {p0, v0}, Ln6/e;->a(Ln6/e$a;)V
    :try_end_6a
    .catchall {:try_start_59 .. :try_end_6a} :catchall_2f

    monitor-exit p0

    return-void

    :cond_6c
    :try_start_6c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Queue size limit of 5000 reached."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_74
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_2f

    throw p1
.end method

.method public final declared-synchronized d(J)Ln6/c;
    .registers 9

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_2b

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    monitor-exit p0

    return-object v1

    :cond_c
    :try_start_c
    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln6/e$a;

    iget-object v2, v0, Ln6/e$a;->a:Ln6/c;

    iget v2, v2, Ln6/c;->c:I

    iget v3, p0, Ln6/e;->c:I

    add-int/lit8 v3, v3, 0x1

    const v4, 0xffff

    rem-int/2addr v3, v4

    if-eq v2, v3, :cond_2d

    iget-wide v3, v0, Ln6/e$a;->b:J
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_2b

    cmp-long v5, p1, v3

    if-ltz v5, :cond_29

    goto :goto_2d

    :cond_29
    monitor-exit p0

    return-object v1

    :catchall_2b
    move-exception p1

    goto :goto_38

    :cond_2d
    :goto_2d
    :try_start_2d
    iget-object p1, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/util/TreeSet;->pollFirst()Ljava/lang/Object;

    iput v2, p0, Ln6/e;->c:I

    iget-object p1, v0, Ln6/e$a;->a:Ln6/c;
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_2b

    monitor-exit p0

    return-object p1

    :goto_38
    :try_start_38
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_2b

    throw p1
.end method

.method public final declared-synchronized e()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Ln6/e;->a:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln6/e;->d:Z

    const/4 v0, -0x1

    iput v0, p0, Ln6/e;->c:I

    iput v0, p0, Ln6/e;->b:I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v0
.end method

###### Class n6.e.a (n6.e$a)
.class public final Ln6/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ln6/c;

.field public final b:J


# direct methods
.method public constructor <init>(Ln6/c;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln6/e$a;->a:Ln6/c;

    iput-wide p2, p0, Ln6/e$a;->b:J

    return-void
.end method
