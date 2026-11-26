###### Class tg.h (tg.h)
.class public abstract Ltg/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public c:Landroid/view/SurfaceView;

.field public d:Landroid/widget/VideoView;

.field public e:Z

.field public f:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+",
            "Lcc/o<",
            "Ljava/lang/String;",
            "Lng/e;",
            "+",
            "Lfg/c;",
            ">;>;"
        }
    .end annotation
.end field

.field public g:Lsh/j2;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/h;->a:Landroid/content/Context;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ltg/h;->e:Z

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

.method public abstract c()Ljava/lang/Integer;
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public abstract f()V
.end method

.method public abstract g()Lcc/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/o<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end method

.method public final h(Z)V
    .registers 3

    new-instance v0, Ltg/g;

    invoke-direct {v0, p0, p1}, Ltg/g;-><init>(Ltg/h;Z)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public abstract i(Ljava/lang/String;Lng/e;)V
.end method

.method public abstract j()V
.end method

.method public k()Z
    .registers 2

    instance-of v0, p0, Ltg/a;

    return v0
.end method

.method public abstract l()V
.end method

.method public abstract m(F)V
.end method

###### Class tg.h.a (tg.h$a)
.class public final Ltg/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/content/Context;)Ltg/b;
    .registers 3

    new-instance v0, Ltg/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ltg/b;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

###### Class tg.h.b (tg.h$b)
.class public final Ltg/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ltg/h;

.field public final synthetic c:Lcc/o;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ltg/h;Lcc/o;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/h$b;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ltg/h$b;->b:Ltg/h;

    iput-object p3, p0, Ltg/h$b;->c:Lcc/o;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Ltg/h$b;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_2a

    :cond_16
    iget-object v0, p0, Ltg/h$b;->b:Ltg/h;

    iget-object v1, p0, Ltg/h$b;->c:Lcc/o;

    iget-object v2, v1, Lcc/o;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lcc/o;->b:Ljava/lang/Object;

    check-cast v3, Lng/e;

    iget-object v1, v1, Lcc/o;->c:Ljava/lang/Object;

    check-cast v1, Lfg/c;

    invoke-virtual {v0, v2, v3}, Ltg/h;->i(Ljava/lang/String;Lng/e;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_29} :catch_14

    return-void

    :goto_2a
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class tg.g (tg.g)
.class public final synthetic Ltg/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ltg/h;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Ltg/h;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/g;->a:Ltg/h;

    iput-boolean p2, p0, Ltg/g;->b:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Ltg/g;->a:Ltg/h;

    iget-object v1, v0, Ltg/h;->f:Lpc/a;

    if-eqz v1, :cond_56

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/o;

    if-nez v1, :cond_f

    goto :goto_56

    :cond_f
    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-boolean v2, p0, Ltg/g;->b:Z

    if-eqz v2, :cond_20

    const/16 v2, 0x1f4

    :goto_17
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    goto :goto_22

    :cond_20
    const/4 v2, -0x1

    goto :goto_17

    :goto_22
    iget-object v4, v0, Ltg/h;->c:Landroid/view/SurfaceView;

    if-nez v4, :cond_28

    iget-object v4, v0, Ltg/h;->d:Landroid/widget/VideoView;

    :cond_28
    if-eqz v4, :cond_30

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_31

    :cond_30
    const/4 v5, 0x0

    :goto_31
    new-instance v4, Ltg/h$b;

    invoke-direct {v4, v5, v0, v1}, Ltg/h$b;-><init>(Ljava/lang/ref/WeakReference;Ltg/h;Lcc/o;)V

    const-wide/16 v0, 0x0

    cmp-long v5, v2, v0

    if-gtz v5, :cond_48

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_53

    :cond_48
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_53
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_56
    :goto_56
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
