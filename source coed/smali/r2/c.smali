###### Class r2.c (r2.c)
.class public abstract Lr2/c;
.super Lr2/d;


# instance fields
.field public final g:Lr2/c$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "BrdcstRcvrCnstrntTrckr"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lw2/a;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lr2/d;-><init>(Landroid/content/Context;Lw2/a;)V

    new-instance p1, Lr2/c$a;

    invoke-direct {p1, p0}, Lr2/c$a;-><init>(Lr2/c;)V

    iput-object p1, p0, Lr2/c;->g:Lr2/c$a;

    return-void
.end method


# virtual methods
.method public final d()V
    .registers 4

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ": registering receiver"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lr2/c;->g:Lr2/c$a;

    invoke-virtual {p0}, Lr2/c;->f()Landroid/content/IntentFilter;

    move-result-object v1

    iget-object v2, p0, Lr2/d;->b:Landroid/content/Context;

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public final e()V
    .registers 4

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ": unregistering receiver"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lr2/d;->b:Landroid/content/Context;

    iget-object v1, p0, Lr2/c;->g:Lr2/c$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public abstract f()Landroid/content/IntentFilter;
.end method

.method public abstract g(Landroid/content/Intent;)V
.end method

###### Class r2.c.a (r2.c$a)
.class public final Lr2/c$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lr2/c;


# direct methods
.method public constructor <init>(Lr2/c;)V
    .registers 2

    iput-object p1, p0, Lr2/c$a;->a:Lr2/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    if-eqz p2, :cond_7

    iget-object p1, p0, Lr2/c$a;->a:Lr2/c;

    invoke-virtual {p1, p2}, Lr2/c;->g(Landroid/content/Intent;)V

    :cond_7
    return-void
.end method
