###### Class k7.z (k7.z)
.class public final Lk7/z;
.super Ljava/lang/Object;

# interfaces
.implements Lk7/d$c;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/common/api/Status;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/Status;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/z;->a:Lcom/google/android/gms/common/api/Status;

    return-void
.end method


# virtual methods
.method public final getStatus()Lcom/google/android/gms/common/api/Status;
    .registers 2

    iget-object v0, p0, Lk7/z;->a:Lcom/google/android/gms/common/api/Status;

    return-object v0
.end method
