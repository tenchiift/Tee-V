###### Class rh.u (rh.u)
.class public final Lrh/u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/u;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget-object v0, p0, Lrh/u;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getVideoPreview()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_11

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    goto :goto_11

    :catch_f
    move-exception v0

    goto :goto_63

    :cond_11
    :goto_11
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getPoster()Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_24

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getPosterAllowedAlways()Z

    move-result v3

    if-eqz v3, :cond_1f

    const/4 v3, 0x4

    goto :goto_21

    :cond_1f
    const/16 v3, 0x8

    :goto_21
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_24
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->A:Landroid/widget/TextView;

    if-eqz v2, :cond_62

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v3, :cond_62

    invoke-virtual {v3}, Ltg/h;->g()Lcc/o;

    move-result-object v3

    if-eqz v3, :cond_62

    new-instance v4, Lqg/a;

    iget-object v5, v3, Lcc/o;->a:Ljava/lang/Object;

    iget-object v6, v3, Lcc/o;->b:Ljava/lang/Object;

    move-object v7, v5

    new-instance v5, Lcc/j;

    invoke-direct {v5, v7, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v3, v3, Lcc/o;->c:Ljava/lang/Object;

    move-object v7, v3

    check-cast v7, Ljava/lang/Double;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v3, :cond_4d

    invoke-virtual {v3}, Ltg/h;->c()Ljava/lang/Integer;

    move-result-object v3

    move-object v9, v3

    goto :goto_4e

    :cond_4d
    move-object v9, v1

    :goto_4e
    const/4 v11, 0x0

    const/16 v12, 0x3ea

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v12}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v4, v0}, Lqg/a;->a(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_62} :catch_f

    :cond_62
    return-void

    :goto_63
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
