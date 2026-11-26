###### Class jg.z0 (jg.z0)
.class public final synthetic Ljg/z0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Landroid/view/KeyEvent$Callback;


# direct methods
.method public synthetic constructor <init>(ILsh/q1;Landroid/app/Activity;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Ljg/z0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljg/z0;->b:I

    iput-object p2, p0, Ljg/z0;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljg/z0;->d:Landroid/view/KeyEvent$Callback;

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Ljg/z0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/z0;->c:Ljava/lang/Object;

    iput p2, p0, Ljg/z0;->b:I

    iput-object p3, p0, Ljg/z0;->d:Landroid/view/KeyEvent$Callback;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Ljg/z0;->a:I

    iget-object v1, p0, Ljg/z0;->d:Landroid/view/KeyEvent$Callback;

    iget-object v2, p0, Ljg/z0;->c:Ljava/lang/Object;

    iget v3, p0, Ljg/z0;->b:I

    packed-switch v0, :pswitch_data_2a

    check-cast v2, Lsh/q1;

    check-cast v1, Landroid/app/Activity;

    sget-object v0, Lkg/f3;->M:Lcg/z;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Lsh/q1;->p(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e
    check-cast v2, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v2, v3, v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->z(ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_1e
    .end packed-switch
.end method
