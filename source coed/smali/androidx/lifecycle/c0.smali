###### Class androidx.lifecycle.c0 (androidx.lifecycle.c0)
.class public final Landroidx/lifecycle/c0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Landroidx/lifecycle/b$a;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/q;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/c0;->a:Ljava/lang/Object;

    sget-object v0, Landroidx/lifecycle/b;->c:Landroidx/lifecycle/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v1, v0, Landroidx/lifecycle/b;->a:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/b$a;

    if-eqz v1, :cond_16

    goto :goto_1b

    :cond_16
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroidx/lifecycle/b;->a(Ljava/lang/Class;[Ljava/lang/reflect/Method;)Landroidx/lifecycle/b$a;

    move-result-object v1

    :goto_1b
    iput-object v1, p0, Landroidx/lifecycle/c0;->b:Landroidx/lifecycle/b$a;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 6

    iget-object v0, p0, Landroidx/lifecycle/c0;->b:Landroidx/lifecycle/b$a;

    iget-object v0, v0, Landroidx/lifecycle/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    iget-object v2, p0, Landroidx/lifecycle/c0;->a:Ljava/lang/Object;

    invoke-static {v1, p1, p2, v2}, Landroidx/lifecycle/b$a;->a(Ljava/util/List;Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;Ljava/lang/Object;)V

    sget-object v1, Landroidx/lifecycle/k$a;->ON_ANY:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0, p1, p2, v2}, Landroidx/lifecycle/b$a;->a(Ljava/util/List;Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;Ljava/lang/Object;)V

    return-void
.end method
