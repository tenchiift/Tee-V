###### Class h0.p (h0.p)
.class public final Lh0/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Notification$Builder;

.field public final b:Lh0/m;

.field public final c:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lh0/m;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iput-object v2, v0, Lh0/p;->c:Landroid/os/Bundle;

    iput-object v1, v0, Lh0/p;->b:Lh0/m;

    iget-object v2, v1, Lh0/m;->a:Landroid/content/Context;

    iget-object v3, v1, Lh0/m;->w:Ljava/util/ArrayList;

    iget-object v4, v1, Lh0/m;->c:Ljava/util/ArrayList;

    iget-object v5, v1, Lh0/m;->d:Ljava/util/ArrayList;

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1a

    if-lt v6, v7, :cond_2c

    iget-object v8, v1, Lh0/m;->s:Ljava/lang/String;

    invoke-static {v2, v8}, Lh0/p$c;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v8

    iput-object v8, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    goto :goto_33

    :cond_2c
    new-instance v8, Landroid/app/Notification$Builder;

    invoke-direct {v8, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    :goto_33
    iget-object v8, v1, Lh0/m;->v:Landroid/app/Notification;

    iget-object v9, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-wide v10, v8, Landroid/app/Notification;->when:J

    invoke-virtual {v9, v10, v11}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->icon:I

    iget v11, v8, Landroid/app/Notification;->iconLevel:I

    invoke-virtual {v9, v10, v11}, Landroid/app/Notification$Builder;->setSmallIcon(II)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v8, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v8, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v8, Landroid/app/Notification;->vibrate:[J

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->ledARGB:I

    iget v12, v8, Landroid/app/Notification;->ledOnMS:I

    iget v13, v8, Landroid/app/Notification;->ledOffMS:I

    invoke-virtual {v9, v10, v12, v13}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->flags:I

    and-int/lit8 v10, v10, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v10, :cond_6c

    const/4 v10, 0x1

    goto :goto_6d

    :cond_6c
    const/4 v10, 0x0

    :goto_6d
    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->flags:I

    and-int/lit8 v10, v10, 0x8

    if-eqz v10, :cond_79

    const/4 v10, 0x1

    goto :goto_7a

    :cond_79
    const/4 v10, 0x0

    :goto_7a
    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->flags:I

    and-int/lit8 v10, v10, 0x10

    if-eqz v10, :cond_86

    const/4 v10, 0x1

    goto :goto_87

    :cond_86
    const/4 v10, 0x0

    :goto_87
    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->defaults:I

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v1, Lh0/m;->e:Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v1, Lh0/m;->f:Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/app/Notification$Builder;->setContentInfo(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v1, Lh0/m;->g:Landroid/app/PendingIntent;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v10, v8, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget v10, v8, Landroid/app/Notification;->flags:I

    and-int/lit16 v10, v10, 0x80

    if-eqz v10, :cond_b5

    const/4 v10, 0x1

    goto :goto_b6

    :cond_b5
    const/4 v10, 0x0

    :goto_b6
    invoke-virtual {v9, v11, v10}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    move-result-object v9

    invoke-virtual {v9, v13, v13, v13}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    const/16 v9, 0x17

    if-ge v6, v9, :cond_107

    iget-object v2, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-object v10, v1, Lh0/m;->h:Landroidx/core/graphics/drawable/IconCompat;

    if-nez v10, :cond_cd

    :cond_cb
    move-object v6, v11

    goto :goto_ef

    :cond_cd
    iget v14, v10, Landroidx/core/graphics/drawable/IconCompat;->a:I

    const/4 v15, -0x1

    if-ne v14, v15, :cond_dd

    if-lt v6, v9, :cond_dd

    iget-object v6, v10, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    instance-of v9, v6, Landroid/graphics/Bitmap;

    if-eqz v9, :cond_cb

    check-cast v6, Landroid/graphics/Bitmap;

    goto :goto_ef

    :cond_dd
    if-ne v14, v12, :cond_e4

    iget-object v6, v10, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v6, Landroid/graphics/Bitmap;

    goto :goto_ef

    :cond_e4
    const/4 v6, 0x5

    if-ne v14, v6, :cond_f3

    iget-object v6, v10, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    check-cast v6, Landroid/graphics/Bitmap;

    invoke-static {v6, v12}, Landroidx/core/graphics/drawable/IconCompat;->a(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v6

    :goto_ef
    invoke-virtual {v2, v6}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    goto :goto_116

    :cond_f3
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "called getBitmap() on "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_107
    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-object v9, v1, Lh0/m;->h:Landroidx/core/graphics/drawable/IconCompat;

    if-nez v9, :cond_10f

    move-object v2, v11

    goto :goto_113

    :cond_10f
    invoke-virtual {v9, v2}, Landroidx/core/graphics/drawable/IconCompat;->e(Landroid/content/Context;)Landroid/graphics/drawable/Icon;

    move-result-object v2

    :goto_113
    invoke-static {v6, v2}, Lh0/p$a;->b(Landroid/app/Notification$Builder;Landroid/graphics/drawable/Icon;)V

    :goto_116
    iget-object v2, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-object v6, v1, Lh0/m;->m:Ljava/lang/CharSequence;

    invoke-virtual {v2, v6}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-boolean v6, v1, Lh0/m;->k:Z

    invoke-virtual {v2, v6}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    iget v6, v1, Lh0/m;->i:I

    invoke-virtual {v2, v6}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    iget-object v2, v1, Lh0/m;->l:Lh0/o;

    instance-of v6, v2, Lh0/n;

    if-eqz v6, :cond_1cf

    check-cast v2, Lh0/n;

    iget-object v6, v2, Lh0/o;->a:Lh0/m;

    iget-object v6, v6, Lh0/m;->a:Landroid/content/Context;

    const v9, 0x7f060044

    invoke-static {v9, v6}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v6

    new-instance v9, Landroid/text/SpannableStringBuilder;

    invoke-direct {v9}, Landroid/text/SpannableStringBuilder;-><init>()V

    iget-object v10, v2, Lh0/o;->a:Lh0/m;

    iget-object v10, v10, Lh0/m;->a:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v14, 0x7f130078

    invoke-virtual {v10, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v10, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v9}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const/16 v14, 0x12

    invoke-virtual {v9, v10, v13, v6, v14}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v6, Lh0/k$a;

    iget-object v10, v2, Lh0/o;->a:Lh0/m;

    iget-object v10, v10, Lh0/m;->a:Landroid/content/Context;

    sget-object v14, Landroidx/core/graphics/drawable/IconCompat;->k:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v10}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    const v15, 0x7f08021a

    invoke-static {v14, v10, v15}, Landroidx/core/graphics/drawable/IconCompat;->b(Landroid/content/res/Resources;Ljava/lang/String;I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v10

    new-instance v14, Landroid/os/Bundle;

    invoke-direct {v14}, Landroid/os/Bundle;-><init>()V

    invoke-direct {v6, v10, v9, v11, v14}, Lh0/k$a;-><init>(Landroidx/core/graphics/drawable/IconCompat;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Landroid/os/Bundle;)V

    invoke-virtual {v6}, Lh0/k$a;->a()Lh0/k;

    move-result-object v6

    iget-object v9, v6, Lh0/k;->a:Landroid/os/Bundle;

    const-string v10, "key_action_priority"

    invoke-virtual {v9, v10, v12}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v9, Ljava/util/ArrayList;

    const/4 v12, 0x3

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v2, Lh0/o;->a:Lh0/m;

    iget-object v2, v2, Lh0/m;->b:Ljava/util/ArrayList;

    if-eqz v2, :cond_1bc

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v12, 0x0

    :goto_1a2
    if-ge v12, v6, :cond_1bc

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v12, v12, 0x1

    check-cast v14, Lh0/k;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v15, v14, Lh0/k;->a:Landroid/os/Bundle;

    invoke-virtual {v15, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1b8

    goto :goto_1a2

    :cond_1b8
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a2

    :cond_1bc
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :goto_1c1
    if-ge v6, v2, :cond_1e4

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v6, v6, 0x1

    check-cast v10, Lh0/k;

    invoke-virtual {v0, v10}, Lh0/p;->a(Lh0/k;)V

    goto :goto_1c1

    :cond_1cf
    iget-object v2, v1, Lh0/m;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v9, 0x0

    :goto_1d6
    if-ge v9, v6, :cond_1e4

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lh0/k;

    invoke-virtual {v0, v10}, Lh0/p;->a(Lh0/k;)V

    goto :goto_1d6

    :cond_1e4
    iget-object v2, v1, Lh0/m;->q:Landroid/os/Bundle;

    if-eqz v2, :cond_1ed

    iget-object v6, v0, Lh0/p;->c:Landroid/os/Bundle;

    invoke-virtual {v6, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_1ed
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-boolean v9, v1, Lh0/m;->j:Z

    invoke-virtual {v6, v9}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-boolean v9, v1, Lh0/m;->n:Z

    invoke-virtual {v6, v9}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v11}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v11}, Landroid/app/Notification$Builder;->setSortKey(Ljava/lang/String;)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v13}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v11}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v13}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget v9, v1, Lh0/m;->r:I

    invoke-virtual {v6, v9}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v6, v11}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    iget-object v6, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-object v9, v8, Landroid/app/Notification;->sound:Landroid/net/Uri;

    iget-object v8, v8, Landroid/app/Notification;->audioAttributes:Landroid/media/AudioAttributes;

    invoke-virtual {v6, v9, v8}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;

    const-string v6, ""

    const/16 v8, 0x1c

    if-ge v2, v8, :cond_274

    if-nez v4, :cond_235

    move-object v2, v11

    goto :goto_254

    :cond_235
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-direct {v2, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_243
    if-ge v10, v9, :cond_254

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Lh0/t;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_243

    :cond_254
    :goto_254
    if-nez v2, :cond_257

    goto :goto_274

    :cond_257
    if-nez v3, :cond_25b

    move-object v3, v2

    goto :goto_274

    :cond_25b
    new-instance v9, Lv/b;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v12

    add-int/2addr v12, v10

    invoke-direct {v9, v12}, Lv/b;-><init>(I)V

    invoke-virtual {v9, v2}, Lv/b;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9, v3}, Lv/b;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_274
    :goto_274
    if-eqz v3, :cond_291

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_291

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v9, 0x0

    :goto_281
    if-ge v9, v2, :cond_291

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/lang/String;

    iget-object v12, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v12, v10}, Landroid/app/Notification$Builder;->addPerson(Ljava/lang/String;)Landroid/app/Notification$Builder;

    goto :goto_281

    :cond_291
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3a0

    iget-object v2, v1, Lh0/m;->q:Landroid/os/Bundle;

    if-nez v2, :cond_2a2

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iput-object v2, v1, Lh0/m;->q:Landroid/os/Bundle;

    :cond_2a2
    iget-object v2, v1, Lh0/m;->q:Landroid/os/Bundle;

    const-string v3, "android.car.EXTENSIONS"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    if-nez v2, :cond_2b1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    :cond_2b1
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9, v2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    const/4 v12, 0x0

    :goto_2bc
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v12, v14, :cond_383

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lh0/k;

    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    iget-object v7, v15, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    if-nez v7, :cond_2df

    iget v7, v15, Lh0/k;->f:I

    if-eqz v7, :cond_2df

    invoke-static {v11, v6, v7}, Landroidx/core/graphics/drawable/IconCompat;->b(Landroid/content/res/Resources;Ljava/lang/String;I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v7

    iput-object v7, v15, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    :cond_2df
    iget-object v7, v15, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    iget-object v13, v15, Lh0/k;->a:Landroid/os/Bundle;

    if-eqz v7, :cond_2ea

    invoke-virtual {v7}, Landroidx/core/graphics/drawable/IconCompat;->c()I

    move-result v7

    goto :goto_2eb

    :cond_2ea
    const/4 v7, 0x0

    :goto_2eb
    const-string v11, "icon"

    invoke-virtual {v8, v11, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v7, "title"

    iget-object v11, v15, Lh0/k;->g:Ljava/lang/CharSequence;

    invoke-virtual {v8, v7, v11}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v7, "actionIntent"

    iget-object v11, v15, Lh0/k;->h:Landroid/app/PendingIntent;

    invoke-virtual {v8, v7, v11}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    if-eqz v13, :cond_306

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7, v13}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_30b

    :cond_306
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    :goto_30b
    const-string v11, "android.support.allowGeneratedReplies"

    iget-boolean v13, v15, Lh0/k;->d:Z

    invoke-virtual {v7, v11, v13}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v11, "extras"

    invoke-virtual {v8, v11, v7}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v7, v15, Lh0/k;->c:[Lh0/v;

    if-nez v7, :cond_323

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    const/4 v13, 0x0

    :cond_320
    move/from16 v20, v12

    goto :goto_360

    :cond_323
    array-length v13, v7

    new-array v13, v13, [Landroid/os/Bundle;

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    const/4 v5, 0x0

    :goto_32b
    array-length v6, v7

    if-ge v5, v6, :cond_320

    aget-object v6, v7, v5

    move/from16 v18, v5

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "resultKey"

    move-object/from16 v19, v7

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "label"

    invoke-virtual {v5, v6, v7}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v6, "choices"

    invoke-virtual {v5, v6, v7}, Landroid/os/Bundle;->putCharSequenceArray(Ljava/lang/String;[Ljava/lang/CharSequence;)V

    const-string v6, "allowFreeFormInput"

    move/from16 v20, v12

    const/4 v12, 0x0

    invoke-virtual {v5, v6, v12}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v5, v11, v7}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    aput-object v5, v13, v18

    add-int/lit8 v5, v18, 0x1

    move-object/from16 v7, v19

    move/from16 v12, v20

    goto :goto_32b

    :goto_360
    const-string v5, "remoteInputs"

    invoke-virtual {v8, v5, v13}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    const-string v5, "showsUserInterface"

    iget-boolean v6, v15, Lh0/k;->e:Z

    invoke-virtual {v8, v5, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v5, "semanticAction"

    const/4 v12, 0x0

    invoke-virtual {v8, v5, v12}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v10, v14, v8}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/lit8 v12, v20, 0x1

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    const/16 v7, 0x1a

    const/16 v8, 0x1c

    const/4 v11, 0x0

    const/4 v13, 0x0

    goto/16 :goto_2bc

    :cond_383
    const-string v5, "invisible_actions"

    invoke-virtual {v2, v5, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v9, v5, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v5, v1, Lh0/m;->q:Landroid/os/Bundle;

    if-nez v5, :cond_396

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    iput-object v5, v1, Lh0/m;->q:Landroid/os/Bundle;

    :cond_396
    iget-object v5, v1, Lh0/m;->q:Landroid/os/Bundle;

    invoke-virtual {v5, v3, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v2, v0, Lh0/p;->c:Landroid/os/Bundle;

    invoke-virtual {v2, v3, v9}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_3a0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_3b2

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-object v5, v1, Lh0/m;->q:Landroid/os/Bundle;

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v3}, Lh0/p$b;->b(Landroid/app/Notification$Builder;)V

    :cond_3b2
    const/16 v3, 0x1a

    if-lt v2, v3, :cond_3fa

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget v5, v1, Lh0/m;->t:I

    invoke-static {v3, v5}, Lh0/p$c;->b(Landroid/app/Notification$Builder;I)V

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v3}, Lh0/p$c;->e(Landroid/app/Notification$Builder;)V

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v3}, Lh0/p$c;->f(Landroid/app/Notification$Builder;)V

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v3}, Lh0/p$c;->g(Landroid/app/Notification$Builder;)V

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v3}, Lh0/p$c;->d(Landroid/app/Notification$Builder;)V

    iget-boolean v3, v1, Lh0/m;->p:Z

    if-eqz v3, :cond_3dc

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-boolean v5, v1, Lh0/m;->o:Z

    invoke-static {v3, v5}, Lh0/p$c;->c(Landroid/app/Notification$Builder;Z)V

    :cond_3dc
    iget-object v3, v1, Lh0/m;->s:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3fa

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    move-result-object v3

    const/4 v12, 0x0

    invoke-virtual {v3, v12}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v12, v12, v12}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    :goto_3f7
    const/16 v3, 0x1c

    goto :goto_3fc

    :cond_3fa
    const/4 v12, 0x0

    goto :goto_3f7

    :goto_3fc
    if-lt v2, v3, :cond_41a

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v13, 0x0

    :goto_403
    if-ge v13, v2, :cond_41a

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v13, v13, 0x1

    check-cast v3, Lh0/t;

    iget-object v5, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lh0/t$a;->a(Lh0/t;)Landroid/app/Person;

    move-result-object v3

    invoke-static {v5, v3}, Lh0/p$d;->a(Landroid/app/Notification$Builder;Landroid/app/Person;)V

    goto :goto_403

    :cond_41a
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_42c

    iget-object v3, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    iget-boolean v1, v1, Lh0/m;->u:Z

    invoke-static {v3, v1}, Lh0/p$e;->a(Landroid/app/Notification$Builder;Z)V

    iget-object v1, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v1}, Lh0/p$e;->b(Landroid/app/Notification$Builder;)V

    :cond_42c
    const/16 v1, 0x24

    if-lt v2, v1, :cond_435

    iget-object v1, v0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-static {v1}, Lh0/p$g;->a(Landroid/app/Notification$Builder;)V

    :cond_435
    return-void
