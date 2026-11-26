###### Class k7.u0 (k7.u0)
.class public final Lk7/u0;
.super Ljava/lang/Object;

# interfaces
.implements Ll7/a;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/u0;->a:Ljava/lang/Object;

    new-instance v0, Lt2/j;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lk7/u0;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/cast/framework/media/MediaNotificationService;Lg4/k;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/u0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lk7/u0;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public f(Landroid/graphics/Bitmap;)V
    .registers 3

    iget-object v0, p0, Lk7/u0;->a:Ljava/lang/Object;

    check-cast v0, Lg4/k;

    iput-object p1, v0, Lg4/k;->c:Ljava/lang/Object;

    iget-object p1, p0, Lk7/u0;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

    iput-object v0, p1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->l:Lg4/k;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c()V

    return-void
.end method
