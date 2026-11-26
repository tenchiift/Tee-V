###### Class a3.c (a3.c)
.class public final synthetic La3/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/transition/g$g;
.implements Lq/a;
.implements Lcom/google/android/material/textfield/TextInputLayout$f;
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, La3/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;)V
    .registers 2

    const/16 p1, 0xa

    iput p1, p0, La3/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lc5/f1;)V
    .registers 3

    const/16 p1, 0x9

    iput p1, p0, La3/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lcom/google/android/exoplayer2/Format;Lf5/h;)V
    .registers 4

    const/16 p1, 0x8

    iput p1, p0, La3/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(III)I
    .registers 3

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/x5;->f(I)I

    move-result p0

    mul-int p0, p0, p1

    add-int/2addr p0, p2

    return p0
.end method

.method public static b(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)Lcom/applovin/impl/z4;
    .registers 4

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/applovin/impl/z4;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/applovin/impl/z4;

    move-result-object p0

    return-object p0
.end method

.method public static d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(ILandroid/app/Activity;Ljava/lang/Number;)V
    .registers 4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, p2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {p1}, Lcom/applovin/impl/sdk/ad/b;->E(Lcom/applovin/impl/j5;)Lcom/applovin/impl/h1;

    move-result-object p1

    return-object p1
.end method

.method public c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V
    .registers 4

    invoke-interface {p1}, Landroidx/transition/g$f;->a()V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, La3/c;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_1a

    invoke-interface {p1}, Ld5/b;->o()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->e0()V

    return-void

    :pswitch_f
    invoke-interface {p1}, Ld5/b;->G()V

    invoke-interface {p1}, Ld5/b;->y()V

    invoke-interface {p1}, Ld5/b;->p()V

    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x8
        :pswitch_f
        :pswitch_b
    .end packed-switch
.end method
