###### Class com.google.android.exoplayer2.ui.d (com.google.android.exoplayer2.ui.d)
.class public final Lcom/google/android/exoplayer2/ui/d;
.super Ljava/lang/Object;


# static fields
.field public static F:I


# instance fields
.field public final A:Z

.field public B:I

.field public final C:I

.field public final D:I

.field public final E:Z

.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:Lpg/n;

.field public final e:Landroid/os/Handler;

.field public final f:Lh0/q;

.field public final g:Landroid/content/IntentFilter;

.field public final h:Lcom/google/android/exoplayer2/ui/d$b;

.field public final i:Lcom/google/android/exoplayer2/ui/d$a;

.field public final j:Ljava/util/HashMap;

.field public final k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lh0/k;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Landroid/app/PendingIntent;

.field public final m:I

.field public n:Lh0/m;

.field public o:Ljava/util/ArrayList;

.field public p:Lc5/g1;

.field public q:Lc5/h;

.field public r:Z

.field public s:I

.field public t:Landroid/support/v4/media/session/MediaSessionCompat$Token;

.field public u:Z

.field public v:Z

.field public final w:Z

.field public final x:Z

.field public final y:Z

.field public final z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lpg/n;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/exoplayer2/ui/d;->b:Ljava/lang/String;

    const/16 p2, 0x539

    iput p2, p0, Lcom/google/android/exoplayer2/ui/d;->c:I

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->d:Lpg/n;

    const p2, 0x7f08014e

    iput p2, p0, Lcom/google/android/exoplayer2/ui/d;->B:I

    new-instance p2, Lc5/h;

    invoke-direct {p2}, Lc5/h;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    sget p2, Lcom/google/android/exoplayer2/ui/d;->F:I

    add-int/lit8 p3, p2, 0x1

    sput p3, Lcom/google/android/exoplayer2/ui/d;->F:I

    iput p2, p0, Lcom/google/android/exoplayer2/ui/d;->m:I

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    new-instance v0, Lcom/google/android/exoplayer2/ui/c;

    invoke-direct {v0, p0}, Lcom/google/android/exoplayer2/ui/c;-><init>(Lcom/google/android/exoplayer2/ui/d;)V

    sget v1, Ld7/j0;->a:I

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/ui/d;->e:Landroid/os/Handler;

    new-instance p3, Lh0/q;

    invoke-direct {p3, p1}, Lh0/q;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->f:Lh0/q;

    new-instance p3, Lcom/google/android/exoplayer2/ui/d$b;

    invoke-direct {p3, p0}, Lcom/google/android/exoplayer2/ui/d$b;-><init>(Lcom/google/android/exoplayer2/ui/d;)V

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->h:Lcom/google/android/exoplayer2/ui/d$b;

    new-instance p3, Lcom/google/android/exoplayer2/ui/d$a;

    invoke-direct {p3, p0}, Lcom/google/android/exoplayer2/ui/d$a;-><init>(Lcom/google/android/exoplayer2/ui/d;)V

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->i:Lcom/google/android/exoplayer2/ui/d$a;

    new-instance p3, Landroid/content/IntentFilter;

    invoke-direct {p3}, Landroid/content/IntentFilter;-><init>()V

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->g:Landroid/content/IntentFilter;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->u:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->v:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->y:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->w:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->x:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->A:Z

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/ui/d;->E:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/exoplayer2/ui/d;->D:I

    iput p3, p0, Lcom/google/android/exoplayer2/ui/d;->z:I

    iput p3, p0, Lcom/google/android/exoplayer2/ui/d;->C:I

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Lh0/k;

    const v1, 0x7f1301a9

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.play"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f08014b

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301a8

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.pause"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f08014a

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301b6

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.stop"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f08014f

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301b0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.rewind"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f08014d

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301a1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.ffwd"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f080148

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301ac

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.prev"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    const v4, 0x7f08014c

    invoke-direct {v0, v4, v1, v3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lh0/k;

    const v1, 0x7f1301a5

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.exoplayer.next"

    invoke-static {p1, p2, v2}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p2

    const v3, 0x7f080149

    invoke-direct {v0, v3, v1, p2}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/d;->j:Ljava/util/HashMap;

    invoke-virtual {p3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_120
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_132

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/d;->g:Landroid/content/IntentFilter;

    invoke-virtual {v0, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    goto :goto_120

    :cond_132
    sget-object p2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p2, p0, Lcom/google/android/exoplayer2/ui/d;->k:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_150

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/d;->g:Landroid/content/IntentFilter;

    invoke-virtual {v0, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    goto :goto_13e

    :cond_150
    iget p2, p0, Lcom/google/android/exoplayer2/ui/d;->m:I

    const-string p3, "com.google.android.exoplayer.dismiss"

    invoke-static {p1, p2, p3}, Lcom/google/android/exoplayer2/ui/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/d;->l:Landroid/app/PendingIntent;

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/d;->g:Landroid/content/IntentFilter;

    invoke-virtual {p1, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "INSTANCE_ID"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1b

    const/high16 v0, 0xc000000

    goto :goto_1d

    :cond_1b
    const/high16 v0, 0x8000000

    :goto_1d
    invoke-static {p0, p1, p2, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/d;->r:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/d;->e:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_10
    return-void
.end method

.method public final c(Lc5/n1;)V
    .registers 6

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-static {v0}, Ld7/a;->d(Z)V

    if-eqz p1, :cond_20

    iget-object v0, p1, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->p:Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v2, 0x0

    :cond_20
    :goto_20
    invoke-static {v2}, Ld7/a;->b(Z)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/d;->p:Lc5/g1;

    if-ne v0, p1, :cond_28

    goto :goto_46

    :cond_28
    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/d;->h:Lcom/google/android/exoplayer2/ui/d$b;

    if-eqz v0, :cond_34

    invoke-interface {v0, v1}, Lc5/g1;->n(Lc5/g1$d;)V

    if-nez p1, :cond_34

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/d;->e()V

    :cond_34
    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/d;->p:Lc5/g1;

    if-eqz p1, :cond_46

    invoke-virtual {p1, v1}, Lc5/n1;->d(Lc5/g1$d;)V

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/d;->e:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {p1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_46
    :goto_46
    return-void
.end method

.method public final d(Lc5/g1;Landroid/graphics/Bitmap;)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lcom/google/android/exoplayer2/ui/d;->g:Landroid/content/IntentFilter;

    iget-object v3, v1, Lcom/google/android/exoplayer2/ui/d;->i:Lcom/google/android/exoplayer2/ui/d$a;

    iget-object v4, v1, Lcom/google/android/exoplayer2/ui/d;->a:Landroid/content/Context;

    invoke-interface {v0}, Lc5/g1;->k()I

    move-result v5

    const/4 v6, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eq v5, v9, :cond_15

    if-ne v5, v6, :cond_1d

    :cond_15
    invoke-interface {v0}, Lc5/g1;->B()Z

    move-result v5

    if-eqz v5, :cond_1d

    const/4 v5, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v5, 0x0

    :goto_1e
    iget-object v10, v1, Lcom/google/android/exoplayer2/ui/d;->n:Lh0/m;

    iget-object v11, v1, Lcom/google/android/exoplayer2/ui/d;->l:Landroid/app/PendingIntent;

    iget-object v12, v1, Lcom/google/android/exoplayer2/ui/d;->j:Ljava/util/HashMap;

    const-string v13, "com.google.android.exoplayer.next"

    const-string v14, "com.google.android.exoplayer.play"

    const-string v15, "com.google.android.exoplayer.pause"

    const/16 v16, 0x0

    const-string v7, "com.google.android.exoplayer.prev"

    iget-object v9, v1, Lcom/google/android/exoplayer2/ui/d;->d:Lpg/n;

    invoke-interface {v0}, Lc5/g1;->k()I

    move-result v6

    move-object/from16 v17, v10

    const/4 v10, 0x0

    if-ne v6, v8, :cond_47

    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v6

    invoke-virtual {v6}, Lc5/q1;->p()Z

    move-result v6

    if-eqz v6, :cond_47

    iput-object v10, v1, Lcom/google/android/exoplayer2/ui/d;->o:Ljava/util/ArrayList;

    goto/16 :goto_209

    :cond_47
    const/4 v6, 0x6

    invoke-interface {v0, v6}, Lc5/g1;->p(I)Z

    move-result v6

    const/16 v10, 0xa

    invoke-interface {v0, v10}, Lc5/g1;->p(I)Z

    move-result v10

    if-eqz v10, :cond_5e

    iget-object v10, v1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {v10}, Lc5/h;->h()Z

    move-result v10

    if-eqz v10, :cond_5e

    const/4 v10, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v10, 0x0

    :goto_5f
    const/16 v8, 0xb

    invoke-interface {v0, v8}, Lc5/g1;->p(I)Z

    move-result v8

    if-eqz v8, :cond_73

    iget-object v8, v1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {v8}, Lc5/h;->k()Z

    move-result v8

    if-eqz v8, :cond_73

    const/4 v8, 0x1

    :goto_70
    move/from16 v18, v6

    goto :goto_75

    :cond_73
    const/4 v8, 0x0

    goto :goto_70

    :goto_75
    const/16 v6, 0x8

    invoke-interface {v0, v6}, Lc5/g1;->p(I)Z

    move-result v19

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->u:Z

    if-eqz v0, :cond_89

    if-eqz v18, :cond_89

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_89
    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->w:Z

    if-eqz v0, :cond_94

    if-eqz v10, :cond_94

    const-string v0, "com.google.android.exoplayer.rewind"

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_94
    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->y:Z

    if-eqz v0, :cond_b3

    invoke-interface/range {p1 .. p1}, Lc5/g1;->k()I

    move-result v0

    const/4 v7, 0x4

    if-eq v0, v7, :cond_b0

    invoke-interface/range {p1 .. p1}, Lc5/g1;->k()I

    move-result v0

    const/4 v7, 0x1

    if-eq v0, v7, :cond_b0

    invoke-interface/range {p1 .. p1}, Lc5/g1;->B()Z

    move-result v0

    if-eqz v0, :cond_b0

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b3

    :cond_b0
    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b3
    :goto_b3
    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->x:Z

    if-eqz v0, :cond_be

    if-eqz v8, :cond_be

    const-string v0, "com.google.android.exoplayer.ffwd"

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_be
    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->v:Z

    if-eqz v0, :cond_c7

    if-eqz v19, :cond_c7

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c7
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v0, v7}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v7, 0x0

    :goto_d1
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_fa

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v12, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ea

    invoke-virtual {v12, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh0/k;

    goto :goto_f2

    :cond_ea
    iget-object v10, v1, Lcom/google/android/exoplayer2/ui/d;->k:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh0/k;

    :goto_f2
    if-eqz v8, :cond_f7

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f7
    add-int/lit8 v7, v7, 0x1

    goto :goto_d1

    :cond_fa
    if-eqz v17, :cond_108

    iget-object v7, v1, Lcom/google/android/exoplayer2/ui/d;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_105

    goto :goto_108

    :cond_105
    move-object/from16 v10, v17

    goto :goto_128

    :cond_108
    :goto_108
    new-instance v10, Lh0/m;

    iget-object v7, v1, Lcom/google/android/exoplayer2/ui/d;->b:Ljava/lang/String;

    invoke-direct {v10, v4, v7}, Lh0/m;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, v1, Lcom/google/android/exoplayer2/ui/d;->o:Ljava/util/ArrayList;

    const/4 v7, 0x0

    :goto_112
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_128

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh0/k;

    if-eqz v8, :cond_125

    iget-object v12, v10, Lh0/m;->b:Ljava/util/ArrayList;

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_125
    add-int/lit8 v7, v7, 0x1

    goto :goto_112

    :cond_128
    :goto_128
    iget-object v0, v10, Lh0/m;->v:Landroid/app/Notification;

    new-instance v7, Lo1/a;

    invoke-direct {v7}, Lo1/a;-><init>()V

    iget-object v8, v1, Lcom/google/android/exoplayer2/ui/d;->t:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    if-eqz v8, :cond_135

    iput-object v8, v7, Lo1/a;->c:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    :cond_135
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    const/4 v12, 0x3

    new-array v12, v12, [I

    invoke-interface/range {p1 .. p1}, Lc5/g1;->k()I

    move-result v13

    const/4 v14, 0x4

    if-eq v13, v14, :cond_156

    invoke-interface/range {p1 .. p1}, Lc5/g1;->k()I

    move-result v13

    const/4 v14, 0x1

    if-eq v13, v14, :cond_156

    invoke-interface/range {p1 .. p1}, Lc5/g1;->B()Z

    move-result v13

    if-eqz v13, :cond_156

    const/4 v13, 0x1

    goto :goto_157

    :cond_156
    const/4 v13, 0x0

    :goto_157
    const/4 v14, -0x1

    if-eq v8, v14, :cond_160

    if-eqz v13, :cond_160

    aput v8, v12, v16

    :goto_15e
    const/4 v6, 0x1

    goto :goto_168

    :cond_160
    if-eq v6, v14, :cond_167

    if-nez v13, :cond_167

    aput v6, v12, v16

    goto :goto_15e

    :cond_167
    const/4 v6, 0x0

    :goto_168
    invoke-static {v12, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v6

    iput-object v6, v7, Lo1/a;->b:[I

    invoke-virtual {v10, v7}, Lh0/m;->e(Lh0/o;)V

    iput-object v11, v0, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    iget v6, v1, Lcom/google/android/exoplayer2/ui/d;->z:I

    iput v6, v10, Lh0/m;->t:I

    const/4 v6, 0x2

    invoke-virtual {v10, v6, v5}, Lh0/m;->c(IZ)V

    iget-boolean v5, v1, Lcom/google/android/exoplayer2/ui/d;->A:Z

    iput-boolean v5, v10, Lh0/m;->o:Z

    const/4 v14, 0x1

    iput-boolean v14, v10, Lh0/m;->p:Z

    iget v5, v1, Lcom/google/android/exoplayer2/ui/d;->B:I

    iput v5, v0, Landroid/app/Notification;->icon:I

    iget v5, v1, Lcom/google/android/exoplayer2/ui/d;->C:I

    iput v5, v10, Lh0/m;->r:I

    iget v5, v1, Lcom/google/android/exoplayer2/ui/d;->D:I

    iput v5, v10, Lh0/m;->i:I

    const/4 v5, 0x0

    iput v5, v0, Landroid/app/Notification;->defaults:I

    sget v5, Ld7/j0;->a:I

    const/16 v6, 0x15

    if-lt v5, v6, :cond_1ca

    iget-boolean v5, v1, Lcom/google/android/exoplayer2/ui/d;->E:Z

    if-eqz v5, :cond_1ca

    invoke-interface/range {p1 .. p1}, Lc5/g1;->isPlaying()Z

    move-result v5

    if-eqz v5, :cond_1ca

    invoke-interface/range {p1 .. p1}, Lc5/g1;->a()Z

    move-result v5

    if-nez v5, :cond_1ca

    invoke-interface/range {p1 .. p1}, Lc5/g1;->g()Z

    move-result v5

    if-nez v5, :cond_1ca

    invoke-interface/range {p1 .. p1}, Lc5/g1;->getPlaybackParameters()Lc5/f1;

    move-result-object v5

    iget v5, v5, Lc5/f1;->a:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v6

    if-nez v5, :cond_1ca

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface/range {p1 .. p1}, Lc5/g1;->J()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iput-wide v5, v0, Landroid/app/Notification;->when:J

    const/4 v14, 0x1

    iput-boolean v14, v10, Lh0/m;->j:Z

    iput-boolean v14, v10, Lh0/m;->k:Z

    goto :goto_1cf

    :cond_1ca
    const/4 v5, 0x0

    iput-boolean v5, v10, Lh0/m;->j:Z

    iput-boolean v5, v10, Lh0/m;->k:Z

    :goto_1cf
    iget-object v0, v9, Lpg/n;->a:Lpg/m;

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v10, Lh0/m;->e:Ljava/lang/CharSequence;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v10, Lh0/m;->f:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    iput-object v0, v10, Lh0/m;->m:Ljava/lang/CharSequence;

    if-nez p2, :cond_1fc

    iget v5, v1, Lcom/google/android/exoplayer2/ui/d;->s:I

    const/4 v14, 0x1

    add-int/2addr v5, v14

    iput v5, v1, Lcom/google/android/exoplayer2/ui/d;->s:I

    move-object v5, v0

    goto :goto_1ff

    :cond_1fc
    const/4 v14, 0x1

    move-object/from16 v5, p2

    :goto_1ff
    invoke-virtual {v10, v5}, Lh0/m;->d(Landroid/graphics/Bitmap;)V

    iput-object v0, v10, Lh0/m;->g:Landroid/app/PendingIntent;

    const/16 v0, 0x8

    invoke-virtual {v10, v0, v14}, Lh0/m;->c(IZ)V

    :goto_209
    iput-object v10, v1, Lcom/google/android/exoplayer2/ui/d;->n:Lh0/m;

    if-nez v10, :cond_211

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/ui/d;->e()V

    return-void

    :cond_211
    invoke-virtual {v10}, Lh0/m;->a()Landroid/app/Notification;

    move-result-object v0

    iget-object v5, v1, Lcom/google/android/exoplayer2/ui/d;->f:Lh0/q;

    iget v6, v1, Lcom/google/android/exoplayer2/ui/d;->c:I

    iget-object v7, v5, Lh0/q;->b:Landroid/app/NotificationManager;

    iget-object v8, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz v8, :cond_25d

    const-string v9, "android.support.useSideChannel"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_25d

    new-instance v8, Lh0/q$b;

    iget-object v9, v5, Lh0/q;->a:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9, v6, v0}, Lh0/q$b;-><init>(Ljava/lang/String;ILandroid/app/Notification;)V

    sget-object v9, Lh0/q;->f:Ljava/lang/Object;

    monitor-enter v9

    :try_start_235
    sget-object v0, Lh0/q;->g:Lh0/q$d;

    if-nez v0, :cond_249

    new-instance v0, Lh0/q$d;

    iget-object v5, v5, Lh0/q;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Lh0/q$d;-><init>(Landroid/content/Context;)V

    sput-object v0, Lh0/q;->g:Lh0/q$d;

    goto :goto_249

    :catchall_247
    move-exception v0

    goto :goto_25b

    :cond_249
    :goto_249
    sget-object v0, Lh0/q;->g:Lh0/q$d;

    iget-object v0, v0, Lh0/q$d;->b:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v8}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    monitor-exit v9
    :try_end_256
    .catchall {:try_start_235 .. :try_end_256} :catchall_247

    const/4 v0, 0x0

    invoke-virtual {v7, v0, v6}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    goto :goto_261

    :goto_25b
    :try_start_25b
    monitor-exit v9
    :try_end_25c
    .catchall {:try_start_25b .. :try_end_25c} :catchall_247

    throw v0

    :cond_25d
    const/4 v5, 0x0

    invoke-virtual {v7, v5, v6, v0}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    :goto_261
    iget-boolean v0, v1, Lcom/google/android/exoplayer2/ui/d;->r:Z

    if-nez v0, :cond_26f

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-lt v0, v5, :cond_271

    const/4 v14, 0x4

    invoke-virtual {v4, v3, v2, v14}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_26f
    :goto_26f
    const/4 v14, 0x1

    goto :goto_275

    :cond_271
    invoke-virtual {v4, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_26f

    :goto_275
    iput-boolean v14, v1, Lcom/google/android/exoplayer2/ui/d;->r:Z

    return-void
.end method

.method public final e()V
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/d;->r:Z

    if-eqz v0, :cond_1d

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/ui/d;->r:Z

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/d;->e:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/d;->f:Lh0/q;

    iget-object v1, v1, Lh0/q;->b:Landroid/app/NotificationManager;

    iget v2, p0, Lcom/google/android/exoplayer2/ui/d;->c:I

    invoke-virtual {v1, v0, v2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/d;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/d;->i:Lcom/google/android/exoplayer2/ui/d$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1d
    return-void
.end method

###### Class com.google.android.exoplayer2.ui.d.a (com.google.android.exoplayer2.ui.d$a)
.class public final Lcom/google/android/exoplayer2/ui/d$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/ui/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/ui/d;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/d$a;->a:Lcom/google/android/exoplayer2/ui/d;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/d$a;->a:Lcom/google/android/exoplayer2/ui/d;

    iget v0, p1, Lcom/google/android/exoplayer2/ui/d;->m:I

    iget-object v1, p1, Lcom/google/android/exoplayer2/ui/d;->p:Lc5/g1;

    if-eqz v1, :cond_bf

    iget-boolean v2, p1, Lcom/google/android/exoplayer2/ui/d;->r:Z

    if-eqz v2, :cond_bf

    const-string v2, "INSTANCE_ID"

    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v0, :cond_16

    goto/16 :goto_bf

    :cond_16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "com.google.android.exoplayer.play"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_53

    invoke-interface {v1}, Lc5/g1;->k()I

    move-result p2

    if-ne p2, v2, :cond_32

    iget-object p2, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Lc5/g1;->j()V

    goto :goto_4a

    :cond_32
    invoke-interface {v1}, Lc5/g1;->k()I

    move-result p2

    const/4 v0, 0x4

    if-ne p2, v0, :cond_4a

    iget-object p2, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-interface {v1}, Lc5/g1;->h()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-interface {v1, v0, v3, v4}, Lc5/g1;->z(IJ)V

    :cond_4a
    :goto_4a
    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v2}, Lc5/g1;->m(Z)V

    return-void

    :cond_53
    const-string v0, "com.google.android.exoplayer.pause"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-interface {v1, p1}, Lc5/g1;->m(Z)V

    return-void

    :cond_65
    const-string v0, "com.google.android.exoplayer.prev"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Lc5/g1;->i()V

    return-void

    :cond_76
    const-string v0, "com.google.android.exoplayer.rewind"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1, v1}, Lc5/h;->i(Lc5/g1;)V

    return-void

    :cond_84
    const-string v0, "com.google.android.exoplayer.ffwd"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1, v1}, Lc5/h;->d(Lc5/g1;)V

    return-void

    :cond_92
    const-string v0, "com.google.android.exoplayer.next"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Lc5/g1;->x()V

    return-void

    :cond_a3
    const-string v0, "com.google.android.exoplayer.stop"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v2}, Lc5/g1;->D(Z)V

    return-void

    :cond_b4
    const-string v0, "com.google.android.exoplayer.dismiss"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_bf

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ui/d;->e()V

    :cond_bf
    :goto_bf
    return-void
.end method

###### Class com.google.android.exoplayer2.ui.d.b (com.google.android.exoplayer2.ui.d$b)
.class public final Lcom/google/android/exoplayer2/ui/d$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/ui/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/ui/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/d$b;->a:Lcom/google/android/exoplayer2/ui/d;

    return-void
.end method


# virtual methods
.method public final synthetic A(II)V
    .registers 3

    return-void
.end method

.method public final synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final synthetic F(Lg5/a;)V
    .registers 2

    return-void
.end method

.method public final synthetic H(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final synthetic I(Le7/q;)V
    .registers 2

    return-void
.end method

.method public final synthetic J(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic L(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic M(F)V
    .registers 2

    return-void
.end method

.method public final synthetic P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    return-void
.end method

.method public final synthetic R(Lc5/t0;I)V
    .registers 3

    return-void
.end method

.method public final synthetic S(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final synthetic Z(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic a(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic b(IFII)V
    .registers 5

    return-void
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final synthetic e(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final synthetic f()V
    .registers 1

    return-void
.end method

.method public final synthetic g(I)V
    .registers 2

    return-void
.end method

.method public final synthetic h(Z)V
    .registers 2

    return-void
.end method

.method public final i(Lc5/g1;Lc5/g1$c;)V
    .registers 4

    const/16 p1, 0x9

    new-array p1, p1, [I

    fill-array-data p1, :array_1c

    invoke-virtual {p2, p1}, Lc5/g1$c;->a([I)Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/d$b;->a:Lcom/google/android/exoplayer2/ui/d;

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/d;->e:Landroid/os/Handler;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1b
    return-void

    :array_1c
    .array-data 4
        0x5
        0x6
        0x8
        0x0
        0xd
        0xc
        0x9
        0xa
        0xf
    .end array-data
.end method

.method public final synthetic j(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final synthetic k(Lc5/u0;)V
    .registers 2

    return-void
.end method

.method public final synthetic m(Lc5/f1;)V
    .registers 2

    return-void
.end method

.method public final synthetic n(I)V
    .registers 2

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 2

    return-void
.end method

.method public final synthetic t(I)V
    .registers 2

    return-void
.end method

.method public final synthetic u(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic w(Lc5/g1$a;)V
    .registers 2

    return-void
.end method

.method public final synthetic x(Lc5/q1;I)V
    .registers 3

    return-void
.end method

###### Class com.google.android.exoplayer2.ui.c (com.google.android.exoplayer2.ui.c)
.class public final synthetic Lcom/google/android/exoplayer2/ui/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/ui/d;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/exoplayer2/ui/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/c;->a:Lcom/google/android/exoplayer2/ui/d;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 7

    iget v0, p1, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/c;->a:Lcom/google/android/exoplayer2/ui/d;

    const/4 v2, 0x1

    if-eqz v0, :cond_21

    if-eq v0, v2, :cond_b

    const/4 p1, 0x0

    return p1

    :cond_b
    iget-object v0, v1, Lcom/google/android/exoplayer2/ui/d;->p:Lc5/g1;

    if-eqz v0, :cond_29

    iget-boolean v3, v1, Lcom/google/android/exoplayer2/ui/d;->r:Z

    if-eqz v3, :cond_29

    iget v3, v1, Lcom/google/android/exoplayer2/ui/d;->s:I

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v4, :cond_29

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0, p1}, Lcom/google/android/exoplayer2/ui/d;->d(Lc5/g1;Landroid/graphics/Bitmap;)V

    return v2

    :cond_21
    iget-object p1, v1, Lcom/google/android/exoplayer2/ui/d;->p:Lc5/g1;

    if-eqz p1, :cond_29

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0}, Lcom/google/android/exoplayer2/ui/d;->d(Lc5/g1;Landroid/graphics/Bitmap;)V

    :cond_29
    return v2
.end method
