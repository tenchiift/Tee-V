###### Class jg.o0 (jg.o0)
.class public final synthetic Ljg/o0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public synthetic constructor <init>(ILstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 3

    iput p1, p0, Ljg/o0;->a:I

    iput-object p2, p0, Ljg/o0;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Ljg/o0;->a:I

    iget-object v1, p0, Ljg/o0;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    packed-switch v0, :pswitch_data_18

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->q(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_10
    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->x()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_10
    .end packed-switch
.end method
