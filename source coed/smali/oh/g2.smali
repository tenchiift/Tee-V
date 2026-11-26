###### Class oh.g2 (oh.g2)
.class public final Loh/g2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Loh/p1;

.field public final synthetic b:Z


# direct methods
.method public constructor <init>(Loh/p1;ZZZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/g2;->a:Loh/p1;

    iput-boolean p4, p0, Loh/g2;->b:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/g2;->a:Loh/p1;

    iget-boolean v1, p0, Loh/g2;->b:Z

    invoke-static {v0, v1}, Loh/p1;->T(Loh/p1;Z)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
