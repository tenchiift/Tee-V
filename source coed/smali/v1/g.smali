###### Class v1.g (v1.g)
.class public abstract Lv1/g;
.super Ljava/lang/Object;


# instance fields
.field public volatile a:La2/a;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public b:Ljava/util/concurrent/Executor;

.field public c:Lz1/b;

.field public final d:Lv1/f;

.field public e:Z

.field public f:Z

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv1/g$b;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final h:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public final i:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lv1/g;->h:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lv1/g;->i:Ljava/lang/ThreadLocal;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-virtual {p0}, Lv1/g;->d()Lv1/f;

    move-result-object v0

    iput-object v0, p0, Lv1/g;->d:Lv1/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-boolean v0, p0, Lv1/g;->e:Z

    if-eqz v0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_14

    :goto_13
    return-void

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot access database on the main thread since it may potentially lock the UI for a long period of time."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    check-cast v0, La2/a;

    iget-object v0, v0, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lv1/g;->i:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19

    goto :goto_21

    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot access database on a different coroutine context inherited from a suspending transaction."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    :goto_21
    return-void
.end method

.method public final c()V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lv1/g;->a()V

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    iget-object v1, p0, Lv1/g;->d:Lv1/f;

    invoke-virtual {v1, v0}, Lv1/f;->c(Lz1/a;)V

    check-cast v0, La2/a;

    invoke-virtual {v0}, La2/a;->a()V

    return-void
.end method

.method public abstract d()Lv1/f;
.end method

.method public abstract e(Lv1/a;)Lz1/b;
.end method

.method public final f()V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    check-cast v0, La2/a;

    invoke-virtual {v0}, La2/a;->b()V

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    check-cast v0, La2/a;

    iget-object v0, v0, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lv1/g;->d:Lv1/f;

    iget-object v1, v0, Lv1/f;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, v0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v1, v1, Lv1/g;->b:Ljava/util/concurrent/Executor;

    iget-object v0, v0, Lv1/f;->i:Lv1/f$a;

    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_30
    return-void
.end method

.method public final g(Lz1/c;)Landroid/database/Cursor;
    .registers 3

    invoke-virtual {p0}, Lv1/g;->a()V

    invoke-virtual {p0}, Lv1/g;->b()V

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    check-cast v0, La2/a;

    invoke-virtual {v0, p1}, La2/a;->i(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final h()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    move-result-object v0

    check-cast v0, La2/a;

    invoke-virtual {v0}, La2/a;->k()V

    return-void
.end method

###### Class v1.g.a (v1.g$a)
.class public final Lv1/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lv1/g;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroid/content/Context;

.field public c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lv1/g$b;",
            ">;"
        }
    .end annotation
.end field

.field public d:Ljava/util/concurrent/Executor;

.field public e:Ljava/util/concurrent/Executor;

.field public f:Lz1/b$c;

.field public g:Z

.field public h:Z

.field public i:Z

.field public final j:Lv1/g$d;

.field public k:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/g$a;->b:Landroid/content/Context;

    iput-object p2, p0, Lv1/g$a;->a:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv1/g$a;->h:Z

    new-instance p1, Lv1/g$d;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p1, Lv1/g$d;->a:Ljava/util/HashMap;

    iput-object p1, p0, Lv1/g$a;->j:Lv1/g$d;

    return-void
.end method


# virtual methods
.method public final varargs a([Lw1/a;)V
    .registers 11

    iget-object v0, p0, Lv1/g$a;->k:Ljava/util/HashSet;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lv1/g$a;->k:Ljava/util/HashSet;

    :cond_b
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_2b

    aget-object v3, p1, v2

    iget-object v4, p0, Lv1/g$a;->k:Ljava/util/HashSet;

    iget v5, v3, Lw1/a;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lv1/g$a;->k:Ljava/util/HashSet;

    iget v3, v3, Lw1/a;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_2b
    iget-object v0, p0, Lv1/g$a;->j:Lv1/g$d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, p1

    :goto_31
    if-ge v1, v2, :cond_84

    aget-object v3, p1, v1

    iget v4, v3, Lw1/a;->a:I

    iget v5, v3, Lw1/a;->b:I

    iget-object v6, v0, Lv1/g$d;->a:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/TreeMap;

    if-nez v7, :cond_53

    new-instance v7, Ljava/util/TreeMap;

    invoke-direct {v7}, Ljava/util/TreeMap;-><init>()V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_53
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lw1/a;

    if-eqz v4, :cond_7a

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Overriding migration "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " with "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ROOM"

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7a
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v4, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_84
    return-void
.end method

###### Class v1.g.b (v1.g$b)
.class public abstract Lv1/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(La2/a;)V
    .registers 2

    return-void
.end method

###### Class v1.g.c (v1.g$c)
.class public final enum Lv1/g$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lv1/g$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lv1/g$c;

.field public static final enum b:Lv1/g$c;

.field public static final synthetic c:[Lv1/g$c;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lv1/g$c;

    const-string v1, "AUTOMATIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lv1/g$c;

    const-string v3, "TRUNCATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lv1/g$c;->a:Lv1/g$c;

    new-instance v3, Lv1/g$c;

    const-string v5, "WRITE_AHEAD_LOGGING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lv1/g$c;->b:Lv1/g$c;

    const/4 v5, 0x3

    new-array v5, v5, [Lv1/g$c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lv1/g$c;->c:[Lv1/g$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lv1/g$c;
    .registers 2

    const-class v0, Lv1/g$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lv1/g$c;

    return-object p0
.end method

.method public static values()[Lv1/g$c;
    .registers 1

    sget-object v0, Lv1/g$c;->c:[Lv1/g$c;

    invoke-virtual {v0}, [Lv1/g$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lv1/g$c;

    return-object v0
.end method

###### Class v1.g.d (v1.g$d)
.class public final Lv1/g$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lw1/a;",
            ">;>;"
        }
    .end annotation
.end field
