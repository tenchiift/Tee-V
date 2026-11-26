###### Class com.applovin.impl.sdk.x (com.applovin.impl.sdk.x)
.class public final synthetic Lcom/applovin/impl/sdk/x;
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

    iput p2, p0, Lcom/applovin/impl/sdk/x;->a:I

    iput-object p3, p0, Lcom/applovin/impl/sdk/x;->c:Ljava/lang/Object;

    iput p1, p0, Lcom/applovin/impl/sdk/x;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/sdk/x;->a:I

    packed-switch v0, :pswitch_data_24

    iget-object v0, p0, Lcom/applovin/impl/sdk/x;->c:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/sidesheet/SideSheetBehavior;

    iget-object v1, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior;->p:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_19

    const/4 v2, 0x0

    iget v3, p0, Lcom/applovin/impl/sdk/x;->b:I

    invoke-virtual {v0, v1, v3, v2}, Lcom/google/android/material/sidesheet/SideSheetBehavior;->u(Landroid/view/View;IZ)V

    :cond_19
    return-void

    :pswitch_1a
    iget-object v0, p0, Lcom/applovin/impl/sdk/x;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/j$a;

    iget v1, p0, Lcom/applovin/impl/sdk/x;->b:I

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/j;->b(Lcom/applovin/impl/sdk/j$a;I)V

    return-void

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch
.end method
