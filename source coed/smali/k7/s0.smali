###### Class k7.s0 (k7.s0)
.class public final synthetic Lk7/s0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/cast/framework/media/MediaNotificationService;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/s0;->a:Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

    iput p2, p0, Lk7/s0;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lk7/s0;->a:Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

    iget v1, p0, Lk7/s0;->b:I

    invoke-virtual {v0, v1}, Landroid/app/Service;->stopSelf(I)V

    return-void
.end method
