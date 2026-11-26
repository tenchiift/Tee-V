###### Class nh.g (nh.g)
.class public final Lnh/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lnh/h;

.field public final synthetic b:Lnh/u;


# direct methods
.method public constructor <init>(Lnh/h;Lnh/u;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/g;->a:Lnh/h;

    iput-object p2, p0, Lnh/g;->b:Lnh/u;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lnh/g;->a:Lnh/h;

    iget-object v1, v0, Lnh/h;->a:Lfg/c;

    iget-object v2, p0, Lnh/g;->b:Lnh/u;

    invoke-static {v0, v1, v2}, Lnh/h$a;->a(Lnh/h;Lfg/c;Lnh/u;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
