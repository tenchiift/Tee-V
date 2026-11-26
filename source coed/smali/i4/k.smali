###### Class i4.k (i4.k)
.class public final Li4/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:La5/h;

.field public final b:I

.field public final c:Li4/k$a;

.field public final d:Ljava/util/concurrent/LinkedBlockingDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingDeque<",
            "La5/a;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Li4/k$b;

.field public final f:Lb5/m;

.field public g:J

.field public h:J

.field public i:La5/a;

.field public j:I


# direct methods
.method public constructor <init>(La5/h;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/k;->a:La5/h;

    iget p1, p1, La5/h;->a:I

    iput p1, p0, Li4/k;->b:I

    new-instance v0, Li4/k$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x3e8

    iput v1, v0, Li4/k$a;->a:I

    new-array v2, v1, [J

    iput-object v2, v0, Li4/k$a;->b:[J

    new-array v2, v1, [J

    iput-object v2, v0, Li4/k$a;->e:[J

    new-array v2, v1, [I

    iput-object v2, v0, Li4/k$a;->d:[I

    new-array v2, v1, [I

    iput-object v2, v0, Li4/k$a;->c:[I

    new-array v1, v1, [[B

    iput-object v1, v0, Li4/k$a;->f:[[B

    iput-object v0, p0, Li4/k;->c:Li4/k$a;

    new-instance v0, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    iput-object v0, p0, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    new-instance v0, Li4/k$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Li4/k;->e:Li4/k$b;

    new-instance v0, Lb5/m;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Li4/k;->f:Lb5/m;

    iput p1, p0, Li4/k;->j:I

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 8

    iget-wide v0, p0, Li4/k;->g:J

    sub-long/2addr p1, v0

    long-to-int p2, p1

    iget p1, p0, Li4/k;->b:I

    div-int/2addr p2, p1

    const/4 v0, 0x0

    :goto_8
    if-ge v0, p2, :cond_20

    iget-object v1, p0, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingDeque;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La5/a;

    iget-object v2, p0, Li4/k;->a:La5/h;

    invoke-virtual {v2, v1}, La5/h;->d(La5/a;)V

    iget-wide v1, p0, Li4/k;->g:J

    int-to-long v3, p1

    add-long/2addr v1, v3

    iput-wide v1, p0, Li4/k;->g:J

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_20
    return-void
.end method

.method public final b(Lc4/c0;)Z
    .registers 4

    iget-object v0, p0, Li4/k;->c:Li4/k$a;

    iget-object v1, p0, Li4/k;->e:Li4/k$b;

    invoke-virtual {v0, p1, v1}, Li4/k$a;->b(Lc4/c0;Li4/k$b;)Z

    move-result p1

    return p1
.end method

.method public final c(I)I
    .registers 8

    iget v0, p0, Li4/k;->j:I

    iget v1, p0, Li4/k;->b:I

    if-ne v0, v1, :cond_3b

    const/4 v0, 0x0

    iput v0, p0, Li4/k;->j:I

    iget-object v0, p0, Li4/k;->a:La5/h;

    monitor-enter v0

    :try_start_c
    iget v2, v0, La5/h;->b:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, La5/h;->b:I

    iget v2, v0, La5/h;->c:I

    if-lez v2, :cond_26

    iget-object v3, v0, La5/h;->d:Ljava/lang/Object;

    check-cast v3, [La5/a;

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, La5/h;->c:I

    aget-object v4, v3, v2

    const/4 v5, 0x0

    aput-object v5, v3, v2

    goto :goto_30

    :catchall_24
    move-exception p1

    goto :goto_39

    :cond_26
    new-instance v4, La5/a;

    iget v2, v0, La5/h;->a:I

    new-array v2, v2, [B

    const/4 v3, 0x0

    invoke-direct {v4, v2, v3}, La5/a;-><init>([BI)V
    :try_end_30
    .catchall {:try_start_c .. :try_end_30} :catchall_24

    :goto_30
    monitor-exit v0

    iput-object v4, p0, Li4/k;->i:La5/a;

    iget-object v0, p0, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/LinkedBlockingDeque;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :goto_39
    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_24

    throw p1

    :cond_3b
    :goto_3b
    iget v0, p0, Li4/k;->j:I

    sub-int/2addr v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public final d(J[BI)V
    .registers 10

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p4, :cond_28

    invoke-virtual {p0, p1, p2}, Li4/k;->a(J)V

    iget-wide v1, p0, Li4/k;->g:J

    sub-long v1, p1, v1

    long-to-int v2, v1

    sub-int v1, p4, v0

    iget v3, p0, Li4/k;->b:I

    sub-int/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v3, p0, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La5/a;

    iget-object v4, v3, La5/a;->a:[B

    iget v3, v3, La5/a;->b:I

    add-int/2addr v3, v2

    invoke-static {v4, v3, p3, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    int-to-long v2, v1

    add-long/2addr p1, v2

    add-int/2addr v0, v1

    goto :goto_1

    :cond_28
    return-void
.end method

###### Class i4.k.a (i4.k$a)
.class public final Li4/k$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:[J

.field public c:[I

.field public d:[I

.field public e:[J

.field public f:[[B

.field public g:I

.field public h:I

.field public i:I

.field public j:I


# virtual methods
.method public final declared-synchronized a()J
    .registers 7

    monitor-enter p0

    :try_start_1
    iget v0, p0, Li4/k$a;->g:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Li4/k$a;->g:I

    iget v1, p0, Li4/k$a;->i:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Li4/k$a;->i:I

    iget v3, p0, Li4/k$a;->h:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Li4/k$a;->h:I

    iget v3, p0, Li4/k$a;->a:I

    if-ne v2, v3, :cond_1d

    const/4 v2, 0x0

    iput v2, p0, Li4/k$a;->i:I

    goto :goto_1d

    :catchall_1b
    move-exception v0

    goto :goto_34

    :cond_1d
    :goto_1d
    if-lez v0, :cond_26

    iget-object v0, p0, Li4/k$a;->b:[J

    iget v1, p0, Li4/k$a;->i:I

    aget-wide v1, v0, v1

    goto :goto_32

    :cond_26
    iget-object v0, p0, Li4/k$a;->c:[I

    aget v0, v0, v1

    int-to-long v2, v0

    iget-object v0, p0, Li4/k$a;->b:[J

    aget-wide v4, v0, v1
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_1b

    add-long v0, v2, v4

    move-wide v1, v0

    :goto_32
    monitor-exit p0

    return-wide v1

    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_1b

    throw v0
.end method

.method public final declared-synchronized b(Lc4/c0;Li4/k$b;)Z
    .registers 7

    monitor-enter p0

    :try_start_1
    iget v0, p0, Li4/k$a;->g:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2b

    if-nez v0, :cond_8

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_8
    :try_start_8
    iget-object v0, p0, Li4/k$a;->e:[J

    iget v1, p0, Li4/k$a;->i:I

    aget-wide v2, v0, v1

    iput-wide v2, p1, Lc4/c0;->e:J

    iget-object v0, p0, Li4/k$a;->c:[I

    aget v0, v0, v1

    iput v0, p1, Lc4/c0;->c:I

    iget-object v0, p0, Li4/k$a;->d:[I

    aget v0, v0, v1

    iput v0, p1, Lc4/c0;->d:I

    iget-object p1, p0, Li4/k$a;->b:[J

    aget-wide v2, p1, v1

    iput-wide v2, p2, Li4/k$b;->a:J

    iget-object p1, p0, Li4/k$a;->f:[[B

    aget-object p1, p1, v1

    iput-object p1, p2, Li4/k$b;->b:[B
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_2b

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_2b
    move-exception p1

    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p1
.end method

###### Class i4.k.b (i4.k$b)
.class public final Li4/k$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:J

.field public b:[B
