###### Class mf.l (mf.l)
.class public final Lmf/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Object;

.field public volatile c:Lmf/l$c;

.field public d:Ldc/i;

.field public e:Lmf/l$b;

.field public f:Ljava/io/File;

.field public g:I

.field public final h:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lmf/k;",
            ">;"
        }
    .end annotation
.end field

.field public final i:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_28

    iput-object p1, p0, Lmf/l;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmf/l;->b:Ljava/lang/Object;

    sget-object p1, Lmf/l$c;->a:Lmf/l$c;

    iput-object p1, p0, Lmf/l;->c:Lmf/l$c;

    sget-object p1, Lmf/l$b;->a:Lmf/l$b;

    iput-object p1, p0, Lmf/l;->e:Lmf/l$b;

    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lmf/l;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lmf/l;->i:J

    return-void

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lmf/l$c;)V
    .registers 12

    iget-object v0, p0, Lmf/l;->c:Lmf/l$c;

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lmf/l;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lmf/l;->c:Lmf/l$c;

    invoke-virtual {v1, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_87

    if-ltz v2, :cond_16

    monitor-exit v0

    return-void

    :cond_16
    :try_start_16
    iget-object v2, p0, Lmf/l;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    const-string v3, "tracer"

    goto :goto_43

    :cond_29
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tracer-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x3a

    const/16 v6, 0x2d

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_43
    new-instance v4, Ljava/io/File;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "logs"

    invoke-static {v4, v2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "a.log"

    invoke-static {v2, v3}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "b.log"

    invoke-static {v2, v4}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const-string v5, "stash-a.log"

    invoke-static {v2, v5}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const-string v6, "stash-b.log"

    invoke-static {v2, v6}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v1, :cond_cc

    if-eq v1, v8, :cond_9a

    if-ne v1, v9, :cond_92

    sget-object v1, Lmf/l$d;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-ne v1, v7, :cond_8a

    const/4 v1, 0x0

    iput-object v1, p0, Lmf/l;->d:Ldc/i;

    goto/16 :goto_140

    :catchall_87
    move-exception p1

    goto/16 :goto_146

    :cond_8a
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_92
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_9a
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eq v1, v9, :cond_b5

    if-ne v1, v7, :cond_ad

    new-array v1, v9, [Ljava/io/File;

    aput-object v5, v1, v6

    aput-object v2, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    goto/16 :goto_140

    :cond_ad
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_b5
    new-array v1, v9, [Ljava/io/File;

    aput-object v5, v1, v6

    aput-object v2, v1, v8

    invoke-static {v1}, Lmf/l$a;->b([Ljava/io/File;)Ldc/i;

    move-result-object v1

    iput-object v1, p0, Lmf/l;->d:Ldc/i;

    new-array v1, v9, [Ljava/io/File;

    aput-object v5, v1, v6

    aput-object v2, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    goto/16 :goto_140

    :cond_cc
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eq v1, v8, :cond_107

    if-eq v1, v9, :cond_f1

    if-ne v1, v7, :cond_e9

    new-array v1, v9, [Ljava/io/File;

    aput-object v5, v1, v6

    aput-object v2, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    new-array v1, v9, [Ljava/io/File;

    aput-object v3, v1, v6

    aput-object v4, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    goto :goto_140

    :cond_e9
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unreachable code"

    invoke-direct {p1, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_f1
    new-array v1, v9, [Ljava/io/File;

    aput-object v3, v1, v6

    aput-object v4, v1, v8

    invoke-static {v1}, Lmf/l$a;->b([Ljava/io/File;)Ldc/i;

    move-result-object v1

    iput-object v1, p0, Lmf/l;->d:Ldc/i;

    new-array v1, v9, [Ljava/io/File;

    aput-object v3, v1, v6

    aput-object v4, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    goto :goto_140

    :cond_107
    new-array v1, v9, [Ljava/io/File;

    aput-object v5, v1, v6

    aput-object v2, v1, v8

    invoke-static {v1}, Lmf/l$a;->a([Ljava/io/File;)V

    new-instance v1, Lcc/j;

    invoke-direct {v1, v3, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v9, [Lcc/j;

    aput-object v1, v2, v6

    aput-object v3, v2, v8

    :goto_120
    if-ge v6, v9, :cond_140

    aget-object v1, v2, v6

    iget-object v3, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/io/File;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_130
    .catchall {:try_start_16 .. :try_end_130} :catchall_87

    if-nez v4, :cond_133

    goto :goto_13d

    :cond_133
    :try_start_133
    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_136
    .catch Ljava/io/IOException; {:try_start_133 .. :try_end_136} :catch_137
    .catchall {:try_start_133 .. :try_end_136} :catchall_87

    goto :goto_13d

    :catch_137
    :try_start_137
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :goto_13d
    add-int/lit8 v6, v6, 0x1

    goto :goto_120

    :cond_140
    :goto_140
    iput-object p1, p0, Lmf/l;->c:Lmf/l$c;

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_144
    .catchall {:try_start_137 .. :try_end_144} :catchall_87

    monitor-exit v0

    return-void

    :goto_146
    monitor-exit v0

    throw p1
.end method

###### Class mf.l.a (mf.l$a)
.class public final Lmf/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final varargs a([Ljava/io/File;)V
    .registers 5

    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_17

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_d

    goto :goto_14

    :cond_d
    :try_start_d
    invoke-static {v2}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_11

    goto :goto_14

    :catch_11
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :goto_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    return-void
.end method

.method public static final varargs b([Ljava/io/File;)Ldc/i;
    .registers 16

    new-instance v0, Ldc/i;

    invoke-direct {v0}, Ldc/i;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_f1

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    const/4 v6, 0x1

    sget-object v7, Ldc/u;->a:Ldc/u;

    if-nez v5, :cond_16

    goto :goto_8a

    :cond_16
    :try_start_16
    invoke-static {v4}, Lnc/d;->y(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_1e} :catch_87

    invoke-static {}, Lag/h0;->l()Lec/b;

    move-result-object v5

    :goto_22
    invoke-virtual {v4}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v7

    if-eqz v7, :cond_73

    :try_start_28
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v7

    if-eqz v7, :cond_6a

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v7

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    invoke-virtual {v4}, Ljava/nio/Buffer;->remaining()I

    move-result v10

    if-lt v10, v9, :cond_64

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v10

    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    move-result v11

    add-int/2addr v11, v10

    new-instance v10, Lmf/k;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v12

    add-int v13, v11, v9

    array-length v14, v12

    invoke-static {v13, v14}, La8/d;->h(II)V

    invoke-static {v12, v11, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    invoke-direct {v10, v7, v8, v11}, Lmf/k;-><init>(J[B)V

    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/2addr v7, v9

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_60
    .catch Ljava/nio/BufferUnderflowException; {:try_start_28 .. :try_end_60} :catch_72

    invoke-virtual {v5, v10}, Lec/b;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_64
    :try_start_64
    new-instance v4, Ljava/nio/BufferUnderflowException;

    invoke-direct {v4}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v4

    :cond_6a
    const-string v4, "Only buffers with backing array supported"

    new-instance v7, Ljava/lang/IllegalArgumentException;

    invoke-direct {v7, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v7
    :try_end_72
    .catch Ljava/nio/BufferUnderflowException; {:try_start_64 .. :try_end_72} :catch_72

    :catch_72
    nop

    :cond_73
    invoke-virtual {v5}, Ldc/f;->v()I

    move-result v4

    if-le v4, v6, :cond_82

    new-instance v4, Lah/k0;

    const/4 v7, 0x2

    invoke-direct {v4, v7}, Lah/k0;-><init>(I)V

    invoke-static {v5, v4}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_82
    invoke-static {v5}, Lag/h0;->j(Lec/b;)Lec/b;

    move-result-object v7

    goto :goto_8a

    :catch_87
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :goto_8a
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_91

    goto :goto_ed

    :cond_91
    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e8

    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e0

    iget-object v4, v0, Ldc/i;->b:[Ljava/lang/Object;

    iget v5, v0, Ldc/i;->a:I

    invoke-virtual {v0}, Ldc/i;->v()I

    move-result v8

    sub-int/2addr v8, v6

    add-int/2addr v8, v5

    invoke-virtual {v0, v8}, Ldc/i;->C(I)I

    move-result v5

    aget-object v4, v4, v5

    check-cast v4, Lmf/k;

    iget-wide v4, v4, Lmf/k;->a:J

    invoke-static {v7}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmf/k;

    iget-wide v8, v6, Lmf/k;->a:J

    cmp-long v6, v4, v8

    if-gez v6, :cond_be

    goto :goto_e8

    :cond_be
    iget v4, v0, Ldc/i;->c:I

    const/4 v5, 0x0

    :goto_c1
    if-ge v5, v4, :cond_ed

    invoke-virtual {v0, v5}, Ldc/i;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmf/k;

    iget-wide v8, v6, Lmf/k;->a:J

    invoke-static {v7}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmf/k;

    iget-wide v10, v6, Lmf/k;->a:J

    cmp-long v6, v8, v10

    if-lez v6, :cond_dd

    check-cast v7, Ljava/util/Collection;

    invoke-virtual {v0, v5, v7}, Ldc/i;->addAll(ILjava/util/Collection;)Z

    goto :goto_ed

    :cond_dd
    add-int/lit8 v5, v5, 0x1

    goto :goto_c1

    :cond_e0
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "ArrayDeque is empty."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e8
    :goto_e8
    check-cast v7, Ljava/util/Collection;

    invoke-virtual {v0, v7}, Ldc/i;->addAll(Ljava/util/Collection;)Z

    :cond_ed
    :goto_ed
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8

    :cond_f1
    invoke-virtual {v0}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_105

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmf/k;

    iget v1, v1, Lmf/k;->c:I

    add-int/2addr v2, v1

    goto :goto_f5

    :cond_105
    :goto_105
    const/high16 p0, 0x10000

    if-le v2, p0, :cond_113

    invoke-virtual {v0}, Ldc/i;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmf/k;

    iget p0, p0, Lmf/k;->c:I

    sub-int/2addr v2, p0

    goto :goto_105

    :cond_113
    return-object v0
.end method

###### Class mf.l.b (mf.l$b)
.class public final enum Lmf/l$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lmf/l$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lmf/l$b;

.field public static final enum b:Lmf/l$b;

.field public static final enum c:Lmf/l$b;

.field public static final synthetic d:[Lmf/l$b;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lmf/l$b;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmf/l$b;->a:Lmf/l$b;

    new-instance v1, Lmf/l$b;

    const-string v3, "WRITE_A"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lmf/l$b;->b:Lmf/l$b;

    new-instance v3, Lmf/l$b;

    const-string v5, "WRITE_B"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lmf/l$b;->c:Lmf/l$b;

    const/4 v5, 0x3

    new-array v5, v5, [Lmf/l$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lmf/l$b;->d:[Lmf/l$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lmf/l$b;
    .registers 2

    const-class v0, Lmf/l$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lmf/l$b;

    return-object p0
.end method

.method public static values()[Lmf/l$b;
    .registers 1

    sget-object v0, Lmf/l$b;->d:[Lmf/l$b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lmf/l$b;

    return-object v0
.end method

###### Class mf.l.c (mf.l$c)
.class public final enum Lmf/l$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lmf/l$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lmf/l$c;

.field public static final enum b:Lmf/l$c;

.field public static final enum c:Lmf/l$c;

.field public static final enum d:Lmf/l$c;

.field public static final synthetic e:[Lmf/l$c;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lmf/l$c;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmf/l$c;->a:Lmf/l$c;

    new-instance v1, Lmf/l$c;

    const-string v3, "STASHED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lmf/l$c;->b:Lmf/l$c;

    new-instance v3, Lmf/l$c;

    const-string v5, "LOADED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lmf/l$c;->c:Lmf/l$c;

    new-instance v5, Lmf/l$c;

    const-string v7, "CLEAN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lmf/l$c;->d:Lmf/l$c;

    const/4 v7, 0x4

    new-array v7, v7, [Lmf/l$c;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lmf/l$c;->e:[Lmf/l$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lmf/l$c;
    .registers 2

    const-class v0, Lmf/l$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lmf/l$c;

    return-object p0
.end method

.method public static values()[Lmf/l$c;
    .registers 1

    sget-object v0, Lmf/l$c;->e:[Lmf/l$c;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lmf/l$c;

    return-object v0
.end method

###### Class mf.l.d (mf.l$d)
.class public final synthetic Lmf/l$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "d"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    invoke-static {}, Lmf/l$b;->values()[Lmf/l$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_9
    aput v1, v0, v2
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_b} :catch_b

    :catch_b
    const/4 v3, 0x2

    :try_start_c
    aput v3, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_e} :catch_e

    :catch_e
    const/4 v4, 0x3

    :try_start_f
    aput v4, v0, v3
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_11} :catch_11

    :catch_11
    invoke-static {}, Lmf/l$c;->values()[Lmf/l$c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_18
    aput v1, v0, v1
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1a
    aput v3, v0, v3
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1c
    aput v4, v0, v4
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1e} :catch_1e

    :catch_1e
    const/4 v1, 0x4

    :try_start_1f
    aput v1, v0, v2
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_21} :catch_21

    :catch_21
    sput-object v0, Lmf/l$d;->a:[I

    return-void
.end method
