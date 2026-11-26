###### Class oh.k1 (oh.k1)
.class public final Loh/k1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lng/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Lng/e;Lng/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k1;->a:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Loh/k1;->b:Lng/e;

    iput-object p3, p0, Loh/k1;->c:Lng/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    const/4 v1, 0x0

    :try_start_1
    iget-object v2, p0, Loh/k1;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object v4, p0, Loh/k1;->b:Lng/e;

    iget-object v0, p0, Loh/k1;->c:Lng/c;

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_16

    :cond_e
    iget-object v0, v4, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_15

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_16

    :cond_15
    move-object v0, v1

    :goto_16
    iget-object v3, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v6, v0, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v13, 0x3e8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v2 .. v13}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
