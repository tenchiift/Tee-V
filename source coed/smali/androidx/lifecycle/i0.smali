###### Class androidx.lifecycle.i0 (androidx.lifecycle.i0)
.class public final Landroidx/lifecycle/i0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/lifecycle/i0$b;

.field public static final b:Landroidx/lifecycle/i0$c;

.field public static final c:Landroidx/lifecycle/i0$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/lifecycle/i0$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/lifecycle/i0;->a:Landroidx/lifecycle/i0$b;

    new-instance v0, Landroidx/lifecycle/i0$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/lifecycle/i0;->b:Landroidx/lifecycle/i0$c;

    new-instance v0, Landroidx/lifecycle/i0$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/lifecycle/i0;->c:Landroidx/lifecycle/i0$a;

    return-void
.end method

.method public static final a(Lm1/b;)Landroidx/lifecycle/f0;
    .registers 8

    iget-object p0, p0, Lm1/a;->a:Ljava/util/LinkedHashMap;

    sget-object v0, Landroidx/lifecycle/i0;->a:Landroidx/lifecycle/i0$b;

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly1/e;

    if-eqz v0, :cond_8f

    sget-object v1, Landroidx/lifecycle/i0;->b:Landroidx/lifecycle/i0$c;

    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/x0;

    if-eqz v1, :cond_87

    sget-object v2, Landroidx/lifecycle/i0;->c:Landroidx/lifecycle/i0$a;

    invoke-virtual {p0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    sget-object v3, Landroidx/lifecycle/t0;->a:Landroidx/lifecycle/t0;

    invoke-virtual {p0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_7f

    invoke-interface {v0}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v0

    invoke-virtual {v0}, Ly1/c;->b()Ly1/c$b;

    move-result-object v0

    instance-of v3, v0, Landroidx/lifecycle/j0;

    const/4 v4, 0x0

    if-eqz v3, :cond_38

    check-cast v0, Landroidx/lifecycle/j0;

    goto :goto_39

    :cond_38
    move-object v0, v4

    :goto_39
    if-eqz v0, :cond_77

    invoke-static {v1}, Landroidx/lifecycle/i0;->c(Landroidx/lifecycle/x0;)Landroidx/lifecycle/k0;

    move-result-object v1

    iget-object v3, v1, Landroidx/lifecycle/k0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/f0;

    if-nez v3, :cond_76

    sget-object v3, Landroidx/lifecycle/f0;->f:[Ljava/lang/Class;

    invoke-virtual {v0}, Landroidx/lifecycle/j0;->b()V

    iget-object v3, v0, Landroidx/lifecycle/j0;->c:Landroid/os/Bundle;

    if-eqz v3, :cond_57

    invoke-virtual {v3, p0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    goto :goto_58

    :cond_57
    move-object v3, v4

    :goto_58
    iget-object v5, v0, Landroidx/lifecycle/j0;->c:Landroid/os/Bundle;

    if-eqz v5, :cond_5f

    invoke-virtual {v5, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_5f
    iget-object v5, v0, Landroidx/lifecycle/j0;->c:Landroid/os/Bundle;

    if-eqz v5, :cond_6c

    invoke-virtual {v5}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_6c

    iput-object v4, v0, Landroidx/lifecycle/j0;->c:Landroid/os/Bundle;

    :cond_6c
    invoke-static {v3, v2}, Landroidx/lifecycle/f0$a;->a(Landroid/os/Bundle;Landroid/os/Bundle;)Landroidx/lifecycle/f0;

    move-result-object v0

    iget-object v1, v1, Landroidx/lifecycle/k0;->d:Ljava/util/LinkedHashMap;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_76
    return-object v3

    :cond_77
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "enableSavedStateHandles() wasn\'t called prior to createSavedStateHandle() call"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `VIEW_MODEL_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_87
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `VIEW_MODEL_STORE_OWNER_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `SAVED_STATE_REGISTRY_OWNER_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final b(Ly1/e;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ly1/e;",
            ":",
            "Landroidx/lifecycle/x0;",
            ">(TT;)V"
        }
    .end annotation

    invoke-interface {p0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    if-eq v0, v1, :cond_19

    sget-object v1, Landroidx/lifecycle/k$b;->c:Landroidx/lifecycle/k$b;

    if-ne v0, v1, :cond_11

    goto :goto_19

    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_19
    :goto_19
    invoke-interface {p0}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v0

    invoke-virtual {v0}, Ly1/c;->b()Ly1/c$b;

    move-result-object v0

    if-nez v0, :cond_44

    new-instance v0, Landroidx/lifecycle/j0;

    invoke-interface {p0}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/x0;

    invoke-direct {v0, v1, v2}, Landroidx/lifecycle/j0;-><init>(Ly1/c;Landroidx/lifecycle/x0;)V

    invoke-interface {p0}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v1

    const-string v2, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    invoke-virtual {v1, v2, v0}, Ly1/c;->c(Ljava/lang/String;Ly1/c$b;)V

    invoke-interface {p0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p0

    new-instance v1, Landroidx/lifecycle/g0;

    invoke-direct {v1, v0}, Landroidx/lifecycle/g0;-><init>(Landroidx/lifecycle/j0;)V

    invoke-virtual {p0, v1}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    :cond_44
    return-void
.end method

.method public static final c(Landroidx/lifecycle/x0;)Landroidx/lifecycle/k0;
    .registers 7

    new-instance v0, Landroidx/lifecycle/i0$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p0}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v1

    instance-of v2, p0, Landroidx/lifecycle/h;

    if-eqz v2, :cond_14

    check-cast p0, Landroidx/lifecycle/h;

    invoke-interface {p0}, Landroidx/lifecycle/h;->getDefaultViewModelCreationExtras()Lm1/a;

    move-result-object p0

    goto :goto_16

    :cond_14
    sget-object p0, Lm1/a$a;->b:Lm1/a$a;

    :goto_16
    iget-object v2, v1, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    const-string v3, "androidx.lifecycle.internal.SavedStateHandlesVM"

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/p0;

    const-class v4, Landroidx/lifecycle/k0;

    invoke-virtual {v4, v2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    goto :goto_4b

    :cond_29
    new-instance v2, Lm1/b;

    invoke-direct {v2, p0}, Lm1/b;-><init>(Lm1/a;)V

    sget-object p0, Landroidx/lifecycle/t0;->a:Landroidx/lifecycle/t0;

    invoke-virtual {v2, p0, v3}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :try_start_33
    invoke-interface {v0, v4, v2}, Landroidx/lifecycle/s0;->a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;

    move-result-object p0
    :try_end_37
    .catch Ljava/lang/AbstractMethodError; {:try_start_33 .. :try_end_37} :catch_39

    :goto_37
    move-object v2, p0

    goto :goto_3e

    :catch_39
    invoke-interface {v0, v4}, Landroidx/lifecycle/s0;->b(Ljava/lang/Class;)Landroidx/lifecycle/p0;

    move-result-object p0

    goto :goto_37

    :goto_3e
    iget-object p0, v1, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/p0;

    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Landroidx/lifecycle/p0;->b()V

    :cond_4b
    :goto_4b
    check-cast v2, Landroidx/lifecycle/k0;

    return-object v2
.end method

###### Class androidx.lifecycle.i0.a (androidx.lifecycle.i0$a)
.class public final Landroidx/lifecycle/i0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lm1/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lm1/a$b<",
        "Landroid/os/Bundle;",
        ">;"
    }
.end annotation

###### Class androidx.lifecycle.i0.b (androidx.lifecycle.i0$b)
.class public final Landroidx/lifecycle/i0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lm1/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lm1/a$b<",
        "Ly1/e;",
        ">;"
    }
.end annotation

###### Class androidx.lifecycle.i0.c (androidx.lifecycle.i0$c)
.class public final Landroidx/lifecycle/i0$c;
.super Ljava/lang/Object;

# interfaces
.implements Lm1/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lm1/a$b<",
        "Landroidx/lifecycle/x0;",
        ">;"
    }
.end annotation

###### Class androidx.lifecycle.i0.d (androidx.lifecycle.i0$d)
.class public final Landroidx/lifecycle/i0$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/s0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;
    .registers 3

    new-instance p1, Landroidx/lifecycle/k0;

    invoke-direct {p1}, Landroidx/lifecycle/k0;-><init>()V

    return-object p1
.end method

.method public final b(Ljava/lang/Class;)Landroidx/lifecycle/p0;
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Factory.create(String) is unsupported.  This Factory requires `CreationExtras` to be passed into `create` method."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
