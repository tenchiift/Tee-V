###### Class ah.i3 (ah.i3)
.class public final Lah/i3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/i3;->a:Ldg/a;

    iput-object p1, p0, Lah/i3;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/i3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-boolean v0, Lah/b3;->c:Z

    if-eqz v0, :cond_aa

    iget-object v0, p0, Lah/i3;->a:Ldg/a;

    iget-boolean v1, v0, Ldg/a;->f:Z

    if-eqz v1, :cond_e

    goto/16 :goto_aa

    :cond_e
    sget-object v1, Lah/b3;->b:Ldg/a;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_41

    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ldg/a;

    iget-boolean v5, v5, Ldg/a;->f:Z

    if-eqz v5, :cond_1e

    goto :goto_31

    :cond_30
    move-object v4, v3

    :goto_31
    check-cast v4, Ldg/a;

    if-nez v4, :cond_3f

    new-instance v4, Ldg/a;

    const-string v1, "default"

    const/16 v5, 0x18

    const/4 v6, 0x1

    invoke-direct {v4, v1, v2, v5, v6}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    :cond_3f
    sput-object v4, Lah/b3;->b:Ldg/a;

    :cond_41
    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v1, Lcg/l;->n:Lcg/l;

    new-instance v4, Lcg/w;

    new-instance v5, Lcg/u;

    sget-object v6, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v6}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v5, v6}, Lcg/u;-><init>(Ljava/util/List;)V

    const/4 v6, 0x7

    invoke-direct {v4, v3, v3, v5, v6}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v4}, Lcg/l;->a(Lcg/w;)V

    sget-object v1, Lcg/k;->a:Landroid/content/Context;

    iget v0, v0, Ldg/a;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcg/l;->z:Ljc/a;

    new-instance v4, Ldc/r;

    invoke-direct {v4, v1}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v1, Lcg/f;

    invoke-direct {v1, v2}, Lcg/f;-><init>(I)V

    invoke-static {v4, v1}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v1

    new-instance v4, Lwc/f$a;

    invoke-direct {v4, v1}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_79
    invoke-virtual {v4}, Lwc/f$a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-virtual {v4}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcg/l;

    invoke-static {v1, v0}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    goto :goto_79

    :cond_89
    sget-object v1, Lcg/z;->m:Lag/z;

    new-instance v1, Lcg/g;

    invoke-direct {v1, v2}, Lcg/g;-><init>(I)V

    invoke-static {v1}, Lcg/z$a;->a(Lpc/l;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_aa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/z;

    invoke-static {v2, v3, v0}, Lcg/k;->k(Lcg/z;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9a

    :cond_aa
    :goto_aa
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/i3;->b:Landroid/app/Activity;

    iget-object v1, p0, Lah/i3;->c:Lpc/a;

    invoke-static {v0, v1}, Lah/b3;->h(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
