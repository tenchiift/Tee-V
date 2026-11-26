###### Class com.google.android.gms.common.api.internal.d1 (com.google.android.gms.common.api.internal.d1)
.class public final Lcom/google/android/gms/common/api/internal/d1;
.super Ljava/lang/Object;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/common/api/internal/BasePendingResult;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/common/api/internal/BasePendingResult;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/d1;->a:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    return-void
.end method


# virtual methods
.method public final finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/d1;->a:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g:Lr7/h;

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->j(Lr7/h;)V

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method
