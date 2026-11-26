###### Class w6.b (w6.b)
.class public final Lw6/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I


# direct methods
.method public constructor <init>(IIIII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw6/b;->a:I

    iput p2, p0, Lw6/b;->b:I

    iput p3, p0, Lw6/b;->c:I

    iput p4, p0, Lw6/b;->d:I

    iput p5, p0, Lw6/b;->e:I

    return-void
.end method

.method public static a(Ljava/lang/String;)Lw6/b;
    .registers 10

    const-string v0, "Format:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ld7/a;->b(Z)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-static {p0, v0}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    :goto_1b
    array-length v3, p0

    if-ge v2, v3, :cond_6d

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_7c

    :goto_32
    const/4 v3, -0x1

    goto :goto_5f

    :sswitch_34
    const-string v8, "style"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    goto :goto_32

    :cond_3d
    const/4 v3, 0x3

    goto :goto_5f

    :sswitch_3f
    const-string v8, "start"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_48

    goto :goto_32

    :cond_48
    const/4 v3, 0x2

    goto :goto_5f

    :sswitch_4a
    const-string v8, "text"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_53

    goto :goto_32

    :cond_53
    const/4 v3, 0x1

    goto :goto_5f

    :sswitch_55
    const-string v8, "end"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5e

    goto :goto_32

    :cond_5e
    const/4 v3, 0x0

    :goto_5f
    packed-switch v3, :pswitch_data_8e

    goto :goto_6a

    :pswitch_63
    move v6, v2

    goto :goto_6a

    :pswitch_65
    move v4, v2

    goto :goto_6a

    :pswitch_67
    move v7, v2

    goto :goto_6a

    :pswitch_69
    move v5, v2

    :goto_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_6d
    if-eq v4, v0, :cond_7a

    if-eq v5, v0, :cond_7a

    if-eq v7, v0, :cond_7a

    new-instance v3, Lw6/b;

    array-length v8, p0

    invoke-direct/range {v3 .. v8}, Lw6/b;-><init>(IIIII)V

    return-object v3

    :cond_7a
    const/4 p0, 0x0

    return-object p0

    :sswitch_data_7c
    .sparse-switch
        0x188db -> :sswitch_55
        0x36452d -> :sswitch_4a
        0x68ac462 -> :sswitch_3f
        0x68b1db1 -> :sswitch_34
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_69
        :pswitch_67
        :pswitch_65
        :pswitch_63
    .end packed-switch
.end method
