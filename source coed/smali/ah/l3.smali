###### Class ah.l3 (ah.l3)
.class public final Lah/l3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public constructor <init>(Ldg/a;Landroidx/fragment/app/FragmentActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/l3;->a:Ldg/a;

    iput-object p2, p0, Lah/l3;->b:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/l3;->a:Ldg/a;

    new-instance v1, Lah/j3;

    iget-object v2, p0, Lah/l3;->b:Landroidx/fragment/app/FragmentActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lah/j3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/b3;->i(Ldg/a;Lpc/a;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
