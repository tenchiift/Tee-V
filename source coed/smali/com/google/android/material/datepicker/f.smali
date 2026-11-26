###### Class com.google.android.material.datepicker.f (com.google.android.material.datepicker.f)
.class public final Lcom/google/android/material/datepicker/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .registers 4

    iput p2, p0, Lcom/google/android/material/datepicker/f;->a:I

    iput-object p3, p0, Lcom/google/android/material/datepicker/f;->c:Ljava/lang/Object;

    iput p1, p0, Lcom/google/android/material/datepicker/f;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/google/android/material/datepicker/f;->a:I

    packed-switch v0, :pswitch_data_3e

    iget-object v0, p0, Lcom/google/android/material/datepicker/f;->c:Ljava/lang/Object;

    check-cast v0, Li7/b0;

    iget v1, p0, Lcom/google/android/material/datepicker/f;->b:I

    iget-object v2, v0, Li7/b0;->a:Li7/c0;

    const/4 v3, 0x3

    iput v3, v2, Li7/c0;->E:I

    iget-object v2, v2, Li7/c0;->D:Ljava/util/List;

    monitor-enter v2

    :try_start_13
    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    iget-object v0, v0, Li7/c0;->D:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li7/w0;

    invoke-virtual {v3, v1}, Li7/w0;->c(I)V

    goto :goto_1b

    :catchall_2b
    move-exception v0

    goto :goto_2f

    :cond_2d
    monitor-exit v2

    return-void

    :goto_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_13 .. :try_end_30} :catchall_2b

    throw v0

    :pswitch_31
    iget-object v0, p0, Lcom/google/android/material/datepicker/f;->c:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/datepicker/g;

    iget-object v0, v0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/google/android/material/datepicker/f;->b:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->p0(I)V

    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_31
    .end packed-switch
.end method
