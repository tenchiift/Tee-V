###### Class q0.m (q0.m)
.class public final Lq0/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lq0/f;

.field public b:Lq0/g;

.field public c:Landroid/os/Handler;


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lq0/m;->a:Lq0/f;

    invoke-virtual {v0}, Lq0/f;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_8

    :catch_7
    const/4 v0, 0x0

    :goto_8
    iget-object v1, p0, Lq0/m;->b:Lq0/g;

    iget-object v2, p0, Lq0/m;->c:Landroid/os/Handler;

    new-instance v3, Lq0/m$a;

    invoke-direct {v3, v1, v0}, Lq0/m$a;-><init>(Lq0/g;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class q0.m.a (q0.m$a)
.class public final Lq0/m$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lq0/g;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lq0/g;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/m$a;->a:Lq0/g;

    iput-object p2, p0, Lq0/m$a;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lq0/m$a;->a:Lq0/g;

    iget-object v1, p0, Lq0/m$a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lq0/g;->accept(Ljava/lang/Object;)V

    return-void
.end method
