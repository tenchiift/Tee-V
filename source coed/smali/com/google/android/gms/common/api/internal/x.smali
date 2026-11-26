###### Class com.google.android.gms.common.api.internal.x (com.google.android.gms.common.api.internal.x)
.class public final Lcom/google/android/gms/common/api/internal/x;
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

    iput p2, p0, Lcom/google/android/gms/common/api/internal/x;->a:I

    iput-object p3, p0, Lcom/google/android/gms/common/api/internal/x;->c:Ljava/lang/Object;

    iput p1, p0, Lcom/google/android/gms/common/api/internal/x;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/common/api/internal/x;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/x;->c:Ljava/lang/Object;

    check-cast v0, Ll0/f$a;

    iget-object v0, v0, Ll0/f$a;->a:Lk0/h$d;

    if-eqz v0, :cond_12

    iget v1, p0, Lcom/google/android/gms/common/api/internal/x;->b:I

    invoke-virtual {v0, v1}, Lk0/h$d;->b(I)V

    :cond_12
    return-void

    :pswitch_13
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/x;->c:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    iget v1, p0, Lcom/google/android/gms/common/api/internal/x;->b:I

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/a0;->g(I)V

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
