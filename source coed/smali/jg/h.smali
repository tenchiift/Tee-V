###### Class jg.h (jg.h)
.class public final synthetic Ljg/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Ljg/h;->a:I

    iput-object p2, p0, Ljg/h;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/h;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ljg/h;->a:I

    iget-object v1, p0, Ljg/h;->c:Ljava/lang/Object;

    iget-object v2, p0, Ljg/h;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_46

    check-cast v2, Lth/m;

    check-cast v1, Lth/m$a;

    iget-object v0, v2, Lth/m;->b:Lth/o;

    invoke-virtual {v0, p1}, Lth/o;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, v1, Lth/m$a;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v0, :cond_1f

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-static {v0, p1, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_1f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_22
    move-object v0, v2

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    check-cast v1, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Lhh/o;

    sget-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    if-eqz p1, :cond_3e

    new-instance v4, Lah/v2;

    const/4 p1, 0x3

    invoke-direct {v4, v1, p1}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const/16 v5, 0xc

    const-string v1, "epg"

    const/16 v2, 0x452

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    goto :goto_43

    :cond_3e
    const-string p1, "epg"

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b(Ljava/lang/String;)V

    :goto_43
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_22
    .end packed-switch
.end method
