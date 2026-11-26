###### Class fa.g (fa.g)
.class public final Lfa/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lea/d;

.field public final synthetic b:Lw9/a;


# direct methods
.method public constructor <init>(Lea/d;Lw9/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfa/g;->a:Lea/d;

    iput-object p2, p0, Lfa/g;->b:Lw9/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lfa/g;->a:Lea/d;

    :try_start_2
    iget-object v1, p0, Lfa/g;->b:Lw9/a;

    invoke-virtual {v1}, Lw9/a;->call()Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lea/d;->b(Ljava/lang/Object;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v1

    invoke-virtual {v0, v1}, Lea/d;->a(Ljava/lang/Exception;)V

    return-void
.end method
