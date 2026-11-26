###### Class nh.t (nh.t)
.class public final Lnh/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Z


# direct methods
.method public constructor <init>(Lng/e;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/t;->a:Lng/e;

    iput-object p2, p0, Lnh/t;->b:Ljava/lang/String;

    iput-object p3, p0, Lnh/t;->c:Landroid/app/Activity;

    iput-object p4, p0, Lnh/t;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lnh/t;->e:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lnh/t;->a:Lng/e;

    const-string v1, "ext"

    invoke-virtual {v0, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_14

    iget-object v1, p0, Lnh/t;->c:Landroid/app/Activity;

    iget-object v2, p0, Lnh/t;->b:Ljava/lang/String;

    if-eqz v0, :cond_16

    if-eqz v2, :cond_16

    :try_start_10
    invoke-static {v2, v0, v1}, Lfh/b;->b(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void

    :catch_14
    move-exception v0

    goto :goto_2d

    :cond_16
    new-instance v0, Log/l$i;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Log/l$i;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v0, v2}, Log/l$i;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lnh/t;->d:Ljava/lang/String;

    iput-object v1, v0, Log/l$i;->d:Ljava/lang/String;

    sget-object v1, Log/l;->a:Lcc/n;

    iget-boolean v1, p0, Lnh/t;->e:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Log/l;->a(Log/l$i;I)Z
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_2c} :catch_14

    return-void

    :goto_2d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
