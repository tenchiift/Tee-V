###### Class oh.g4 (oh.g4)
.class public final Loh/g4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Loh/d4;

.field public final synthetic b:Ljh/j;


# direct methods
.method public constructor <init>(Loh/d4;Ljh/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/g4;->a:Loh/d4;

    iput-object p2, p0, Loh/g4;->b:Ljh/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/g4;->a:Loh/d4;

    iget-object v1, p0, Loh/g4;->b:Ljh/j;

    invoke-virtual {v0, v1}, Loh/d4;->Y(Ljh/j;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
