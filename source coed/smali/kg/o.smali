###### Class kg.o (kg.o)
.class public final Lkg/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lhh/o;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lhh/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/o;->a:Landroid/app/Activity;

    iput-object p2, p0, Lkg/o;->b:Lhh/o;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    :try_start_0
    new-instance v0, Lkotlin/jvm/internal/y;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lsh/b3;

    const-string v2, "EPG"

    new-instance v3, Lkg/p;

    iget-object v4, p0, Lkg/o;->b:Lhh/o;

    const/4 v5, 0x0

    invoke-direct {v3, v5, v0, v4}, Lkg/p;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    invoke-direct {v1, v2, v3}, Lsh/b3;-><init>(Ljava/lang/String;Lpc/a;)V

    iget-object v0, p0, Lkg/o;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/b3;->a(Landroid/app/Activity;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
