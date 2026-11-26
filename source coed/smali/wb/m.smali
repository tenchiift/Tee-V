###### Class wb.m (wb.m)
.class public final Lwb/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/SharedPreferences;
.implements Landroid/content/SharedPreferences$Editor;


# static fields
.field public static final A:[I

.field public static final B:I

.field public static final z:[B


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/HashMap;

.field public final d:Lxb/a;

.field public e:I

.field public f:J

.field public final g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lwb/b;",
            ">;"
        }
    .end annotation
.end field

.field public volatile h:Z

.field public i:Lwb/l;

.field public j:I

.field public k:I

.field public final l:Ljava/util/ArrayList;

.field public m:Z

.field public final n:Lwb/p;

.field public o:I

.field public final p:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lwb/q;",
            ">;"
        }
    .end annotation
.end field

.field public final q:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field public final r:Landroid/os/Handler;

.field public s:Ljava/nio/channels/FileChannel;

.field public t:Ljava/nio/channels/FileChannel;

.field public u:Ljava/nio/MappedByteBuffer;

.field public v:Ljava/nio/MappedByteBuffer;

.field public w:I

.field public x:I

.field public y:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lwb/m;->z:[B

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_3c

    sput-object v0, Lwb/m;->A:[I

    :try_start_d
    const-string v0, "sun.misc.Unsafe"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "theUnsafe"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v3, "pageSize"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_35
    .catchall {:try_start_d .. :try_end_35} :catchall_36

    goto :goto_38

    :catchall_36
    const/16 v0, 0x4000

    :goto_38
    sput v0, Lwb/m;->B:I

    return-void

    nop

    :array_3c
    .array-data 4
        0x0
        0x1
        0x4
        0x4
        0x8
        0x8
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Lxb/b;Lxb/a;I)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lwb/m;->h:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lwb/m;->l:Ljava/util/ArrayList;

    iput-boolean v0, p0, Lwb/m;->m:Z

    new-instance v1, Lwb/p;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lwb/m;->n:Lwb/p;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lwb/m;->p:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lwb/m;->q:Ljava/util/ArrayList;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lwb/m;->r:Landroid/os/Handler;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lwb/m;->y:Z

    iput-object p1, p0, Lwb/m;->a:Ljava/lang/String;

    iput-object p2, p0, Lwb/m;->b:Ljava/lang/String;

    iput-object p4, p0, Lwb/m;->d:Lxb/a;

    iput p5, p0, Lwb/m;->x:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    if-eqz p3, :cond_64

    array-length p2, p3

    :goto_49
    if-ge v0, p2, :cond_64

    aget-object p4, p3, v0

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p5, "StringSet"

    invoke-virtual {p1, p5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    const-string p4, "duplicate encoder tag:StringSet"

    invoke-static {p0, p4}, Ld7/j;->g(Lwb/m;Ljava/lang/String;)V

    goto :goto_61

    :cond_5e
    invoke-virtual {p1, p5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_49

    :cond_64
    sget-object p2, Lwb/r;->a:Lwb/r;

    const-string p3, "StringSet"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lwb/m;->c:Ljava/util/HashMap;

    iget-object p1, p0, Lwb/m;->g:Ljava/util/HashMap;

    monitor-enter p1

    :try_start_70
    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object p2

    new-instance p3, Landroidx/mediarouter/media/b0;

    const/4 p4, 0x6

    invoke-direct {p3, p0, p4}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-boolean p2, p0, Lwb/m;->h:Z
    :try_end_7f
    .catchall {:try_start_70 .. :try_end_7f} :catchall_87

    if-nez p2, :cond_89

    :try_start_81
    iget-object p2, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_86
    .catch Ljava/lang/InterruptedException; {:try_start_81 .. :try_end_86} :catch_89
    .catchall {:try_start_81 .. :try_end_86} :catchall_87

    goto :goto_89

    :catchall_87
    move-exception p2

    goto :goto_8b

    :catch_89
    :cond_89
    :goto_89
    :try_start_89
    monitor-exit p1

    return-void

    :goto_8b
    monitor-exit p1
    :try_end_8c
    .catchall {:try_start_89 .. :try_end_8c} :catchall_87

    throw p2
.end method

.method public static b(Ljava/lang/String;)V
    .registers 2

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_9

    return-void

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "key is empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/Object;[BLwb/j;B)V
    .registers 12

    if-nez p4, :cond_37

    invoke-virtual {p0, p1, p3, p5}, Lwb/m;->q(Ljava/lang/String;[BB)I

    move-result v2

    if-lez v2, :cond_106

    array-length v4, p3

    const/4 p3, 0x6

    if-ne p5, p3, :cond_18

    new-instance v0, Lwb/i;

    iget v1, p0, Lwb/m;->j:I

    move-object v3, p2

    check-cast v3, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    goto :goto_2e

    :cond_18
    const/4 p3, 0x7

    if-ne p5, p3, :cond_25

    new-instance v0, Lwb/a;

    iget v1, p0, Lwb/m;->j:I

    const/4 v5, 0x0

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    goto :goto_2e

    :cond_25
    move-object v3, p2

    new-instance v0, Lwb/h;

    iget v1, p0, Lwb/m;->j:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    :goto_2e
    iget-object p2, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lwb/m;->n()V

    return-void

    :cond_37
    move-object v3, p2

    iget-boolean p2, p4, Lwb/j;->e:Z

    const/4 p5, 0x0

    if-nez p2, :cond_a8

    iget p2, p4, Lwb/j;->d:I

    array-length v0, p3

    if-ne p2, v0, :cond_a8

    iget p1, p4, Lwb/b;->a:I

    array-length p2, p3

    iget-wide v0, p0, Lwb/m;->f:J

    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v2, p1, p2}, Lwb/l;->b(II)J

    move-result-wide v4

    xor-long/2addr v0, v4

    iput-wide v0, p0, Lwb/m;->f:J

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iput p1, v0, Lwb/l;->c:I

    invoke-virtual {v0, p3}, Lwb/l;->k([B)V

    iget-wide v0, p0, Lwb/m;->f:J

    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v2, p1, p2}, Lwb/l;->b(II)J

    move-result-wide v4

    xor-long/2addr v0, v4

    iput-wide v0, p0, Lwb/m;->f:J

    iget p2, p0, Lwb/m;->x:I

    const/4 v2, 0x4

    if-nez p2, :cond_a0

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    const/4 v0, -0x1

    invoke-virtual {p2, p5, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-wide v0, p0, Lwb/m;->f:J

    invoke-virtual {p2, v2, v0, v1}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget v0, p0, Lwb/m;->e:I

    add-int/lit8 v0, v0, -0xc

    iget-object v1, p0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_8b

    const/high16 v1, 0x40000000    # 2.0f

    or-int/2addr v0, v1

    :cond_8b
    invoke-virtual {p2, p5, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v0, p0, Lwb/m;->f:J

    invoke-virtual {p2, v2, v0, v1}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_a5

    :cond_a0
    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {p1, v2, v0, v1}, Lwb/l;->n(IJ)V

    :goto_a5
    iput-object v3, p4, Lwb/j;->b:Ljava/lang/Object;

    return-void

    :cond_a8
    invoke-virtual {p4}, Lwb/b;->a()B

    move-result p2

    invoke-virtual {p0, p1, p3, p2}, Lwb/m;->q(Ljava/lang/String;[BB)I

    move-result p1

    if-lez p1, :cond_106

    iget-boolean p2, p4, Lwb/j;->e:Z

    if-eqz p2, :cond_bb

    iget-object p2, p4, Lwb/j;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    goto :goto_bc

    :cond_bb
    const/4 p2, 0x0

    :goto_bc
    invoke-virtual {p4}, Lwb/b;->a()B

    move-result v0

    iget v1, p4, Lwb/j;->c:I

    iget v2, p4, Lwb/b;->a:I

    iget v4, p4, Lwb/j;->d:I

    add-int/2addr v2, v4

    invoke-virtual {p0, v0, v1, v2}, Lwb/m;->k(BII)V

    iget v0, p0, Lwb/m;->j:I

    iput v0, p4, Lwb/j;->c:I

    iput p1, p4, Lwb/b;->a:I

    iput-boolean p5, p4, Lwb/j;->e:Z

    iput-object v3, p4, Lwb/j;->b:Ljava/lang/Object;

    array-length p1, p3

    iput p1, p4, Lwb/j;->d:I

    invoke-virtual {p0}, Lwb/m;->n()V

    iget p1, p0, Lwb/m;->o:I

    const/16 p3, 0x2000

    if-ge p1, p3, :cond_ea

    iget-object p1, p0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 p3, 0x64

    if-lt p1, p3, :cond_ed

    :cond_ea
    invoke-static {p0, p5}, Landroidx/appcompat/widget/i;->m(Lwb/m;I)V

    :cond_ed
    if-eqz p2, :cond_106

    iget p1, p0, Lwb/m;->x:I

    if-nez p1, :cond_101

    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance p3, Lcb/e;

    const/4 p4, 0x4

    invoke-direct {p3, p4, p0, p2}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_101
    iget-object p1, p0, Lwb/m;->l:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_106
    return-void
.end method

.method public final declared-synchronized apply()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lwb/m;->y:Z

    invoke-virtual {p0}, Lwb/m;->c()Z
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-void

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public final c()Z
    .registers 4

    iget v0, p0, Lwb/m;->x:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    new-instance v0, Lah/p5;

    const/16 v2, 0xc

    invoke-direct {v0, p0, v2}, Lah/p5;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Lwb/m;->n:Lwb/p;

    invoke-virtual {v2, v0}, Lwb/p;->execute(Ljava/lang/Runnable;)V

    return v1

    :cond_12
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1a

    invoke-static {p0}, Lwb/o;->t(Lwb/m;)Z

    move-result v0

    return v0

    :cond_1a
    return v1
.end method

.method public final declared-synchronized clear()Landroid/content/SharedPreferences$Editor;
    .registers 2

    monitor-enter p0

    :try_start_1
    invoke-static {p0}, Lwb/o;->a(Lwb/m;)V

    iget v0, p0, Lwb/m;->x:I

    if-eqz v0, :cond_e

    invoke-static {p0}, Lwb/o;->c(Lwb/m;)V

    goto :goto_e

    :catchall_c
    move-exception v0

    goto :goto_14

    :cond_e
    :goto_e
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lwb/m;->f(Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_c

    monitor-exit p0

    return-object p0

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_c

    throw v0
.end method

.method public final declared-synchronized commit()Z
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lwb/m;->y:Z

    invoke-virtual {p0}, Lwb/m;->c()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public final declared-synchronized contains(Ljava/lang/String;)Z
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return p1

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public final declared-synchronized d(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_15

    goto :goto_35

    :cond_15
    check-cast v0, Lwb/h;

    iget-boolean v2, v0, Lwb/j;->e:Z

    if-eqz v2, :cond_31

    iget-object v2, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v0, v2}, Lwb/o;->f(Lwb/m;Lwb/h;Lxb/a;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2a

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    monitor-exit p0

    return-object v1

    :catchall_28
    move-exception p1

    goto :goto_37

    :cond_2a
    :try_start_2a
    iput-object v2, v0, Lwb/j;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, v0, Lwb/j;->e:Z
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_28

    monitor-exit p0

    return-object v2

    :cond_31
    :try_start_31
    iget-object p1, v0, Lwb/j;->b:Ljava/lang/Object;
    :try_end_33
    .catchall {:try_start_31 .. :try_end_33} :catchall_28

    monitor-exit p0

    return-object p1

    :cond_35
    :goto_35
    monitor-exit p0

    return-object v1

    :goto_37
    :try_start_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_28

    throw p1
.end method

.method public final e(Ljava/lang/String;)V
    .registers 3

    iget v0, p0, Lwb/m;->x:I

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lwb/m;->y:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lwb/m;->c()Z

    :cond_b
    invoke-virtual {p0, p1}, Lwb/m;->f(Ljava/lang/String;)V

    return-void
.end method

.method public final edit()Landroid/content/SharedPreferences$Editor;
    .registers 1

    return-object p0
.end method

.method public final declared-synchronized f(Ljava/lang/String;)V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_27

    if-eqz v0, :cond_b

    monitor-exit p0

    return-void

    :cond_b
    :try_start_b
    iget-object v0, p0, Lwb/m;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_29

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    iget-object v4, p0, Lwb/m;->r:Landroid/os/Handler;

    new-instance v5, Lcom/applovin/impl/adview/u;

    invoke-direct {v5, p0, v3, p1}, Lcom/applovin/impl/adview/u;-><init>(Lwb/m;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_26
    .catchall {:try_start_b .. :try_end_26} :catchall_27

    goto :goto_12

    :catchall_27
    move-exception p1

    goto :goto_2b

    :cond_29
    monitor-exit p0

    return-void

    :goto_2b
    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_27

    throw p1
.end method

.method public final g(BII)V
    .registers 7

    const/16 v0, 0xff

    if-gt p2, v0, :cond_87

    add-int/lit8 p2, p2, 0x2

    add-int/2addr p2, p3

    iput p2, p0, Lwb/m;->k:I

    iget-object p3, p0, Lwb/m;->i:Lwb/l;

    iget-object p3, p3, Lwb/l;->b:[B

    array-length p3, p3

    iget v0, p0, Lwb/m;->e:I

    add-int/2addr v0, p2

    if-lt v0, p3, :cond_76

    iget v1, p0, Lwb/m;->o:I

    if-le v1, p2, :cond_1f

    const/16 v2, 0x2000

    if-le v1, v2, :cond_1f

    invoke-static {p0, p2}, Landroidx/appcompat/widget/i;->m(Lwb/m;I)V

    goto :goto_76

    :cond_1f
    invoke-static {p3, v0}, Lwb/o;->e(II)I

    move-result p2

    new-array p3, p2, [B

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget-object v0, v0, Lwb/l;->b:[B

    iget v1, p0, Lwb/m;->e:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iput-object p3, v0, Lwb/l;->b:[B

    iget p3, p0, Lwb/m;->x:I

    if-nez p3, :cond_76

    iget-object p3, p0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    invoke-static {p3, p2}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object p3

    iget-object v0, p0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    invoke-static {v0, p2}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object p2

    if-eqz p3, :cond_4d

    if-nez p2, :cond_48

    goto :goto_4d

    :cond_48
    iput-object p3, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iput-object p2, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    goto :goto_76

    :cond_4d
    :goto_4d
    new-instance p2, Ljava/lang/Exception;

    const-string p3, "map failed"

    invoke-direct {p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string p3, "FastKV"

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget p2, p0, Lwb/m;->e:I

    add-int/lit8 p2, p2, -0xc

    iget-object p3, p0, Lwb/m;->d:Lxb/a;

    if-eqz p3, :cond_66

    const/high16 p3, 0x40000000    # 2.0f

    or-int/2addr p2, p3

    :cond_66
    iget-object p3, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {p3, v2, p2}, Lwb/l;->m(II)V

    iget-object p2, p0, Lwb/m;->i:Lwb/l;

    const/4 p3, 0x4

    iget-wide v0, p0, Lwb/m;->f:J

    invoke-virtual {p2, p3, v0, v1}, Lwb/l;->n(IJ)V

    invoke-static {p0}, Lwb/o;->q(Lwb/m;)V

    :cond_76
    :goto_76
    iget p2, p0, Lwb/m;->e:I

    iput p2, p0, Lwb/m;->j:I

    iget p3, p0, Lwb/m;->k:I

    add-int/2addr p3, p2

    iput p3, p0, Lwb/m;->e:I

    iget-object p3, p0, Lwb/m;->i:Lwb/l;

    iput p2, p3, Lwb/l;->c:I

    invoke-virtual {p3, p1}, Lwb/l;->j(B)V

    return-void

    :cond_87
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "key\'s length must less than 256"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final declared-synchronized getAll()Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-nez v0, :cond_13

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    monitor-exit p0

    return-object v0

    :catchall_10
    move-exception v0

    goto/16 :goto_b1

    :cond_13
    :try_start_13
    new-instance v1, Ljava/util/HashMap;

    mul-int/lit8 v0, v0, 0x4

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0x1

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_28
    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_af

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwb/b;

    invoke-virtual {v2}, Lwb/b;->a()B

    move-result v4

    packed-switch v4, :pswitch_data_b4

    const/4 v2, 0x0

    goto :goto_a8

    :pswitch_49
    move-object v4, v2

    check-cast v4, Lwb/h;

    iget-boolean v5, v4, Lwb/j;->e:Z

    if-eqz v5, :cond_57

    iget-object v2, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v4, v2}, Lwb/o;->f(Lwb/m;Lwb/h;Lxb/a;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_a8

    :cond_57
    check-cast v2, Lwb/h;

    iget-object v2, v2, Lwb/j;->b:Ljava/lang/Object;

    goto :goto_a8

    :pswitch_5c
    check-cast v2, Lwb/a;

    iget-boolean v4, v2, Lwb/j;->e:Z

    if-eqz v4, :cond_69

    iget-object v4, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v2, v4}, Lwb/o;->d(Lwb/m;Lwb/a;Lxb/a;)[B

    move-result-object v2

    goto :goto_a8

    :cond_69
    iget-object v2, v2, Lwb/j;->b:Ljava/lang/Object;

    goto :goto_a8

    :pswitch_6c
    check-cast v2, Lwb/i;

    iget-boolean v4, v2, Lwb/j;->e:Z

    if-eqz v4, :cond_79

    iget-object v4, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v2, v4}, Lwb/o;->g(Lwb/m;Lwb/i;Lxb/a;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a8

    :cond_79
    iget-object v2, v2, Lwb/j;->b:Ljava/lang/Object;

    goto :goto_a8

    :pswitch_7c
    check-cast v2, Lwb/d;

    iget-wide v4, v2, Lwb/d;->b:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_a8

    :pswitch_85
    check-cast v2, Lwb/g;

    iget-wide v4, v2, Lwb/g;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    goto :goto_a8

    :pswitch_8e
    check-cast v2, Lwb/e;

    iget v2, v2, Lwb/e;->b:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    goto :goto_a8

    :pswitch_97
    check-cast v2, Lwb/f;

    iget v2, v2, Lwb/f;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_a8

    :pswitch_a0
    check-cast v2, Lwb/c;

    iget-boolean v2, v2, Lwb/c;->b:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    :goto_a8
    if-eqz v2, :cond_28

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ad
    .catchall {:try_start_13 .. :try_end_ad} :catchall_10

    goto/16 :goto_28

    :cond_af
    monitor-exit p0

    return-object v1

    :goto_b1
    :try_start_b1
    monitor-exit p0
    :try_end_b2
    .catchall {:try_start_b1 .. :try_end_b2} :catchall_10

    throw v0

    nop

    :pswitch_data_b4
    .packed-switch 0x1
        :pswitch_a0
        :pswitch_97
        :pswitch_8e
        :pswitch_85
        :pswitch_7c
        :pswitch_6c
        :pswitch_5c
        :pswitch_49
    .end packed-switch
.end method

.method public final declared-synchronized getBoolean(Ljava/lang/String;Z)Z
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/b;

    if-nez p1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Lwb/b;->b()Z

    move-result p2
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    :goto_10
    monitor-exit p0

    return p2

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public final declared-synchronized getFloat(Ljava/lang/String;F)F
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/b;

    if-nez p1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Lwb/b;->c()F

    move-result p2
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    :goto_10
    monitor-exit p0

    return p2

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public final declared-synchronized getInt(Ljava/lang/String;I)I
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/b;

    if-nez p1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Lwb/b;->d()I

    move-result p2
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    :goto_10
    monitor-exit p0

    return p2

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public final declared-synchronized getLong(Ljava/lang/String;J)J
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/b;

    if-nez p1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Lwb/b;->e()J

    move-result-wide p2
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    :goto_10
    monitor-exit p0

    return-wide p2

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public final declared-synchronized getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_31

    if-nez v0, :cond_d

    monitor-exit p0

    return-object p2

    :cond_d
    :try_start_d
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_38

    move-object v1, v0

    check-cast v1, Lwb/i;

    iget-boolean v2, v1, Lwb/j;->e:Z

    if-eqz v2, :cond_38

    iget-object v0, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v1, v0}, Lwb/o;->g(Lwb/m;Lwb/i;Lxb/a;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2a

    goto :goto_33

    :cond_2a
    iput-object v0, v1, Lwb/j;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, v1, Lwb/j;->e:Z
    :try_end_2f
    .catchall {:try_start_d .. :try_end_2f} :catchall_31

    monitor-exit p0

    return-object v0

    :catchall_31
    move-exception p1

    goto :goto_3e

    :cond_33
    :goto_33
    :try_start_33
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_31

    monitor-exit p0

    return-object p2

    :cond_38
    :try_start_38
    invoke-virtual {v0}, Lwb/b;->f()Ljava/lang/String;

    move-result-object p1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_31

    monitor-exit p0

    return-object p1

    :goto_3e
    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_31

    throw p1
.end method

.method public final getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, p1}, Lwb/m;->d(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_c

    monitor-exit p0

    if-eqz p1, :cond_b

    return-object p1

    :cond_b
    return-object p2

    :catchall_c
    move-exception p1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p1
.end method

.method public final declared-synchronized h(Ljava/lang/String;[B)V
    .registers 10

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_41

    if-nez p2, :cond_f

    :try_start_6
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_b

    move-object v1, p0

    goto :goto_3c

    :catchall_b
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_44

    :cond_f
    :try_start_f
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_41

    if-eqz v0, :cond_24

    :try_start_19
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v1

    const/4 v2, 0x7

    if-eq v1, v2, :cond_24

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_b

    const/4 v0, 0x0

    :cond_24
    :try_start_24
    move-object v5, v0

    check-cast v5, Lwb/a;

    iget-object v0, p0, Lwb/m;->d:Lxb/a;
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_41

    if-eqz v0, :cond_31

    :try_start_2b
    invoke-interface {v0, p2}, Lxb/a;->a([B)[B

    move-result-object v0
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_b

    move-object v4, v0

    goto :goto_32

    :cond_31
    move-object v4, p2

    :goto_32
    const/4 v6, 0x7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    :try_start_36
    invoke-virtual/range {v1 .. v6}, Lwb/m;->a(Ljava/lang/String;Ljava/lang/Object;[BLwb/j;B)V

    invoke-virtual {p0, v2}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_3e

    :goto_3c
    monitor-exit p0

    return-void

    :catchall_3e
    move-exception v0

    :goto_3f
    move-object p1, v0

    goto :goto_44

    :catchall_41
    move-exception v0

    move-object v1, p0

    goto :goto_3f

    :goto_44
    :try_start_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_3e

    throw p1
.end method

.method public final declared-synchronized i(Ljava/lang/String;D)V
    .registers 14

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_7f

    const/4 v1, 0x5

    if-eqz v0, :cond_1e

    :try_start_f
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    if-eq v2, v1, :cond_1e

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_1a

    const/4 v0, 0x0

    goto :goto_1e

    :catchall_1a
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto :goto_84

    :cond_1e
    :goto_1e
    :try_start_1e
    check-cast v0, Lwb/d;
    :try_end_20
    .catchall {:try_start_1e .. :try_end_20} :catchall_7f

    if-nez v0, :cond_55

    :try_start_22
    sget-object v0, Lwb/m;->A:[I

    aget v0, v0, v1

    invoke-virtual {p0, v1, v0, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget v1, v0, Lwb/l;->c:I

    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v2

    iget-object v4, p0, Lwb/m;->d:Lxb/a;

    if-eqz v4, :cond_38

    invoke-interface {v4, v2, v3}, Lxb/a;->c(J)J

    :cond_38
    iget v4, v0, Lwb/l;->c:I

    invoke-virtual {v0, v4, v2, v3}, Lwb/l;->n(IJ)V

    iget v2, v0, Lwb/l;->c:I

    add-int/lit8 v2, v2, 0x8

    iput v2, v0, Lwb/l;->c:I

    invoke-virtual {p0}, Lwb/m;->n()V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    new-instance v2, Lwb/d;

    invoke-direct {v2, v1, p2, p3}, Lwb/d;-><init>(ID)V

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_22 .. :try_end_53} :catchall_1a

    :cond_53
    move-object v4, p0

    goto :goto_82

    :cond_55
    :try_start_55
    iget-wide v1, v0, Lwb/d;->b:D

    cmpl-double v3, v1, p2

    if-eqz v3, :cond_53

    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v6

    iget-object v1, p0, Lwb/m;->d:Lxb/a;
    :try_end_61
    .catchall {:try_start_55 .. :try_end_61} :catchall_7f

    if-eqz v1, :cond_66

    :try_start_63
    invoke-interface {v1, v6, v7}, Lxb/a;->c(J)J
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_1a

    :cond_66
    :try_start_66
    iget-object v1, p0, Lwb/m;->i:Lwb/l;

    iget v2, v0, Lwb/b;->a:I

    invoke-virtual {v1, v2}, Lwb/l;->e(I)J

    move-result-wide v1

    xor-long v8, v6, v1

    iput-wide p2, v0, Lwb/d;->b:D

    iget v5, v0, Lwb/b;->a:I
    :try_end_74
    .catchall {:try_start_66 .. :try_end_74} :catchall_7f

    move-object v4, p0

    :try_start_75
    invoke-virtual/range {v4 .. v9}, Lwb/m;->p(IJJ)V

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_7b
    .catchall {:try_start_75 .. :try_end_7b} :catchall_7c

    goto :goto_82

    :catchall_7c
    move-exception v0

    :goto_7d
    move-object p1, v0

    goto :goto_84

    :catchall_7f
    move-exception v0

    move-object v4, p0

    goto :goto_7d

    :goto_82
    monitor-exit p0

    return-void

    :goto_84
    :try_start_84
    monitor-exit p0
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_7c

    throw p1
.end method

.method public final declared-synchronized j(Ljava/lang/String;Ljava/lang/Object;Lxb/b;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lxb/b<",
            "TT;>;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    if-eqz p3, :cond_8f

    const-string v1, "StringSet"

    iget-object v0, p0, Lwb/m;->c:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_83

    if-eqz v0, :cond_86

    if-nez p2, :cond_1c

    :try_start_12
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_17

    monitor-exit p0

    return-void

    :catchall_17
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_98

    :cond_1c
    const/4 v2, 0x0

    :try_start_1d
    invoke-interface {p3, p2}, Lxb/b;->b(Ljava/lang/Object;)[B

    move-result-object p3
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_21} :catch_22
    .catchall {:try_start_1d .. :try_end_21} :catchall_17

    goto :goto_2c

    :catch_22
    move-exception v0

    move-object p3, v0

    :try_start_24
    const-string v0, "FastKV"

    iget-object v3, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-static {v0, v3, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2b
    .catchall {:try_start_24 .. :try_end_2b} :catchall_83

    move-object p3, v2

    :goto_2c
    if-nez p3, :cond_33

    :try_start_2e
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_17

    monitor-exit p0

    return-void

    :cond_33
    :try_start_33
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_3b
    .catchall {:try_start_33 .. :try_end_3b} :catchall_83

    if-eqz v0, :cond_49

    :try_start_3d
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_49

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_17

    goto :goto_4a

    :cond_49
    move-object v2, v0

    :goto_4a
    :try_start_4a
    move-object v7, v2

    check-cast v7, Lwb/h;

    invoke-static {v1}, Lwb/l;->i(Ljava/lang/String;)I

    move-result v0

    new-instance v2, Lwb/l;

    add-int/lit8 v3, v0, 0x1

    array-length v4, p3

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Lwb/l;-><init>(I)V

    int-to-byte v0, v0

    invoke-virtual {v2, v0}, Lwb/l;->j(B)V

    invoke-virtual {v2, v1}, Lwb/l;->o(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Lwb/l;->k([B)V

    iget-object p3, v2, Lwb/l;->b:[B

    iget-object v0, p0, Lwb/m;->d:Lxb/a;
    :try_end_68
    .catchall {:try_start_4a .. :try_end_68} :catchall_83

    if-eqz v0, :cond_6e

    :try_start_6a
    invoke-interface {v0, p3}, Lxb/a;->a([B)[B

    move-result-object p3
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_17

    :cond_6e
    move-object v6, p3

    if-nez v6, :cond_73

    monitor-exit p0

    return-void

    :cond_73
    const/16 v8, 0x8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    :try_start_78
    invoke-virtual/range {v3 .. v8}, Lwb/m;->a(Ljava/lang/String;Ljava/lang/Object;[BLwb/j;B)V

    invoke-virtual {p0, v4}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_7e
    .catchall {:try_start_78 .. :try_end_7e} :catchall_80

    monitor-exit p0

    return-void

    :catchall_80
    move-exception v0

    :goto_81
    move-object p1, v0

    goto :goto_98

    :catchall_83
    move-exception v0

    move-object v3, p0

    goto :goto_81

    :cond_86
    move-object v3, p0

    :try_start_87
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Encoder hasn\'t been registered"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8f
    move-object v3, p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Encoder is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_98
    monitor-exit p0
    :try_end_99
    .catchall {:try_start_87 .. :try_end_99} :catchall_80

    throw p1
.end method

.method public final k(BII)V
    .registers 12

    iget v0, p0, Lwb/m;->o:I

    sub-int v1, p3, p2

    add-int/2addr v1, v0

    iput v1, p0, Lwb/m;->o:I

    new-instance v0, Lwb/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lwb/q;->a:I

    iput p3, v0, Lwb/q;->b:I

    iget-object p3, p0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    or-int/lit8 p1, p1, -0x80

    int-to-byte p1, p1

    iget-object p3, p0, Lwb/m;->i:Lwb/l;

    iget-object p3, p3, Lwb/l;->b:[B

    aget-byte v0, p3, p2

    and-int/lit8 v1, p2, 0x7

    shl-int/lit8 v1, v1, 0x3

    iget-wide v2, p0, Lwb/m;->f:J

    xor-int/2addr v0, p1

    int-to-long v4, v0

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    shl-long v0, v4, v1

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lwb/m;->f:J

    aput-byte p1, p3, p2

    iput p2, p0, Lwb/m;->w:I

    return-void
.end method

.method public final l(Ljava/nio/MappedByteBuffer;)V
    .registers 5

    const/4 v0, 0x4

    iget-wide v1, p0, Lwb/m;->f:J

    invoke-virtual {p1, v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget v0, p0, Lwb/m;->w:I

    if-eqz v0, :cond_13

    iget-object v1, p0, Lwb/m;->i:Lwb/l;

    iget-object v1, v1, Lwb/l;->b:[B

    aget-byte v1, v1, v0

    invoke-virtual {p1, v0, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :cond_13
    iget v0, p0, Lwb/m;->k:I

    if-eqz v0, :cond_27

    iget v0, p0, Lwb/m;->j:I

    invoke-virtual {p1, v0}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget-object v0, v0, Lwb/l;->b:[B

    iget v1, p0, Lwb/m;->j:I

    iget v2, p0, Lwb/m;->k:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    :cond_27
    return-void
.end method

.method public final m(BI)V
    .registers 7

    iget-wide v0, p0, Lwb/m;->f:J

    const-wide/16 v2, 0x1

    invoke-static {p2, v2, v3}, Lwb/o;->p(IJ)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lwb/m;->f:J

    iget v2, p0, Lwb/m;->x:I

    const/4 v3, 0x4

    if-nez v2, :cond_27

    iget-object v2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2, v3, v0, v1}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p2, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v1, p0, Lwb/m;->f:J

    invoke-virtual {v0, v3, v1, v2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, p2, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    goto :goto_2c

    :cond_27
    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v2, v3, v0, v1}, Lwb/l;->n(IJ)V

    :goto_2c
    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget-object v0, v0, Lwb/l;->b:[B

    aput-byte p1, v0, p2

    return-void
.end method

.method public final n()V
    .registers 6

    iget-wide v0, p0, Lwb/m;->f:J

    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    iget v3, p0, Lwb/m;->j:I

    iget v4, p0, Lwb/m;->k:I

    invoke-virtual {v2, v3, v4}, Lwb/l;->b(II)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lwb/m;->f:J

    iget v0, p0, Lwb/m;->e:I

    add-int/lit8 v0, v0, -0xc

    iget-object v1, p0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_1a

    const/high16 v1, 0x40000000    # 2.0f

    or-int/2addr v0, v1

    :cond_1a
    iget v1, p0, Lwb/m;->x:I

    const/4 v2, 0x0

    if-nez v1, :cond_3a

    iget-object v1, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p0, v1}, Lwb/m;->l(Ljava/nio/MappedByteBuffer;)V

    iget-object v1, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v2, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1, v2, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p0, v0}, Lwb/m;->l(Ljava/nio/MappedByteBuffer;)V

    goto :goto_47

    :cond_3a
    iget-object v1, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v1, v2, v0}, Lwb/l;->m(II)V

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    const/4 v1, 0x4

    iget-wide v3, p0, Lwb/m;->f:J

    invoke-virtual {v0, v1, v3, v4}, Lwb/l;->n(IJ)V

    :goto_47
    iput v2, p0, Lwb/m;->w:I

    iput v2, p0, Lwb/m;->k:I

    return-void
.end method

.method public final o(IJI)V
    .registers 9

    iget-wide v0, p0, Lwb/m;->f:J

    invoke-static {p4, p2, p3}, Lwb/o;->p(IJ)J

    move-result-wide p2

    xor-long/2addr p2, v0

    iput-wide p2, p0, Lwb/m;->f:J

    iget v0, p0, Lwb/m;->x:I

    const/4 v1, 0x4

    if-nez v0, :cond_25

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, v1, p2, p3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2, p4, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v2, p0, Lwb/m;->f:J

    invoke-virtual {p2, v1, v2, v3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p2, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p2, p4, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    goto :goto_2a

    :cond_25
    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v0, v1, p2, p3}, Lwb/l;->n(IJ)V

    :goto_2a
    iget-object p2, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {p2, p4, p1}, Lwb/l;->m(II)V

    return-void
.end method

.method public final p(IJJ)V
    .registers 10

    iget-wide v0, p0, Lwb/m;->f:J

    invoke-static {p1, p4, p5}, Lwb/o;->p(IJ)J

    move-result-wide p4

    xor-long/2addr p4, v0

    iput-wide p4, p0, Lwb/m;->f:J

    iget v0, p0, Lwb/m;->x:I

    const/4 v1, 0x4

    if-nez v0, :cond_25

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v0, v1, p4, p5}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p4, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p4, p1, p2, p3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p4, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v2, p0, Lwb/m;->f:J

    invoke-virtual {p4, v1, v2, v3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object p4, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p4, p1, p2, p3}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    goto :goto_2a

    :cond_25
    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v0, v1, p4, p5}, Lwb/l;->n(IJ)V

    :goto_2a
    iget-object p4, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {p4, p1, p2, p3}, Lwb/l;->n(IJ)V

    return-void
.end method

.method public final declared-synchronized putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    .registers 6

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    if-eq v2, v1, :cond_1c

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v0, 0x0

    goto :goto_1c

    :catchall_1a
    move-exception p1

    goto :goto_51

    :cond_1c
    :goto_1c
    check-cast v0, Lwb/c;

    if-nez v0, :cond_40

    sget-object v0, Lwb/m;->A:[I

    aget v0, v0, v1

    invoke-virtual {p0, v1, v0, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget v1, v0, Lwb/l;->c:I

    int-to-byte v2, p2

    invoke-virtual {v0, v2}, Lwb/l;->j(B)V

    invoke-virtual {p0}, Lwb/m;->n()V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    new-instance v2, Lwb/c;

    invoke-direct {v2, v1, p2}, Lwb/c;-><init>(IZ)V

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V

    goto :goto_4f

    :cond_40
    iget-boolean v1, v0, Lwb/c;->b:Z

    if-eq v1, p2, :cond_4f

    iput-boolean p2, v0, Lwb/c;->b:Z

    int-to-byte p2, p2

    iget v0, v0, Lwb/b;->a:I

    invoke-virtual {p0, p2, v0}, Lwb/m;->m(BI)V

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_1 .. :try_end_4f} :catchall_1a

    :cond_4f
    :goto_4f
    monitor-exit p0

    return-object p0

    :goto_51
    :try_start_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_1a

    throw p1
.end method

.method public final declared-synchronized putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    .registers 9

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;

    const/4 v1, 0x3

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    if-eq v2, v1, :cond_1c

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v0, 0x0

    goto :goto_1c

    :catchall_1a
    move-exception p1

    goto :goto_77

    :cond_1c
    :goto_1c
    check-cast v0, Lwb/e;

    if-nez v0, :cond_4a

    sget-object v0, Lwb/m;->A:[I

    aget v0, v0, v1

    invoke-virtual {p0, v1, v0, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget v1, v0, Lwb/l;->c:I

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    iget-object v3, p0, Lwb/m;->d:Lxb/a;

    if-eqz v3, :cond_36

    invoke-interface {v3, v2}, Lxb/a;->b(I)I

    :cond_36
    invoke-virtual {v0, v2}, Lwb/l;->l(I)V

    invoke-virtual {p0}, Lwb/m;->n()V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    new-instance v2, Lwb/e;

    invoke-direct {v2, v1, p2}, Lwb/e;-><init>(IF)V

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V

    goto :goto_75

    :cond_4a
    iget v1, v0, Lwb/e;->b:F

    cmpl-float v1, v1, p2

    if-eqz v1, :cond_75

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    iget-object v2, p0, Lwb/m;->d:Lxb/a;

    if-eqz v2, :cond_5b

    invoke-interface {v2, v1}, Lxb/a;->b(I)I

    :cond_5b
    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    iget v3, v0, Lwb/b;->a:I

    invoke-virtual {v2, v3}, Lwb/l;->d(I)I

    move-result v2

    xor-int/2addr v2, v1

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    iput p2, v0, Lwb/e;->b:F

    iget p2, v0, Lwb/b;->a:I

    invoke-virtual {p0, v1, v2, v3, p2}, Lwb/m;->o(IJI)V

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_75
    .catchall {:try_start_1 .. :try_end_75} :catchall_1a

    :cond_75
    :goto_75
    monitor-exit p0

    return-object p0

    :goto_77
    :try_start_77
    monitor-exit p0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_1a

    throw p1
.end method

.method public final declared-synchronized putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    .registers 8

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;

    const/4 v1, 0x2

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    if-eq v2, v1, :cond_1c

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v0, 0x0

    goto :goto_1c

    :catchall_1a
    move-exception p1

    goto :goto_74

    :cond_1c
    :goto_1c
    check-cast v0, Lwb/f;

    if-nez v0, :cond_46

    sget-object v0, Lwb/m;->A:[I

    aget v0, v0, v1

    invoke-virtual {p0, v1, v0, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget v1, v0, Lwb/l;->c:I

    iget-object v2, p0, Lwb/m;->d:Lxb/a;

    if-eqz v2, :cond_32

    invoke-interface {v2, p2}, Lxb/a;->b(I)I

    :cond_32
    invoke-virtual {v0, p2}, Lwb/l;->l(I)V

    invoke-virtual {p0}, Lwb/m;->n()V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    new-instance v2, Lwb/f;

    invoke-direct {v2, v1, p2}, Lwb/f;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V

    goto :goto_72

    :cond_46
    iget v1, v0, Lwb/f;->b:I

    if-eq v1, p2, :cond_72

    iget-object v1, p0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_51

    invoke-interface {v1, p2}, Lxb/a;->b(I)I

    :cond_51
    iget-object v1, p0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_5e

    iget-object v1, p0, Lwb/m;->i:Lwb/l;

    iget v2, v0, Lwb/b;->a:I

    invoke-virtual {v1, v2}, Lwb/l;->d(I)I

    move-result v1

    goto :goto_60

    :cond_5e
    iget v1, v0, Lwb/f;->b:I

    :goto_60
    xor-int/2addr v1, p2

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    iput p2, v0, Lwb/f;->b:I

    iget v0, v0, Lwb/b;->a:I

    invoke-virtual {p0, p2, v1, v2, v0}, Lwb/m;->o(IJI)V

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_72
    .catchall {:try_start_1 .. :try_end_72} :catchall_1a

    :cond_72
    :goto_72
    monitor-exit p0

    return-object p0

    :goto_74
    :try_start_74
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_1a

    throw p1
.end method

.method public final declared-synchronized putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    .registers 13

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_80

    const/4 v1, 0x4

    if-eqz v0, :cond_1f

    :try_start_f
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v2

    if-eq v2, v1, :cond_1f

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_1a

    const/4 v0, 0x0

    goto :goto_1f

    :catchall_1a
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_85

    :cond_1f
    :goto_1f
    :try_start_1f
    check-cast v0, Lwb/g;
    :try_end_21
    .catchall {:try_start_1f .. :try_end_21} :catchall_80

    if-nez v0, :cond_52

    :try_start_23
    sget-object v0, Lwb/m;->A:[I

    aget v0, v0, v1

    invoke-virtual {p0, v1, v0, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget v1, v0, Lwb/l;->c:I

    iget-object v2, p0, Lwb/m;->d:Lxb/a;

    if-eqz v2, :cond_35

    invoke-interface {v2, p2, p3}, Lxb/a;->c(J)J

    :cond_35
    iget v2, v0, Lwb/l;->c:I

    invoke-virtual {v0, v2, p2, p3}, Lwb/l;->n(IJ)V

    iget v2, v0, Lwb/l;->c:I

    add-int/lit8 v2, v2, 0x8

    iput v2, v0, Lwb/l;->c:I

    invoke-virtual {p0}, Lwb/m;->n()V

    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    new-instance v2, Lwb/g;

    invoke-direct {v2, v1, p2, p3}, Lwb/g;-><init>(IJ)V

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_23 .. :try_end_50} :catchall_1a

    :cond_50
    move-object v3, p0

    goto :goto_83

    :cond_52
    :try_start_52
    iget-wide v1, v0, Lwb/g;->b:J

    cmp-long v3, v1, p2

    if-eqz v3, :cond_50

    iget-object v1, p0, Lwb/m;->d:Lxb/a;
    :try_end_5a
    .catchall {:try_start_52 .. :try_end_5a} :catchall_80

    if-eqz v1, :cond_5f

    :try_start_5c
    invoke-interface {v1, p2, p3}, Lxb/a;->c(J)J
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_1a

    :cond_5f
    :try_start_5f
    iget-object v1, p0, Lwb/m;->d:Lxb/a;
    :try_end_61
    .catchall {:try_start_5f .. :try_end_61} :catchall_80

    if-eqz v1, :cond_6c

    :try_start_63
    iget-object v1, p0, Lwb/m;->i:Lwb/l;

    iget v2, v0, Lwb/b;->a:I

    invoke-virtual {v1, v2}, Lwb/l;->e(I)J

    move-result-wide v1
    :try_end_6b
    .catchall {:try_start_63 .. :try_end_6b} :catchall_1a

    goto :goto_6e

    :cond_6c
    :try_start_6c
    iget-wide v1, v0, Lwb/g;->b:J

    :goto_6e
    xor-long v7, p2, v1

    iput-wide p2, v0, Lwb/g;->b:J

    iget v4, v0, Lwb/b;->a:I
    :try_end_74
    .catchall {:try_start_6c .. :try_end_74} :catchall_80

    move-object v3, p0

    move-wide v5, p2

    :try_start_76
    invoke-virtual/range {v3 .. v8}, Lwb/m;->p(IJJ)V

    invoke-virtual {p0, p1}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_7c
    .catchall {:try_start_76 .. :try_end_7c} :catchall_7d

    goto :goto_83

    :catchall_7d
    move-exception v0

    :goto_7e
    move-object p1, v0

    goto :goto_85

    :catchall_80
    move-exception v0

    move-object v3, p0

    goto :goto_7e

    :goto_83
    monitor-exit p0

    return-object v3

    :goto_85
    :try_start_85
    monitor-exit p0
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_7d

    throw p1
.end method

.method public final declared-synchronized putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 10

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lwb/m;->b(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_71

    if-nez p2, :cond_10

    :try_start_6
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_b

    move-object v1, p0

    goto :goto_6c

    :catchall_b
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto/16 :goto_74

    :cond_10
    :try_start_10
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_71

    if-eqz v0, :cond_25

    :try_start_1a
    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_25

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_b

    const/4 v0, 0x0

    :cond_25
    :try_start_25
    move-object v5, v0

    check-cast v5, Lwb/i;
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_71

    if-eqz v5, :cond_38

    :try_start_2a
    iget-boolean v0, v5, Lwb/j;->e:Z

    if-nez v0, :cond_38

    iget-object v0, v5, Lwb/j;->b:Ljava/lang/Object;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_b

    if-eqz v0, :cond_38

    monitor-exit p0

    return-object p0

    :cond_38
    :try_start_38
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_71

    if-eqz v0, :cond_41

    :try_start_3e
    sget-object v0, Lwb/m;->z:[B
    :try_end_40
    .catchall {:try_start_3e .. :try_end_40} :catchall_b

    goto :goto_47

    :cond_41
    :try_start_41
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    :goto_47
    iget-object v1, p0, Lwb/m;->d:Lxb/a;
    :try_end_49
    .catchall {:try_start_41 .. :try_end_49} :catchall_71

    if-eqz v1, :cond_4f

    :try_start_4b
    invoke-interface {v1, v0}, Lxb/a;->a([B)[B

    move-result-object v0

    :cond_4f
    move-object v4, v0

    if-nez v4, :cond_62

    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Encrypt failed"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string p2, "FastKV"

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_60
    .catchall {:try_start_4b .. :try_end_60} :catchall_b

    monitor-exit p0

    return-object p0

    :cond_62
    const/4 v6, 0x6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    :try_start_66
    invoke-virtual/range {v1 .. v6}, Lwb/m;->a(Ljava/lang/String;Ljava/lang/Object;[BLwb/j;B)V

    invoke-virtual {p0, v2}, Lwb/m;->e(Ljava/lang/String;)V
    :try_end_6c
    .catchall {:try_start_66 .. :try_end_6c} :catchall_6e

    :goto_6c
    monitor-exit p0

    return-object v1

    :catchall_6e
    move-exception v0

    :goto_6f
    move-object p1, v0

    goto :goto_74

    :catchall_71
    move-exception v0

    move-object v1, p0

    goto :goto_6f

    :goto_74
    :try_start_74
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_6e

    throw p1
.end method

.method public final declared-synchronized putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/SharedPreferences$Editor;"
        }
    .end annotation

    monitor-enter p0

    if-nez p2, :cond_9

    :try_start_3
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_e

    :catchall_7
    move-exception p1

    goto :goto_10

    :cond_9
    sget-object v0, Lwb/r;->a:Lwb/r;

    invoke-virtual {p0, p1, p2, v0}, Lwb/m;->j(Ljava/lang/String;Ljava/lang/Object;Lxb/b;)V
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_7

    :goto_e
    monitor-exit p0

    return-object p0

    :goto_10
    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_7

    throw p1
.end method

.method public final q(Ljava/lang/String;[BB)I
    .registers 10

    array-length v0, p2

    const v1, 0xffff

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    const/16 v1, 0x8

    if-eqz v0, :cond_1e

    const/4 v2, 0x6

    if-eq p3, v2, :cond_1c

    const/4 v2, 0x7

    if-eq p3, v2, :cond_19

    if-eq p3, v1, :cond_16

    goto :goto_1e

    :cond_16
    const/16 p3, 0xb

    goto :goto_1e

    :cond_19
    const/16 p3, 0xa

    goto :goto_1e

    :cond_1c
    const/16 p3, 0x9

    :cond_1e
    :goto_1e
    const/4 v2, 0x2

    if-eqz v0, :cond_23

    const/4 v3, 0x4

    goto :goto_24

    :cond_23
    const/4 v3, 0x2

    :goto_24
    array-length v4, p2

    add-int/2addr v3, v4

    invoke-virtual {p0, p3, v3, p1}, Lwb/m;->r(BILjava/lang/String;)Z

    if-eqz v0, :cond_32

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    array-length p3, p2

    invoke-virtual {p1, p3}, Lwb/l;->l(I)V

    goto :goto_49

    :cond_32
    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    array-length p3, p2

    int-to-short p3, p3

    iget-object v0, p1, Lwb/l;->b:[B

    iget v3, p1, Lwb/l;->c:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p1, Lwb/l;->c:I

    int-to-byte v5, p3

    aput-byte v5, v0, v3

    add-int/2addr v3, v2

    iput v3, p1, Lwb/l;->c:I

    shr-int/lit8 p1, p3, 0x8

    int-to-byte p1, p1

    aput-byte p1, v0, v4

    :goto_49
    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget p3, p1, Lwb/l;->c:I

    invoke-virtual {p1, p2}, Lwb/l;->k([B)V

    return p3
.end method

.method public final r(BILjava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    iget-object v1, p0, Lwb/m;->d:Lxb/a;

    if-eqz v1, :cond_2a

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    invoke-interface {v1, p3}, Lxb/a;->a([B)[B

    move-result-object p3

    array-length v1, p3

    invoke-virtual {p0, p1, v1, p2}, Lwb/m;->g(BII)V

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    int-to-byte p2, v1

    invoke-virtual {p1, p2}, Lwb/l;->j(B)V

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget-object p2, p1, Lwb/l;->b:[B

    iget p1, p1, Lwb/l;->c:I

    invoke-static {p3, v0, p2, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget p2, p1, Lwb/l;->c:I

    add-int/2addr p2, v1

    iput p2, p1, Lwb/l;->c:I

    goto :goto_53

    :cond_2a
    invoke-static {p3}, Lwb/l;->i(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, p1, v1, p2}, Lwb/m;->g(BII)V

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    int-to-byte p2, v1

    invoke-virtual {p1, p2}, Lwb/l;->j(B)V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v1, p1, :cond_4e

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget-object p2, p1, Lwb/l;->b:[B

    iget p1, p1, Lwb/l;->c:I

    invoke-virtual {p3, v0, v1, p2, p1}, Ljava/lang/String;->getBytes(II[BI)V

    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget p2, p1, Lwb/l;->c:I

    add-int/2addr p2, v1

    iput p2, p1, Lwb/l;->c:I

    goto :goto_53

    :cond_4e
    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    invoke-virtual {p1, p3}, Lwb/l;->o(Ljava/lang/String;)V

    :goto_53
    const/4 p1, 0x1

    return p1
.end method

.method public final declared-synchronized registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .registers 3

    monitor-enter p0

    if-nez p1, :cond_5

    monitor-exit p0

    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Lwb/m;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lwb/m;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_13

    goto :goto_15

    :catchall_13
    move-exception p1

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit p0

    return-void

    :goto_17
    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_13

    throw p1
.end method

.method public final declared-synchronized remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/b;

    if-eqz v0, :cond_a9

    iget-object v1, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lwb/b;->a()B

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x0

    if-gt v1, v2, :cond_2e

    invoke-static {p1}, Lwb/l;->i(Ljava/lang/String;)I

    move-result p1

    iget v0, v0, Lwb/b;->a:I

    add-int/lit8 p1, p1, 0x2

    sub-int p1, v0, p1

    sget-object v2, Lwb/m;->A:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    invoke-virtual {p0, v1, p1, v0}, Lwb/m;->k(BII)V

    goto :goto_43

    :catchall_2b
    move-exception p1

    goto/16 :goto_ab

    :cond_2e
    check-cast v0, Lwb/j;

    iget p1, v0, Lwb/j;->c:I

    iget v2, v0, Lwb/b;->a:I

    iget v4, v0, Lwb/j;->d:I

    add-int/2addr v2, v4

    invoke-virtual {p0, v1, p1, v2}, Lwb/m;->k(BII)V

    iget-boolean p1, v0, Lwb/j;->e:Z

    if-eqz p1, :cond_43

    iget-object p1, v0, Lwb/j;->b:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    :cond_43
    :goto_43
    or-int/lit8 p1, v1, -0x80

    int-to-byte p1, p1

    iget v0, p0, Lwb/m;->x:I

    const/4 v1, 0x4

    if-nez v0, :cond_68

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-wide v4, p0, Lwb/m;->f:J

    invoke-virtual {v0, v1, v4, v5}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget v2, p0, Lwb/m;->w:I

    invoke-virtual {v0, v2, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-wide v4, p0, Lwb/m;->f:J

    invoke-virtual {v0, v1, v4, v5}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget v1, p0, Lwb/m;->w:I

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    goto :goto_6f

    :cond_68
    iget-object p1, p0, Lwb/m;->i:Lwb/l;

    iget-wide v4, p0, Lwb/m;->f:J

    invoke-virtual {p1, v1, v4, v5}, Lwb/l;->n(IJ)V

    :goto_6f
    const/4 p1, 0x0

    iput p1, p0, Lwb/m;->w:I

    if-eqz v3, :cond_8b

    iget v0, p0, Lwb/m;->x:I

    if-nez v0, :cond_86

    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcb/e;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p0, v3}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_8b

    :cond_86
    iget-object v0, p0, Lwb/m;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8b
    :goto_8b
    iget v0, p0, Lwb/m;->o:I

    const/16 v1, 0x2000

    if-ge v0, v1, :cond_9b

    iget-object v0, p0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_9e

    :cond_9b
    invoke-static {p0, p1}, Landroidx/appcompat/widget/i;->m(Lwb/m;I)V

    :cond_9e
    iget p1, p0, Lwb/m;->x:I

    if-eqz p1, :cond_a9

    iget-boolean p1, p0, Lwb/m;->y:Z

    if-eqz p1, :cond_a9

    invoke-virtual {p0}, Lwb/m;->c()Z
    :try_end_a9
    .catchall {:try_start_1 .. :try_end_a9} :catchall_2b

    :cond_a9
    monitor-exit p0

    return-object p0

    :goto_ab
    :try_start_ab
    monitor-exit p0
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_2b

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FastKV: path:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " name:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final declared-synchronized unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/m;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

###### Class wb.m.a (wb.m$a)
.class public final Lwb/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final d:Lj$/util/concurrent/ConcurrentHashMap;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public c:Lcg/k$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lwb/m$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_18

    :cond_14
    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_18
    iput-object p1, p0, Lwb/m$a;->a:Ljava/lang/String;

    const-string p1, "prf2"

    iput-object p1, p0, Lwb/m$a;->b:Ljava/lang/String;

    return-void

    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "path is empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
