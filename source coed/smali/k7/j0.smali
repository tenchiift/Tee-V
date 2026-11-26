###### Class k7.j0 (k7.j0)
.class public final Lk7/j0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:Lk7/l0;

.field public final synthetic b:Lk7/l0;

.field public final synthetic c:Lk7/e;


# direct methods
.method public constructor <init>(Lk7/e;Lk7/l0;Lk7/l0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/j0;->c:Lk7/e;

    iput-object p2, p0, Lk7/j0;->a:Lk7/l0;

    iput-object p3, p0, Lk7/j0;->b:Lk7/l0;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 13

    iget-object p1, p0, Lk7/j0;->c:Lk7/e;

    iget-boolean p2, p1, Lk7/e;->l0:Z

    const/4 v0, 0x0

    if-nez p2, :cond_11

    iget-object p2, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    if-eqz p2, :cond_10a

    invoke-virtual {p2}, Landroid/app/Dialog;->cancel()V

    iput-object v0, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    return-void

    :cond_11
    iget-object p2, p1, Lk7/e;->q0:Lk7/d;

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lk7/d;->j()Z

    move-result v1

    if-nez v1, :cond_26

    iget-object p2, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    if-eqz p2, :cond_10a

    invoke-virtual {p2}, Landroid/app/Dialog;->cancel()V

    iput-object v0, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    return-void

    :cond_26
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lk7/j0;->a:Lk7/l0;

    iget v3, v2, Lk7/l0;->b:I

    if-ltz v3, :cond_40

    invoke-virtual {v2}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v4

    if-ge v3, v4, :cond_40

    iget v3, v2, Lk7/l0;->b:I

    invoke-virtual {v2, v3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaTrack;

    goto :goto_41

    :cond_40
    move-object v2, v0

    :goto_41
    if-eqz v2, :cond_52

    iget-wide v2, v2, Lcom/google/android/gms/cast/MediaTrack;->a:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_52

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_52
    iget-object v2, p0, Lk7/j0;->b:Lk7/l0;

    iget v3, v2, Lk7/l0;->b:I

    if-ltz v3, :cond_67

    invoke-virtual {v2}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v4

    if-ge v3, v4, :cond_67

    iget v3, v2, Lk7/l0;->b:I

    invoke-virtual {v2, v3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaTrack;

    goto :goto_68

    :cond_67
    move-object v2, v0

    :goto_68
    if-eqz v2, :cond_73

    iget-wide v2, v2, Lcom/google/android/gms/cast/MediaTrack;->a:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_73
    iget-object v2, p1, Lk7/e;->o0:[J

    const/4 v3, 0x0

    if-eqz v2, :cond_cc

    array-length v4, v2

    if-lez v4, :cond_cc

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, p1, Lk7/e;->n0:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_87
    if-ge v7, v6, :cond_9b

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcom/google/android/gms/cast/MediaTrack;

    iget-wide v8, v8, Lcom/google/android/gms/cast/MediaTrack;->a:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_87

    :cond_9b
    iget-object v5, p1, Lk7/e;->m0:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_a2
    if-ge v7, v6, :cond_b6

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcom/google/android/gms/cast/MediaTrack;

    iget-wide v8, v8, Lcom/google/android/gms/cast/MediaTrack;->a:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    :cond_b6
    array-length v5, v2

    const/4 v6, 0x0

    :goto_b8
    if-ge v6, v5, :cond_cc

    aget-wide v7, v2, v6

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_c9

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c9
    add-int/lit8 v6, v6, 0x1

    goto :goto_b8

    :cond_cc
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [J

    :goto_d2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_e7

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    aput-wide v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_d2

    :cond_e7
    invoke-static {v2}, Ljava/util/Arrays;->sort([J)V

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p2}, Lk7/d;->A()Z

    move-result v1

    if-nez v1, :cond_f9

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    goto :goto_101

    :cond_f9
    new-instance v1, Lk7/j;

    invoke-direct {v1, p2, v2}, Lk7/j;-><init>(Lk7/d;[J)V

    invoke-static {v1}, Lk7/d;->B(Lk7/d0;)V

    :goto_101
    iget-object p2, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    if-eqz p2, :cond_10a

    invoke-virtual {p2}, Landroid/app/Dialog;->cancel()V

    iput-object v0, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    :cond_10a
    return-void
.end method
