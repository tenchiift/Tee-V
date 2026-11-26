###### Class c5.b (c5.b)
.class public final Lc5/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lc5/b$a;

.field public c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lc5/b;->a:Landroid/content/Context;

    new-instance p1, Lc5/b$a;

    invoke-direct {p1, p0, p2, p3}, Lc5/b$a;-><init>(Lc5/b;Landroid/os/Handler;Lc5/n1$b;)V

    iput-object p1, p0, Lc5/b;->b:Lc5/b$a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-boolean v0, p0, Lc5/b;->c:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lc5/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lc5/b;->b:Lc5/b$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/b;->c:Z

    :cond_e
    return-void
.end method

###### Class c5.b.a (c5.b$a)
.class public final Lc5/b$a;
.super Landroid/content/BroadcastReceiver;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Lc5/n1$b;

.field public final b:Landroid/os/Handler;

.field public final synthetic c:Lc5/b;


# direct methods
.method public constructor <init>(Lc5/b;Landroid/os/Handler;Lc5/n1$b;)V
    .registers 4

    iput-object p1, p0, Lc5/b$a;->c:Lc5/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p2, p0, Lc5/b$a;->b:Landroid/os/Handler;

    iput-object p3, p0, Lc5/b$a;->a:Lc5/n1$b;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    const-string p1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lc5/b$a;->b:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_11
    return-void
.end method

.method public final run()V
    .registers 5

    iget-object v0, p0, Lc5/b$a;->c:Lc5/b;

    iget-boolean v0, v0, Lc5/b;->c:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lc5/b$a;->a:Lc5/n1$b;

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    const/4 v1, -0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lc5/n1;->h0(IIZ)V

    :cond_10
    return-void
.end method
