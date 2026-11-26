###### Class androidx.lifecycle.t (androidx.lifecycle.t)
.class public final Landroidx/lifecycle/t;
.super Landroidx/lifecycle/k;


# instance fields
.field public final b:Z

.field public c:Lp/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lp/a<",
            "Landroidx/lifecycle/q;",
            "Landroidx/lifecycle/t$a;",
            ">;"
        }
    .end annotation
.end field

.field public d:Landroidx/lifecycle/k$b;

.field public final e:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/lifecycle/r;",
            ">;"
        }
    .end annotation
.end field

.field public f:I

.field public g:Z

.field public h:Z

.field public final i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/lifecycle/k$b;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lcd/s0;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/r;)V
    .registers 4

    invoke-direct {p0}, Landroidx/lifecycle/k;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/t;->b:Z

    new-instance v0, Lp/a;

    invoke-direct {v0}, Lp/a;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/t;->c:Lp/a;

    sget-object v0, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    iput-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/lifecycle/t;->i:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Landroidx/lifecycle/t;->e:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Lcd/t0;->a(Ljava/lang/Object;)Lcd/s0;

    move-result-object p1

    iput-object p1, p0, Landroidx/lifecycle/t;->j:Lcd/s0;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/q;)V
    .registers 13

    const-string v0, "addObserver"

    invoke-virtual {p0, v0}, Landroidx/lifecycle/t;->e(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    sget-object v1, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne v0, v1, :cond_c

    goto :goto_e

    :cond_c
    sget-object v1, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    :goto_e
    new-instance v0, Landroidx/lifecycle/t$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v2, Landroidx/lifecycle/v;->a:Ljava/util/HashMap;

    instance-of v2, p1, Landroidx/lifecycle/p;

    instance-of v3, p1, Landroidx/lifecycle/d;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_2d

    if-eqz v3, :cond_2d

    new-instance v2, Landroidx/lifecycle/e;

    move-object v3, p1

    check-cast v3, Landroidx/lifecycle/d;

    move-object v8, p1

    check-cast v8, Landroidx/lifecycle/p;

    invoke-direct {v2, v3, v8}, Landroidx/lifecycle/e;-><init>(Landroidx/lifecycle/d;Landroidx/lifecycle/p;)V

    goto :goto_8a

    :cond_2d
    if-eqz v3, :cond_38

    new-instance v2, Landroidx/lifecycle/e;

    move-object v3, p1

    check-cast v3, Landroidx/lifecycle/d;

    invoke-direct {v2, v3, v5}, Landroidx/lifecycle/e;-><init>(Landroidx/lifecycle/d;Landroidx/lifecycle/p;)V

    goto :goto_8a

    :cond_38
    if-eqz v2, :cond_3e

    move-object v2, p1

    check-cast v2, Landroidx/lifecycle/p;

    goto :goto_8a

    :cond_3e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Landroidx/lifecycle/v;->b(Ljava/lang/Class;)I

    move-result v3

    if-ne v3, v4, :cond_85

    sget-object v3, Landroidx/lifecycle/v;->b:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v7, :cond_67

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Constructor;

    invoke-static {v2, p1}, Landroidx/lifecycle/v;->a(Ljava/lang/reflect/Constructor;Landroidx/lifecycle/q;)Landroidx/lifecycle/g;

    move-result-object v2

    new-instance v3, Landroidx/lifecycle/o0;

    invoke-direct {v3, v2}, Landroidx/lifecycle/o0;-><init>(Landroidx/lifecycle/g;)V

    move-object v2, v3

    goto :goto_8a

    :cond_67
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v8, v3, [Landroidx/lifecycle/g;

    const/4 v9, 0x0

    :goto_6e
    if-ge v9, v3, :cond_7f

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/reflect/Constructor;

    invoke-static {v10, p1}, Landroidx/lifecycle/v;->a(Ljava/lang/reflect/Constructor;Landroidx/lifecycle/q;)Landroidx/lifecycle/g;

    move-result-object v10

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_6e

    :cond_7f
    new-instance v2, Landroidx/lifecycle/c;

    invoke-direct {v2, v8}, Landroidx/lifecycle/c;-><init>([Landroidx/lifecycle/g;)V

    goto :goto_8a

    :cond_85
    new-instance v2, Landroidx/lifecycle/c0;

    invoke-direct {v2, p1}, Landroidx/lifecycle/c0;-><init>(Landroidx/lifecycle/q;)V

    :goto_8a
    iput-object v2, v0, Landroidx/lifecycle/t$a;->b:Landroidx/lifecycle/p;

    iput-object v1, v0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    invoke-virtual {v1, p1}, Lp/a;->a(Ljava/lang/Object;)Lp/b$c;

    move-result-object v2

    if-eqz v2, :cond_99

    iget-object v1, v2, Lp/b$c;->b:Ljava/lang/Object;

    goto :goto_b8

    :cond_99
    iget-object v2, v1, Lp/a;->e:Ljava/util/HashMap;

    new-instance v3, Lp/b$c;

    invoke-direct {v3, p1, v0}, Lp/b$c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget v8, v1, Lp/b;->d:I

    add-int/2addr v8, v7

    iput v8, v1, Lp/b;->d:I

    iget-object v8, v1, Lp/b;->b:Lp/b$c;

    if-nez v8, :cond_ae

    iput-object v3, v1, Lp/b;->a:Lp/b$c;

    iput-object v3, v1, Lp/b;->b:Lp/b$c;

    goto :goto_b4

    :cond_ae
    iput-object v3, v8, Lp/b$c;->c:Lp/b$c;

    iput-object v8, v3, Lp/b$c;->d:Lp/b$c;

    iput-object v3, v1, Lp/b;->b:Lp/b$c;

    :goto_b4
    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v5

    :goto_b8
    check-cast v1, Landroidx/lifecycle/t$a;

    if-eqz v1, :cond_bd

    goto :goto_c7

    :cond_bd
    iget-object v1, p0, Landroidx/lifecycle/t;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/r;

    if-nez v1, :cond_c8

    :goto_c7
    return-void

    :cond_c8
    iget v2, p0, Landroidx/lifecycle/t;->f:I

    if-nez v2, :cond_d0

    iget-boolean v2, p0, Landroidx/lifecycle/t;->g:Z

    if-eqz v2, :cond_d1

    :cond_d0
    const/4 v6, 0x1

    :cond_d1
    invoke-virtual {p0, p1}, Landroidx/lifecycle/t;->d(Landroidx/lifecycle/q;)Landroidx/lifecycle/k$b;

    move-result-object v2

    iget v3, p0, Landroidx/lifecycle/t;->f:I

    add-int/2addr v3, v7

    iput v3, p0, Landroidx/lifecycle/t;->f:I

    :goto_da
    iget-object v3, v0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v3, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-gez v2, :cond_137

    iget-object v2, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget-object v2, v2, Lp/a;->e:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_137

    iget-object v2, v0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v3, p0, Landroidx/lifecycle/t;->i:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Landroidx/lifecycle/k$a;->Companion:Landroidx/lifecycle/k$a$a;

    iget-object v8, v0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eq v2, v7, :cond_10d

    if-eq v2, v4, :cond_10a

    const/4 v8, 0x3

    if-eq v2, v8, :cond_107

    move-object v2, v5

    goto :goto_10f

    :cond_107
    sget-object v2, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    goto :goto_10f

    :cond_10a
    sget-object v2, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    goto :goto_10f

    :cond_10d
    sget-object v2, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    :goto_10f
    if-eqz v2, :cond_121

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/t$a;->a(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v7

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/t;->d(Landroidx/lifecycle/q;)Landroidx/lifecycle/k$b;

    move-result-object v2

    goto :goto_da

    :cond_121
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no event up from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_137
    if-nez v6, :cond_13c

    invoke-virtual {p0}, Landroidx/lifecycle/t;->h()V

    :cond_13c
    iget p1, p0, Landroidx/lifecycle/t;->f:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroidx/lifecycle/t;->f:I

    return-void
.end method

.method public final b()Landroidx/lifecycle/k$b;
    .registers 2

    iget-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    return-object v0
.end method

.method public final c(Landroidx/lifecycle/q;)V
    .registers 3

    const-string v0, "removeObserver"

    invoke-virtual {p0, v0}, Landroidx/lifecycle/t;->e(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/lifecycle/t;->c:Lp/a;

    invoke-virtual {v0, p1}, Lp/a;->b(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final d(Landroidx/lifecycle/q;)Landroidx/lifecycle/k$b;
    .registers 5

    iget-object v0, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget-object v0, v0, Lp/a;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lp/b$c;

    iget-object p1, p1, Lp/b$c;->d:Lp/b$c;

    goto :goto_15

    :cond_14
    move-object p1, v2

    :goto_15
    if-eqz p1, :cond_20

    iget-object p1, p1, Lp/b$c;->b:Ljava/lang/Object;

    check-cast p1, Landroidx/lifecycle/t$a;

    if-eqz p1, :cond_20

    iget-object p1, p1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    goto :goto_21

    :cond_20
    move-object p1, v2

    :goto_21
    iget-object v0, p0, Landroidx/lifecycle/t;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    const/4 v1, 0x1

    invoke-static {v1, v0}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroidx/lifecycle/k$b;

    :cond_31
    iget-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    if-eqz p1, :cond_3c

    invoke-virtual {p1, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-gez v1, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object p1, v0

    :goto_3d
    if-eqz v2, :cond_46

    invoke-virtual {v2, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-gez v0, :cond_46

    return-object v2

    :cond_46
    return-object p1
.end method

.method public final e(Ljava/lang/String;)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RestrictedApi"
        }
    .end annotation

    iget-boolean v0, p0, Landroidx/lifecycle/t;->b:Z

    if-eqz v0, :cond_2e

    invoke-static {}, Lo/b;->s()Lo/b;

    move-result-object v0

    iget-object v0, v0, Lo/b;->a:Lo/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_1c

    return-void

    :cond_1c
    const-string v0, "Method "

    const-string v1, " must be called on the main thread"

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    return-void
.end method

.method public final f(Landroidx/lifecycle/k$a;)V
    .registers 3

    const-string v0, "handleLifecycleEvent"

    invoke-virtual {p0, v0}, Landroidx/lifecycle/t;->e(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/k$a;->k()Landroidx/lifecycle/k$b;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/t;->g(Landroidx/lifecycle/k$b;)V

    return-void
.end method

.method public final g(Landroidx/lifecycle/k$b;)V
    .registers 5

    iget-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    if-ne v0, p1, :cond_5

    goto :goto_55

    :cond_5
    sget-object v1, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    sget-object v2, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne v0, v1, :cond_36

    if-eq p1, v2, :cond_e

    goto :goto_36

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "no event down from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " in component "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/lifecycle/t;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_36
    :goto_36
    iput-object p1, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    iget-boolean p1, p0, Landroidx/lifecycle/t;->g:Z

    const/4 v0, 0x1

    if-nez p1, :cond_56

    iget p1, p0, Landroidx/lifecycle/t;->f:I

    if-eqz p1, :cond_42

    goto :goto_56

    :cond_42
    iput-boolean v0, p0, Landroidx/lifecycle/t;->g:Z

    invoke-virtual {p0}, Landroidx/lifecycle/t;->h()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/lifecycle/t;->g:Z

    iget-object p1, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    if-ne p1, v2, :cond_55

    new-instance p1, Lp/a;

    invoke-direct {p1}, Lp/a;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    :cond_55
    :goto_55
    return-void

    :cond_56
    :goto_56
    iput-boolean v0, p0, Landroidx/lifecycle/t;->h:Z

    return-void
.end method

.method public final h()V
    .registers 12

    iget-object v0, p0, Landroidx/lifecycle/t;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/r;

    if-eqz v0, :cond_170

    :cond_a
    iget-object v1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget v2, v1, Lp/b;->d:I

    const/4 v3, 0x0

    if-nez v2, :cond_12

    goto :goto_28

    :cond_12
    iget-object v2, v1, Lp/b;->a:Lp/b$c;

    iget-object v2, v2, Lp/b$c;->b:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/t$a;

    iget-object v2, v2, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v1, v1, Lp/b;->b:Lp/b$c;

    iget-object v1, v1, Lp/b$c;->b:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/t$a;

    iget-object v1, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    if-ne v2, v1, :cond_32

    iget-object v4, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    if-ne v4, v1, :cond_32

    :goto_28
    iput-boolean v3, p0, Landroidx/lifecycle/t;->h:Z

    iget-object v0, p0, Landroidx/lifecycle/t;->j:Lcd/s0;

    iget-object v1, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Lcd/s0;->setValue(Ljava/lang/Object;)V

    return-void

    :cond_32
    iput-boolean v3, p0, Landroidx/lifecycle/t;->h:Z

    iget-object v1, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    iget-object v6, p0, Landroidx/lifecycle/t;->i:Ljava/util/ArrayList;

    if-gez v1, :cond_cf

    iget-object v1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    new-instance v7, Lp/b$b;

    iget-object v8, v1, Lp/b;->b:Lp/b$c;

    iget-object v9, v1, Lp/b;->a:Lp/b$c;

    invoke-direct {v7, v8, v9}, Lp/b$e;-><init>(Lp/b$c;Lp/b$c;)V

    iget-object v1, v1, Lp/b;->c:Ljava/util/WeakHashMap;

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v7, v8}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_54
    invoke-virtual {v7}, Lp/b$e;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cf

    iget-boolean v1, p0, Landroidx/lifecycle/t;->h:Z

    if-nez v1, :cond_cf

    invoke-virtual {v7}, Lp/b$e;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/lifecycle/q;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/t$a;

    :goto_70
    iget-object v9, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v10, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v9, v10}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v9

    if-lez v9, :cond_54

    iget-boolean v9, p0, Landroidx/lifecycle/t;->h:Z

    if-nez v9, :cond_54

    iget-object v9, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget-object v9, v9, Lp/a;->e:Ljava/util/HashMap;

    invoke-virtual {v9, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_54

    sget-object v9, Landroidx/lifecycle/k$a;->Companion:Landroidx/lifecycle/k$a$a;

    iget-object v10, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    if-eq v9, v4, :cond_a2

    if-eq v9, v3, :cond_9f

    const/4 v10, 0x4

    if-eq v9, v10, :cond_9c

    move-object v9, v2

    goto :goto_a4

    :cond_9c
    sget-object v9, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    goto :goto_a4

    :cond_9f
    sget-object v9, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    goto :goto_a4

    :cond_a2
    sget-object v9, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    :goto_a4
    if-eqz v9, :cond_b9

    invoke-virtual {v9}, Landroidx/lifecycle/k$a;->k()Landroidx/lifecycle/k$b;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v0, v9}, Landroidx/lifecycle/t$a;->a(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_70

    :cond_b9
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "no event down from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_cf
    iget-object v1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget-object v1, v1, Lp/b;->b:Lp/b$c;

    iget-boolean v7, p0, Landroidx/lifecycle/t;->h:Z

    if-nez v7, :cond_a

    if-eqz v1, :cond_a

    iget-object v7, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    iget-object v1, v1, Lp/b$c;->b:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/t$a;

    iget-object v1, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v7, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-lez v1, :cond_a

    iget-object v1, p0, Landroidx/lifecycle/t;->c:Lp/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lp/b$d;

    invoke-direct {v7, v1}, Lp/b$d;-><init>(Lp/b;)V

    iget-object v1, v1, Lp/b;->c:Ljava/util/WeakHashMap;

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v7, v8}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f8
    invoke-virtual {v7}, Lp/b$d;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-boolean v1, p0, Landroidx/lifecycle/t;->h:Z

    if-nez v1, :cond_a

    invoke-virtual {v7}, Lp/b$d;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/lifecycle/q;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/t$a;

    :goto_114
    iget-object v9, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v10, p0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v9, v10}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v9

    if-gez v9, :cond_f8

    iget-boolean v9, p0, Landroidx/lifecycle/t;->h:Z

    if-nez v9, :cond_f8

    iget-object v9, p0, Landroidx/lifecycle/t;->c:Lp/a;

    iget-object v9, v9, Lp/a;->e:Ljava/util/HashMap;

    invoke-virtual {v9, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f8

    iget-object v9, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v9, Landroidx/lifecycle/k$a;->Companion:Landroidx/lifecycle/k$a$a;

    iget-object v10, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    if-eq v9, v5, :cond_14a

    if-eq v9, v4, :cond_147

    if-eq v9, v3, :cond_144

    move-object v9, v2

    goto :goto_14c

    :cond_144
    sget-object v9, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    goto :goto_14c

    :cond_147
    sget-object v9, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    goto :goto_14c

    :cond_14a
    sget-object v9, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    :goto_14c
    if-eqz v9, :cond_15a

    invoke-virtual {v1, v0, v9}, Landroidx/lifecycle/t$a;->a(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v5

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_114

    :cond_15a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "no event up from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_170
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class androidx.lifecycle.t.a (androidx.lifecycle.t$a)
.class public final Landroidx/lifecycle/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroidx/lifecycle/k$b;

.field public b:Landroidx/lifecycle/p;


# virtual methods
.method public final a(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 6

    invoke-virtual {p2}, Landroidx/lifecycle/k$a;->k()Landroidx/lifecycle/k$b;

    move-result-object v0

    iget-object v1, p0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-gez v2, :cond_d

    move-object v1, v0

    :cond_d
    iput-object v1, p0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    iget-object v1, p0, Landroidx/lifecycle/t$a;->b:Landroidx/lifecycle/p;

    invoke-interface {v1, p1, p2}, Landroidx/lifecycle/p;->onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V

    iput-object v0, p0, Landroidx/lifecycle/t$a;->a:Landroidx/lifecycle/k$b;

    return-void
.end method
