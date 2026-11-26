###### Class ah.d1 (ah.d1)
.class public final Lah/d1;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lah/d1$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static a(Lah/d1$a;)V
    .registers 2

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static b(Lpc/l;)V
    .registers 6

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/d1$a;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/b1;

    const/4 v4, 0x0

    invoke-direct {v3, v4, p0, v1}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_6

    :cond_1e
    return-void
.end method

.method public static c(Lng/e;Lng/h;Ljava/lang/Long;)V
    .registers 8

    if-eqz p1, :cond_22

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/x0;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1, p2}, Lah/x0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    invoke-virtual {p1}, Lng/h;->A()Lfg/c;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-static {v3, v0, v3, v1, v2}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    :cond_22
    if-eqz p1, :cond_41

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/d1$a;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/y0;

    invoke-direct {v3, v1, p0, p1, p2}, Lah/y0;-><init>(Lah/d1$a;Lng/e;Lng/h;Ljava/lang/Long;)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_2a

    :cond_41
    return-void
.end method

.method public static d(Lng/e;Lng/c;Lng/h;)V
    .registers 11

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, v0, Lah/i0;->c:Ljava/util/List;

    invoke-static {v1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lng/e;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7c

    invoke-virtual {p0}, Lng/e;->r()Z

    move-result v1

    if-eqz v1, :cond_27

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_7c

    :cond_27
    iget-object v1, v0, Lah/i0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_34
    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    iget-object v5, p0, Lng/e;->a:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_34

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_34

    :cond_4d
    const/16 v1, 0x14

    invoke-static {v2, v1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v1, 0x0

    iget-object v3, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-object v2, v0, Lah/i0;->c:Ljava/util/List;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ","

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "119"

    invoke-static {v0, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7c
    :goto_7c
    const/4 v0, 0x0

    if-nez p2, :cond_89

    new-instance v1, Lcc/j;

    invoke-direct {v1, p0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x6

    invoke-static {v1, v0, v0, p1}, Lah/k5;->c(Lcc/j;Lcc/o;Ljh/j;I)V

    goto :goto_96

    :cond_89
    new-instance v1, Lcc/o;

    invoke-virtual {p2}, Lng/h;->A()Lfg/c;

    move-result-object v2

    invoke-direct {v1, p0, p1, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x5

    invoke-static {v0, v1, v0, p1}, Lah/k5;->c(Lcc/j;Lcc/o;Ljh/j;I)V

    :goto_96
    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/d1$a;

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/z0;

    invoke-direct {v2, v0, p0, p2}, Lah/z0;-><init>(Lah/d1$a;Lng/e;Lng/h;)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_9c

    :cond_b3
    return-void
.end method

.method public static e(ILng/c;Lng/e;)V
    .registers 3

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_6

    iget-object p1, p2, Lng/e;->f:Lng/c;

    :cond_6
    const/4 p0, 0x0

    invoke-static {p2, p1, p0}, Lah/d1;->d(Lng/e;Lng/c;Lng/h;)V

    return-void
.end method

.method public static f(Lng/e;)V
    .registers 5

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/d1$a;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/a1;

    invoke-direct {v3, v1, p0}, Lah/a1;-><init>(Lah/d1$a;Lng/e;)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_6

    :cond_1d
    return-void
.end method

###### Class ah.d1.a (ah.d1$a)
.class public interface abstract Lah/d1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b(Landroid/app/Activity;)V
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public abstract f()V
.end method

.method public abstract g()V
.end method

.method public abstract h()V
.end method

.method public abstract i()V
.end method

.method public abstract j()V
.end method

.method public abstract k(Lng/h;)V
.end method

.method public abstract l(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract m()V
.end method

.method public abstract n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
.end method

.method public abstract o()V
.end method

.method public abstract p()V
.end method
