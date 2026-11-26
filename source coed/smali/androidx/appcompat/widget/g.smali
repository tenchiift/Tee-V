###### Class androidx.appcompat.widget.g (androidx.appcompat.widget.g)
.class public final Landroidx/appcompat/widget/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;
.implements Ly3/g$a;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/g;->a:Ljava/lang/Object;

    new-instance v0, Lg1/a;

    invoke-direct {v0, p1}, Lg1/a;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/widget/g;->a:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;
    .registers 3

    instance-of v0, p1, Landroid/text/method/NumberKeyListener;

    if-nez v0, :cond_21

    iget-object v0, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    check-cast v0, Lg1/a;

    iget-object v0, v0, Lg1/a;->a:Lg1/a$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lg1/e;

    if-eqz v0, :cond_12

    return-object p1

    :cond_12
    if-nez p1, :cond_16

    const/4 p1, 0x0

    return-object p1

    :cond_16
    instance-of v0, p1, Landroid/text/method/NumberKeyListener;

    if-eqz v0, :cond_1b

    return-object p1

    :cond_1b
    new-instance v0, Lg1/e;

    invoke-direct {v0, p1}, Lg1/e;-><init>(Landroid/text/method/KeyListener;)V

    return-object v0

    :cond_21
    return-object p1
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/g;->a:Ljava/lang/Object;

    check-cast v0, Li7/c0;

    iget-object v1, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Li7/c0;->g()V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-virtual {p1, v2, v1}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    iget-object p1, v0, Li7/c0;->r:Ljava/lang/Object;

    monitor-enter p1

    :try_start_23
    iget-object v1, v0, Li7/c0;->o:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-eqz v1, :cond_45

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/4 v1, 0x0

    const/16 v2, 0x7d1

    invoke-direct {v0, v2, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    iget-object v1, v0, Lcom/google/android/gms/common/api/Status;->d:Landroid/app/PendingIntent;

    if-eqz v1, :cond_39

    new-instance v1, Lr7/g;

    invoke-direct {v1, v0}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_3e

    :cond_39
    new-instance v1, Lr7/b;

    invoke-direct {v1, v0}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    :goto_3e
    invoke-virtual {p2, v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    monitor-exit p1

    return-void

    :catchall_43
    move-exception p2

    goto :goto_49

    :cond_45
    iput-object p2, v0, Li7/c0;->o:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit p1

    return-void

    :goto_49
    monitor-exit p1
    :try_end_4a
    .catchall {:try_start_23 .. :try_end_4a} :catchall_43

    throw p2
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget-object v0, p0, Landroidx/appcompat/widget/g;->a:Ljava/lang/Object;

    check-cast v0, Ly3/g;

    iget-object v1, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    check-cast v1, Ls3/c;

    move-object v2, p1

    check-cast v2, Landroid/database/sqlite/SQLiteDatabase;

    sget-object p1, Ly3/g;->e:Lp3/b;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2, v1}, Ly3/g;->d(Landroid/database/sqlite/SQLiteDatabase;Ls3/c;)Ljava/lang/Long;

    move-result-object v3

    if-nez v3, :cond_19

    goto :goto_52

    :cond_19
    const-string v10, "code"

    const-string v11, "inline"

    const-string v4, "_id"

    const-string v5, "transport_name"

    const-string v6, "timestamp_ms"

    const-string v7, "uptime_ms"

    const-string v8, "payload_encoding"

    const-string v9, "payload"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v6

    iget-object v3, v0, Ly3/g;->d:Ly3/a;

    invoke-virtual {v3}, Ly3/a;->c()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const-string v3, "events"

    const-string v5, "context_id = ?"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    new-instance v4, Li7/r;

    invoke-direct {v4, v0, p1, v1}, Li7/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4}, Ly3/g;->k(Landroid/database/Cursor;Ly3/g$a;)Ljava/lang/Object;

    :goto_52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "event_id IN ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_5f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_82

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ly3/d;

    invoke-virtual {v4}, Ly3/d;->b()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_7f

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_7f
    add-int/lit8 v3, v3, 0x1

    goto :goto_5f

    :cond_82
    const/16 v3, 0x29

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, "name"

    const-string v4, "value"

    const-string v5, "event_id"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v3, "event_metadata"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    new-instance v2, Lbg/g;

    invoke-direct {v2, v0}, Lbg/g;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2}, Ly3/g;->k(Landroid/database/Cursor;Ly3/g$a;)Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    :goto_ab
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_109

    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly3/d;

    invoke-virtual {v2}, Ly3/d;->b()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c6

    goto :goto_ab

    :cond_c6
    invoke-virtual {v2}, Ly3/d;->a()Ls3/f;

    move-result-object v3

    invoke-virtual {v3}, Ls3/f;->i()Ls3/a$a;

    move-result-object v3

    invoke-virtual {v2}, Ly3/d;->b()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ly3/g$b;

    iget-object v6, v5, Ly3/g$b;->a:Ljava/lang/String;

    iget-object v5, v5, Ly3/g$b;->b:Ljava/lang/String;

    invoke-virtual {v3, v6, v5}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e0

    :cond_f4
    invoke-virtual {v2}, Ly3/d;->b()J

    move-result-wide v4

    invoke-virtual {v2}, Ly3/d;->c()Ls3/i;

    move-result-object v2

    invoke-virtual {v3}, Ls3/a$a;->b()Ls3/a;

    move-result-object v3

    new-instance v6, Ly3/b;

    invoke-direct {v6, v4, v5, v2, v3}, Ly3/b;-><init>(JLs3/i;Ls3/f;)V

    invoke-interface {v1, v6}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto :goto_ab

    :cond_109
    return-object p1
