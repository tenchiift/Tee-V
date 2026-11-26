###### Class nh.s (nh.s)
.class public final Lnh/s;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lng/h;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:J

.field public final synthetic g:I

.field public final synthetic h:Ljava/util/Map;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JILjava/util/Map;Z)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/s;->a:Landroid/app/Activity;

    iput p2, p0, Lnh/s;->b:I

    iput-object p3, p0, Lnh/s;->c:Lng/e;

    iput-object p4, p0, Lnh/s;->d:Lng/h;

    iput-object p5, p0, Lnh/s;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput-wide p6, p0, Lnh/s;->f:J

    iput p8, p0, Lnh/s;->g:I

    iput-object p9, p0, Lnh/s;->h:Ljava/util/Map;

    iput-boolean p10, p0, Lnh/s;->i:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lnh/s;->a:Landroid/app/Activity;

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "mode"

    iget v3, p0, Lnh/s;->b:I

    if-nez v3, :cond_11

    const/4 v3, 0x1

    goto :goto_12

    :cond_11
    const/4 v3, 0x0

    :goto_12
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "channel"

    iget-object v3, p0, Lnh/s;->c:Lng/e;

    iget-object v3, v3, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "show"

    iget-object v3, p0, Lnh/s;->d:Lng/h;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v2, "bread"

    iget-object v3, p0, Lnh/s;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v2, "shift"

    iget-wide v3, p0, Lnh/s;->f:J

    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long/2addr v3, v5

    long-to-int v4, v3

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "flags"

    iget v3, p0, Lnh/s;->g:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v2, p0, Lnh/s;->h:Ljava/util/Map;

    if-eqz v2, :cond_69

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_4b

    :catch_67
    move-exception v0

    goto :goto_74

    :cond_69
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    iget-boolean v1, p0, Lnh/s;->i:Z

    if-eqz v1, :cond_73

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_73} :catch_67

    :cond_73
    return-void

    :goto_74
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
