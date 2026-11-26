###### Class androidx.mediarouter.media.x (androidx.mediarouter.media.x)
.class public final synthetic Landroidx/mediarouter/media/x;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Landroidx/mediarouter/media/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, Landroidx/mediarouter/media/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ll5/w;Ld7/x;I)V
    .registers 3

    invoke-interface {p0, p2, p1}, Ll5/w;->c(ILd7/x;)V

    return-void
.end method

.method public static bridge synthetic b()Landroid/view/WindowInsets;
    .registers 1

    sget-object v0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object v0
.end method

.method public static c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic e(Ljava/lang/Object;)Z
    .registers 1

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)V
    .registers 6

    iget v0, p0, Landroidx/mediarouter/media/x;->a:I

    sparse-switch v0, :sswitch_data_2e

    check-cast p1, Ld5/b;

    invoke-interface {p1}, Ld5/b;->f0()V

    return-void

    :sswitch_b
    check-cast p1, Ld5/b;

    invoke-interface {p1}, Ld5/b;->R()V

    invoke-interface {p1}, Ld5/b;->t()V

    return-void

    :sswitch_14
    check-cast p1, Lc5/g1$b;

    invoke-interface {p1}, Lc5/g1$b;->f()V

    return-void

    :sswitch_1a
    check-cast p1, Lc5/g1$b;

    new-instance v0, Lc5/o0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lc5/o0;-><init>(I)V

    new-instance v1, Lc5/m;

    const/4 v2, 0x2

    const/16 v3, 0x3eb

    invoke-direct {v1, v2, v0, v3}, Lc5/m;-><init>(ILjava/lang/Exception;I)V

    invoke-interface {p1, v1}, Lc5/g1$b;->H(Lc5/d1;)V

    return-void

    :sswitch_data_2e
    .sparse-switch
        0x1 -> :sswitch_1a
        0x2 -> :sswitch_14
        0x6 -> :sswitch_b
    .end sparse-switch
.end method
