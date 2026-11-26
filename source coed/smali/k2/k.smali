###### Class k2.k (k2.k)
.class public abstract Lk2/k;
.super Ljava/lang/Object;


# static fields
.field public static a:Lk2/k$a;


# direct methods
.method public static declared-synchronized c()Lk2/k;
    .registers 3

    const-class v0, Lk2/k;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lk2/k;->a:Lk2/k$a;

    if-nez v1, :cond_12

    new-instance v1, Lk2/k$a;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lk2/k$a;-><init>(I)V

    sput-object v1, Lk2/k;->a:Lk2/k$a;

    goto :goto_12

    :catchall_10
    move-exception v1

    goto :goto_16

    :cond_12
    :goto_12
    sget-object v1, Lk2/k;->a:Lk2/k$a;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_10

    monitor-exit v0

    return-object v1

    :goto_16
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_10

    throw v1
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "WM-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x14

    if-lt v0, v2, :cond_1d

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_20

    :cond_1d
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public varargs abstract a([Ljava/lang/Throwable;)V
.end method

.method public varargs abstract b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
.end method

.method public varargs abstract d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
.end method

.method public varargs abstract f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
.end method

###### Class k2.k.a (k2.k$a)
.class public final Lk2/k$a;
.super Lk2/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final b:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lk2/k$a;->b:I

    return-void
.end method


# virtual methods
.method public final varargs a([Ljava/lang/Throwable;)V
    .registers 4

    iget v0, p0, Lk2/k$a;->b:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_c

    array-length v0, p1

    const/4 v1, 0x1

    if-lt v0, v1, :cond_c

    const/4 v0, 0x0

    aget-object p1, p1, v0

    :cond_c
    return-void
.end method

.method public final varargs b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    .registers 6

    iget v0, p0, Lk2/k$a;->b:I

    const/4 v1, 0x6

    if-gt v0, v1, :cond_13

    array-length v0, p3

    const/4 v1, 0x1

    if-lt v0, v1, :cond_10

    const/4 v0, 0x0

    aget-object p3, p3, v0

    invoke-static {p1, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_10
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method

.method public final varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    .registers 6

    iget v0, p0, Lk2/k$a;->b:I

    const/4 v1, 0x4

    if-gt v0, v1, :cond_13

    array-length v0, p3

    const/4 v1, 0x1

    if-lt v0, v1, :cond_10

    const/4 v0, 0x0

    aget-object p3, p3, v0

    invoke-static {p1, p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_10
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method

.method public final varargs f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    .registers 6

    iget v0, p0, Lk2/k$a;->b:I

    const/4 v1, 0x5

    if-gt v0, v1, :cond_13

    array-length v0, p3

    const/4 v1, 0x1

    if-lt v0, v1, :cond_10

    const/4 v0, 0x0

    aget-object p3, p3, v0

    invoke-static {p1, p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_10
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method
