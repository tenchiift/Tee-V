###### Class oh.h1 (oh.h1)
.class public final Loh/h1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Loh/i1;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lhh/v$b;


# direct methods
.method public constructor <init>(Loh/i1;Ljava/util/ArrayList;Lhh/v$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h1;->a:Loh/i1;

    iput-object p2, p0, Loh/h1;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Loh/h1;->c:Lhh/v$b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Loh/h1;->a:Loh/i1;

    iget-object v2, p0, Loh/h1;->b:Ljava/util/ArrayList;

    iget-object v3, p0, Loh/h1;->c:Lhh/v$b;

    invoke-virtual {v1, v2, v3, v0}, Loh/i1;->a(Ljava/util/ArrayList;Lhh/v$b;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
