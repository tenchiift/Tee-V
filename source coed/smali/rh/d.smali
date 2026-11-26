###### Class rh.d (rh.d)
.class public final Lrh/d;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# instance fields
.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/d;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lrh/d;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final onSuccess()V
    .registers 3

    iget-object v0, p0, Lrh/d;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
