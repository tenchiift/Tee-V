###### Class rh.v (rh.v)
.class public final synthetic Lrh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .registers 3

    iput p2, p0, Lrh/v;->a:I

    iput-object p1, p0, Lrh/v;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lrh/v;->a:I

    iget-object v1, p0, Lrh/v;->b:Landroid/content/Context;

    packed-switch v0, :pswitch_data_2c

    sget-object v0, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0

    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "cacheDir == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1b
    sget v0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->e:I

    sget-boolean v0, Lvh/m1;->a:Z

    const v0, 0x7f04027c

    invoke-static {v0, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
