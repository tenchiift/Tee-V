###### Class ah.o3 (ah.o3)
.class public final Lah/o3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lch/n;

.field public final synthetic b:Log/a0$a;


# direct methods
.method public constructor <init>(Lch/n;Log/a0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/o3;->a:Lch/n;

    iput-object p2, p0, Lah/o3;->b:Log/a0$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lah/o3;->a:Lch/n;

    iget-object v1, p0, Lah/o3;->b:Log/a0$a;

    invoke-virtual {v0, v1}, Lch/n;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
