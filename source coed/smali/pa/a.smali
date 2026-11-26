###### Class pa.a (pa.a)
.class public final Lpa/a;
.super Landroid/database/ContentObserver;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/media/AudioManager;

.field public final c:Landroidx/lifecycle/s;

.field public final d:Lqa/h;

.field public e:F


# direct methods
.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;Landroidx/lifecycle/s;Lqa/h;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lpa/a;->a:Landroid/content/Context;

    const-string p1, "audio"

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lpa/a;->b:Landroid/media/AudioManager;

    iput-object p3, p0, Lpa/a;->c:Landroidx/lifecycle/s;

    iput-object p4, p0, Lpa/a;->d:Lqa/h;

    return-void
.end method


# virtual methods
.method public final a()F
    .registers 4

    iget-object v0, p0, Lpa/a;->b:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    iget-object v1, p0, Lpa/a;->c:Landroidx/lifecycle/s;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-lez v0, :cond_20

    if-gtz v2, :cond_15

    goto :goto_20

    :cond_15
    int-to-float v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v0

    if-lez v2, :cond_1f

    return v0

    :cond_1f
    return v1

    :cond_20
    :goto_20
    const/4 v0, 0x0

    return v0
.end method

.method public final b()V
    .registers 8

    iget v0, p0, Lpa/a;->e:F

    iget-object v1, p0, Lpa/a;->d:Lqa/h;

    iput v0, v1, Lqa/h;->a:F

    iget-object v2, v1, Lqa/h;->d:Lqa/c;

    if-nez v2, :cond_e

    sget-object v2, Lqa/c;->c:Lqa/c;

    iput-object v2, v1, Lqa/h;->d:Lqa/c;

    :cond_e
    iget-object v1, v1, Lqa/h;->d:Lqa/c;

    iget-object v1, v1, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Loa/l;

    iget-object v2, v2, Loa/l;->e:Lsa/a;

    invoke-virtual {v2}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v3

    iget-object v2, v2, Lsa/a;->a:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    const/4 v4, 0x1

    aput-object v2, v5, v4

    const-string v2, "setDeviceVolume"

    sget-object v4, Lqa/g;->a:Lqa/g;

    invoke-virtual {v4, v3, v2, v5}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1a

    :cond_43
    return-void
.end method

.method public final onChange(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    invoke-virtual {p0}, Lpa/a;->a()F

    move-result p1

    iget v0, p0, Lpa/a;->e:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_12

    iput p1, p0, Lpa/a;->e:F

    invoke-virtual {p0}, Lpa/a;->b()V

    :cond_12
    return-void
.end method