.end method

.method public b(Landroid/util/AttributeSet;I)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/g;->a:Ljava/lang/Object;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Li/a;->i:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 p2, 0xe

    :try_start_11
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1f

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1
    :try_end_1c
    .catchall {:try_start_11 .. :try_end_1c} :catchall_1d

    goto :goto_1f

    :catchall_1d
    move-exception p2

    goto :goto_26

    :cond_1f
    :goto_1f
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0, v1}, Landroidx/appcompat/widget/g;->d(Z)V

    return-void

    :goto_26
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method public c(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)Lg1/c;
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    check-cast v0, Lg1/a;

    if-nez p1, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    goto :goto_1d

    :cond_b
    iget-object v0, v0, Lg1/a;->a:Lg1/a$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v1, p1, Lg1/c;

    if-eqz v1, :cond_15

    goto :goto_1d

    :cond_15
    new-instance v1, Lg1/c;

    iget-object v0, v0, Lg1/a$a;->a:Landroid/widget/EditText;

    invoke-direct {v1, v0, p1, p2}, Lg1/c;-><init>(Landroid/widget/EditText;Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V

    move-object p1, v1

    :goto_1d
    check-cast p1, Lg1/c;

    return-object p1
.end method

.method public d(Z)V
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/widget/g;->b:Ljava/lang/Object;

    check-cast v0, Lg1/a;

    iget-object v0, v0, Lg1/a;->a:Lg1/a$a;

    iget-object v0, v0, Lg1/a$a;->b:Lg1/g;

    iget-boolean v1, v0, Lg1/g;->c:Z

    if-eq v1, p1, :cond_4e

    iget-object v1, v0, Lg1/g;->b:Lg1/g$a;

    if-eqz v1, :cond_3d

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v1

    iget-object v2, v0, Lg1/g;->b:Lg1/g$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "initCallback cannot be null"

    invoke-static {v2, v3}, Lcd/f;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v1, Landroidx/emoji2/text/d;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_27
    iget-object v1, v1, Landroidx/emoji2/text/d;->b:Lv/b;

    invoke-virtual {v1, v2}, Lv/b;->remove(Ljava/lang/Object;)Z
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_34

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_3d

    :catchall_34
    move-exception p1

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1

    :cond_3d
    :goto_3d
    iput-boolean p1, v0, Lg1/g;->c:Z

    if-eqz p1, :cond_4e

    iget-object p1, v0, Lg1/g;->a:Landroid/widget/EditText;

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/emoji2/text/d;->b()I

    move-result v0

    invoke-static {p1, v0}, Lg1/g;->a(Landroid/widget/EditText;I)V

    :cond_4e
    return-void
.end method
