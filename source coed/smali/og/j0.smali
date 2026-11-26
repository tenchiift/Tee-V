###### Class og.j0 (og.j0)
.class public final Log/j0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/i0$a$e;

.field public final synthetic b:Lkotlin/jvm/internal/a0;


# direct methods
.method public constructor <init>(Log/i0$a$e;Lkotlin/jvm/internal/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/j0;->a:Log/i0$a$e;

    iput-object p2, p0, Log/j0;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Log/j0;->a:Log/i0$a$e;

    iget-object v2, p0, Log/j0;->b:Lkotlin/jvm/internal/a0;

    iget-object v2, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v2, :cond_b

    move-object v2, v0

    goto :goto_d

    :cond_b
    check-cast v2, Log/i0;

    :goto_d
    invoke-virtual {v1, v2}, Log/i0$a$e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
