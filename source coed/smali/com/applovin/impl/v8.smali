###### Class com.applovin.impl.v8 (com.applovin.impl.v8)
.class public final synthetic Lcom/applovin/impl/v8;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Lcom/applovin/impl/sdk/m$d;
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcom/applovin/impl/v8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;)V
    .registers 2

    const/4 p1, 0x4

    iput p1, p0, Lcom/applovin/impl/v8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lg6/k;Lg6/n;)V
    .registers 4

    const/4 p1, 0x5

    iput p1, p0, Lcom/applovin/impl/v8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/String;)V
    .registers 3

    const/4 p1, 0x3

    iput p1, p0, Lcom/applovin/impl/v8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Lorg/xml/sax/Attributes;I)I
    .registers 2

    invoke-interface {p0, p1}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lo3/j$f;->a(Ljava/lang/String;)Lo3/j$f;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    return p0
.end method

.method public static c(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1, p2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {p1}, Lcom/applovin/impl/a3;->v(Lcom/applovin/impl/j5;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/v8;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_14

    invoke-interface {p1}, Ld5/b;->S()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->J()V

    return-void

    :pswitch_f
    invoke-interface {p1}, Ld5/b;->h0()V

    return-void

    nop

    :pswitch_data_14
    .packed-switch 0x3
        :pswitch_f
        :pswitch_b
    .end packed-switch
.end method
