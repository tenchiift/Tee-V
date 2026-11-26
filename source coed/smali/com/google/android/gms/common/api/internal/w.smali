###### Class com.google.android.gms.common.api.internal.w (com.google.android.gms.common.api.internal.w)
.class public final Lcom/google/android/gms/common/api/internal/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/gms/common/api/internal/w;->a:I

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/w;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/common/api/internal/w;->a:I

    packed-switch v0, :pswitch_data_16

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/w;->b:Ljava/lang/Object;

    check-cast v0, Ll7/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ll7/i;->j(Z)V

    return-void

    :pswitch_e
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/w;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/a0;->f()V

    return-void

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
