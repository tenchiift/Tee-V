###### Class com.google.android.gms.common.api.internal.f (com.google.android.gms.common.api.internal.f)
.class public final Lcom/google/android/gms/common/api/internal/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Activity must not be null"

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/f;->a:Landroid/app/Activity;

    return-void
.end method
