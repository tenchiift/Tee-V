###### Class jg.k0 (jg.k0)
.class public final Ljg/k0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:J


# direct methods
.method public constructor <init>(Log/i0;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/k0;->a:Log/i0;

    iput-wide p2, p0, Ljg/k0;->b:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ljg/k0;->a:Log/i0;

    iget-wide v1, p0, Ljg/k0;->b:J

    invoke-virtual {v0, v1, v2}, Log/i0;->C(J)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
