###### Class com.unity3d.scar.adapter.common.g (com.unity3d.scar.adapter.common.g)
.class public final Lcom/unity3d/scar/adapter/common/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V
    .registers 3

    const/4 v0, 0x1

    iput v0, p0, Lcom/unity3d/scar/adapter/common/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/scar/adapter/common/g;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/scar/adapter/common/h;Landroid/app/Activity;)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Lcom/unity3d/scar/adapter/common/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/scar/adapter/common/g;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/unity3d/scar/adapter/common/g;->a:I

    packed-switch v0, :pswitch_data_18

    iget-object v0, p0, Lcom/unity3d/scar/adapter/common/g;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    return-void

    :pswitch_e
    iget-object v0, p0, Lcom/unity3d/scar/adapter/common/g;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/scar/adapter/common/h;

    iget-object v0, v0, Lcom/unity3d/scar/adapter/common/h;->c:Lkb/a;

    invoke-interface {v0}, Lkb/a;->show()V

    return-void

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