.end method


# virtual methods
.method public final a(Lh0/k;)V
    .registers 13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v1, p1, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    const/4 v2, 0x0

    if-nez v1, :cond_13

    iget v1, p1, Lh0/k;->f:I

    if-eqz v1, :cond_13

    const-string v3, ""

    invoke-static {v2, v3, v1}, Landroidx/core/graphics/drawable/IconCompat;->b(Landroid/content/res/Resources;Ljava/lang/String;I)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object v1

    iput-object v1, p1, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    :cond_13
    iget-object v1, p1, Lh0/k;->b:Landroidx/core/graphics/drawable/IconCompat;

    iget-boolean v3, p1, Lh0/k;->d:Z

    iget-object v4, p1, Lh0/k;->a:Landroid/os/Bundle;

    iget-object v5, p1, Lh0/k;->h:Landroid/app/PendingIntent;

    iget-object v6, p1, Lh0/k;->g:Ljava/lang/CharSequence;

    const/16 v7, 0x17

    const/4 v8, 0x0

    if-lt v0, v7, :cond_2f

    if-eqz v1, :cond_29

    invoke-virtual {v1, v2}, Landroidx/core/graphics/drawable/IconCompat;->e(Landroid/content/Context;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    goto :goto_2a

    :cond_29
    move-object v0, v2

    :goto_2a
    invoke-static {v0, v6, v5}, Lh0/p$a;->a(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Action$Builder;

    move-result-object v0

    goto :goto_3d

    :cond_2f
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Landroidx/core/graphics/drawable/IconCompat;->c()I

    move-result v0

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    new-instance v1, Landroid/app/Notification$Action$Builder;

    invoke-direct {v1, v0, v6, v5}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    move-object v0, v1

    :goto_3d
    iget-object v1, p1, Lh0/k;->c:[Lh0/v;

    const/16 v5, 0x1d

    if-eqz v1, :cond_80

    array-length v6, v1

    new-array v6, v6, [Landroid/app/RemoteInput;

    const/4 v7, 0x0

    :goto_47
    array-length v9, v1

    if-ge v7, v9, :cond_74

    aget-object v9, v1, v7

    new-instance v10, Landroid/app/RemoteInput$Builder;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v10, v2}, Landroid/app/RemoteInput$Builder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Landroid/app/RemoteInput$Builder;->setLabel(Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/app/RemoteInput$Builder;->setChoices([Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/app/RemoteInput$Builder;->setAllowFreeFormInput(Z)Landroid/app/RemoteInput$Builder;

    move-result-object v9

    invoke-virtual {v9, v2}, Landroid/app/RemoteInput$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/RemoteInput$Builder;

    move-result-object v9

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v10, v5, :cond_6b

    invoke-static {v9}, Lh0/v$a;->a(Landroid/app/RemoteInput$Builder;)V

    :cond_6b
    invoke-virtual {v9}, Landroid/app/RemoteInput$Builder;->build()Landroid/app/RemoteInput;

    move-result-object v9

    aput-object v9, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_47

    :cond_74
    array-length v1, v6

    const/4 v2, 0x0

    :goto_76
    if-ge v2, v1, :cond_80

    aget-object v7, v6, v2

    invoke-virtual {v0, v7}, Landroid/app/Notification$Action$Builder;->addRemoteInput(Landroid/app/RemoteInput;)Landroid/app/Notification$Action$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_76

    :cond_80
    if-eqz v4, :cond_88

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_8d

    :cond_88
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :goto_8d
    const-string v2, "android.support.allowGeneratedReplies"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v2, v4, :cond_9b

    invoke-static {v0, v3}, Lh0/p$b;->a(Landroid/app/Notification$Action$Builder;Z)V

    :cond_9b
    const-string v3, "android.support.action.semanticAction"

    invoke-virtual {v1, v3, v8}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_a7

    invoke-static {v0}, Lh0/p$d;->b(Landroid/app/Notification$Action$Builder;)V

    :cond_a7
    if-lt v2, v5, :cond_ac

    invoke-static {v0}, Lh0/p$e;->c(Landroid/app/Notification$Action$Builder;)V

    :cond_ac
    const/16 v3, 0x1f

    if-lt v2, v3, :cond_b3

    invoke-static {v0}, Lh0/p$f;->a(Landroid/app/Notification$Action$Builder;)V

    :cond_b3
    const-string v2, "android.support.action.showsUserInterface"

    iget-boolean p1, p1, Lh0/k;->e:Z

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Notification$Action$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Action$Builder;

    iget-object p1, p0, Lh0/p;->a:Landroid/app/Notification$Builder;

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    return-void
.end method

###### Class h0.p.a (h0.p$a)
.class public final Lh0/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Action$Builder;
    .registers 4

    new-instance v0, Landroid/app/Notification$Action$Builder;

    invoke-direct {v0, p0, p1, p2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    return-object v0
.end method

.method public static b(Landroid/app/Notification$Builder;Landroid/graphics/drawable/Icon;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    return-void
.end method

###### Class h0.p.b (h0.p$b)
.class public final Lh0/p$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static a(Landroid/app/Notification$Action$Builder;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Action$Builder;->setAllowGeneratedReplies(Z)Landroid/app/Notification$Action$Builder;

    return-void
.end method

.method public static b(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setRemoteInputHistory([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    return-void
.end method

###### Class h0.p.c (h0.p$c)
.class public final Lh0/p$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 3

    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0
.end method

.method public static b(Landroid/app/Notification$Builder;I)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setBadgeIconType(I)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static c(Landroid/app/Notification$Builder;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setColorized(Z)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static d(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setGroupAlertBehavior(I)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static e(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setSettingsText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static f(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setShortcutId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static g(Landroid/app/Notification$Builder;)V
    .registers 3

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    return-void
.end method

###### Class h0.p.d (h0.p$d)
.class public final Lh0/p$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public static a(Landroid/app/Notification$Builder;Landroid/app/Person;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addPerson(Landroid/app/Person;)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static b(Landroid/app/Notification$Action$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Action$Builder;->setSemanticAction(I)Landroid/app/Notification$Action$Builder;

    return-void
.end method

###### Class h0.p.e (h0.p$e)
.class public final Lh0/p$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# direct methods
.method public static a(Landroid/app/Notification$Builder;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAllowSystemGeneratedContextualActions(Z)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static b(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setBubbleMetadata(Landroid/app/Notification$BubbleMetadata;)Landroid/app/Notification$Builder;

    return-void
.end method

.method public static c(Landroid/app/Notification$Action$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Action$Builder;->setContextual(Z)Landroid/app/Notification$Action$Builder;

    return-void
.end method

###### Class h0.p.f (h0.p$f)
.class public final Lh0/p$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method public static a(Landroid/app/Notification$Action$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Action$Builder;->setAuthenticationRequired(Z)Landroid/app/Notification$Action$Builder;

    return-void
.end method

###### Class h0.p.g (h0.p$g)
.class public final Lh0/p$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# direct methods
.method public static a(Landroid/app/Notification$Builder;)V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setShortCriticalText(Ljava/lang/String;)Landroid/app/Notification$Builder;

    return-void
.end method
