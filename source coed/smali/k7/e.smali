###### Class k7.e (k7.e)
.class public Lk7/e;
.super Lj1/a;


# instance fields
.field public l0:Z

.field public m0:Ljava/util/ArrayList;

.field public n0:Ljava/util/ArrayList;

.field public o0:[J

.field public p0:Landroid/app/AlertDialog;

.field public q0:Lk7/d;


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0}, Lj1/a;-><init>()V

    return-void
.end method

.method public static R(Ljava/util/ArrayList;[JI)I
    .registers 12

    if-eqz p1, :cond_25

    if-eqz p0, :cond_25

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    array-length v2, p1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_22

    aget-wide v4, p1, v3

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/cast/MediaTrack;

    iget-wide v6, v6, Lcom/google/android/gms/cast/MediaTrack;->a:J

    cmp-long v8, v4, v6

    if-nez v8, :cond_1f

    return v1

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_25
    return p2
.end method


# virtual methods
.method public final Q()Landroid/app/Dialog;
    .registers 13
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    iget-object v0, p0, Lk7/e;->m0:Ljava/util/ArrayList;

    iget-object v1, p0, Lk7/e;->o0:[J

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lk7/e;->R(Ljava/util/ArrayList;[JI)I

    move-result v0

    iget-object v1, p0, Lk7/e;->n0:Ljava/util/ArrayList;

    iget-object v2, p0, Lk7/e;->o0:[J

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lk7/e;->R(Ljava/util/ArrayList;[JI)I

    move-result v1

    new-instance v2, Lk7/l0;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lk7/e;->m0:Ljava/util/ArrayList;

    invoke-direct {v2, v3, v4, v0}, Lk7/l0;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/ArrayList;I)V

    new-instance v0, Lk7/l0;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lk7/e;->n0:Ljava/util/ArrayList;

    invoke-direct {v0, v3, v4, v1}, Lk7/l0;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/util/ArrayList;I)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0d002c

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0a11dd

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ListView;

    const v7, 0x7f0a0209

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ListView;

    const v9, 0x7f0a117a

    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TabHost;

    invoke-virtual {v9}, Landroid/widget/TabHost;->setup()V

    invoke-virtual {v2}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v10

    const/4 v11, 0x4

    if-nez v10, :cond_6a

    invoke-virtual {v6, v11}, Landroid/view/View;->setVisibility(I)V

    goto :goto_87

    :cond_6a
    invoke-virtual {v6, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const-string v6, "textTab"

    invoke-virtual {v9, v6}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v10, 0x7f1300a9

    invoke-virtual {v4, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {v9, v6}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    :goto_87
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v4

    const/4 v6, 0x1

    if-gt v4, v6, :cond_92

    invoke-virtual {v8, v11}, Landroid/view/View;->setVisibility(I)V

    goto :goto_af

    :cond_92
    invoke-virtual {v8, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const-string v4, "audioTab"

    invoke-virtual {v9, v4}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    const v7, 0x7f1300a3

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {v9, v4}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    :goto_af
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v6, 0x7f1300a8

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lk7/j0;

    invoke-direct {v6, p0, v2, v0}, Lk7/j0;-><init>(Lk7/e;Lk7/l0;Lk7/l0;)V

    invoke-virtual {v3, v4, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lk7/i0;

    invoke-direct {v2, p0}, Lk7/i0;-><init>(Lk7/e;)V

    const v3, 0x7f1300a4

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lk7/e;->p0:Landroid/app/AlertDialog;

    if-eqz v0, :cond_db

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    iput-object v5, p0, Lk7/e;->p0:Landroid/app/AlertDialog;

    :cond_db
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lk7/e;->p0:Landroid/app/AlertDialog;

    return-object v0
.end method

.method public final w(Landroid/os/Bundle;)V
    .registers 16

    invoke-super {p0, p1}, Lj1/a;->w(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lk7/e;->l0:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lk7/e;->n0:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lk7/e;->m0:Ljava/util/ArrayList;

    const/4 v0, 0x0

    new-array v1, v0, [J

    iput-object v1, p0, Lk7/e;->o0:[J

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v1

    invoke-virtual {v1}, Lj7/b;->b()Lj7/g;

    move-result-object v1

    invoke-virtual {v1}, Lj7/g;->c()Lj7/c;

    move-result-object v1

    if-eqz v1, :cond_cf

    invoke-virtual {v1}, Lj7/f;->c()Z

    move-result v2

    if-nez v2, :cond_33

    goto/16 :goto_cf

    :cond_33
    invoke-virtual {v1}, Lj7/c;->i()Lk7/d;

    move-result-object v1

    iput-object v1, p0, Lk7/e;->q0:Lk7/d;

    if-eqz v1, :cond_cc

    invoke-virtual {v1}, Lk7/d;->j()Z

    move-result v1

    if-eqz v1, :cond_cc

    iget-object v1, p0, Lk7/e;->q0:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v1

    if-nez v1, :cond_4b

    goto/16 :goto_cc

    :cond_4b
    iget-object v1, p0, Lk7/e;->q0:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v2

    if-eqz v2, :cond_57

    iget-object v2, v2, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    iput-object v2, p0, Lk7/e;->o0:[J

    :cond_57
    invoke-virtual {v1}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v1

    if-nez v1, :cond_60

    iput-boolean v0, p0, Lk7/e;->l0:Z

    return-void

    :cond_60
    iget-object v1, v1, Lcom/google/android/gms/cast/MediaInfo;->f:Ljava/util/List;

    if-nez v1, :cond_67

    iput-boolean v0, p0, Lk7/e;->l0:Z

    return-void

    :cond_67
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_70
    :goto_70
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_85

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/cast/MediaTrack;

    iget v5, v4, Lcom/google/android/gms/cast/MediaTrack;->b:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_70

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_70

    :cond_85
    iput-object v2, p0, Lk7/e;->n0:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_90
    :goto_90
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/MediaTrack;

    iget v4, v3, Lcom/google/android/gms/cast/MediaTrack;->b:I

    if-ne v4, p1, :cond_90

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_90

    :cond_a4
    iput-object v2, p0, Lk7/e;->m0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_cb

    iget-object p1, p0, Lk7/e;->m0:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f1300a7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v3, Lcom/google/android/gms/cast/MediaTrack;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x1

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-direct/range {v3 .. v13}, Lcom/google/android/gms/cast/MediaTrack;-><init>(JILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Lorg/json/JSONObject;)V

    invoke-virtual {p1, v0, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_cb
    return-void

    :cond_cc
    :goto_cc
    iput-boolean v0, p0, Lk7/e;->l0:Z

    return-void

    :cond_cf
    :goto_cf
    iput-boolean v0, p0, Lk7/e;->l0:Z

    return-void
.end method

.method public final z()V
    .registers 5

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_2b

    sget-object v1, Lk1/b;->a:Lk1/b$a;

    new-instance v1, Lk1/d;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Attempting to get retain instance for fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lk1/e;-><init>(Landroidx/fragment/app/c;Ljava/lang/String;)V

    invoke-static {v1}, Lk1/b;->b(Lk1/e;)V

    invoke-static {p0}, Lk1/b;->a(Landroidx/fragment/app/c;)Lk1/b$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v1, p0, Landroidx/fragment/app/c;->C:Z

    if-eqz v1, :cond_2b

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    :cond_2b
    invoke-super {p0}, Lj1/a;->z()V

    return-void
.end method
