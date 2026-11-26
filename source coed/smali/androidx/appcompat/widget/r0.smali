###### Class androidx.appcompat.widget.r0 (androidx.appcompat.widget.r0)
.class public final synthetic Landroidx/appcompat/widget/r0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/appcompat/widget/r0;->a:I

    iput-object p1, p0, Landroidx/appcompat/widget/r0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Landroidx/appcompat/widget/r0;->a:I

    iget-object v1, p0, Landroidx/appcompat/widget/r0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_34

    check-cast v1, Lsh/b3;

    invoke-virtual {v1}, Lsh/b3;->b()V

    return-void

    :pswitch_d
    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->j:I

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x0

    iput-boolean v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->h:Z

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->a()V

    :cond_1d
    return-void

    :pswitch_1e
    check-cast v1, Lcom/unity3d/ads/InitializationListener;

    invoke-static {v1}, Lcom/unity3d/services/core/properties/SdkProperties;->e(Lcom/unity3d/ads/InitializationListener;)V

    return-void

    :pswitch_24
    check-cast v1, Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    if-nez v0, :cond_2c

    const/4 v0, 0x0

    goto :goto_2e

    :cond_2c
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar$f;->b:Landroidx/appcompat/view/menu/j;

    :goto_2e
    if-eqz v0, :cond_33

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/j;->collapseActionView()Z

    :cond_33
    return-void

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_24
        :pswitch_1e
        :pswitch_d
    .end packed-switch
.end method
