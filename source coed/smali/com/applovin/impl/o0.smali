###### Class com.applovin.impl.o0 (com.applovin.impl.o0)
.class public Lcom/applovin/impl/o0;
.super Lcom/applovin/impl/k5;


# instance fields
.field private final g:Ljava/lang/String;

.field private final h:Lcom/applovin/impl/sdk/network/a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;)V
    .registers 5

    const-string v0, "CommunicatorRequestTask"

    invoke-direct {p0, v0, p3, p1}, Lcom/applovin/impl/k5;-><init>(Ljava/lang/String;Lcom/applovin/impl/sdk/l;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/applovin/impl/o0;->g:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/impl/o0;->h:Lcom/applovin/impl/sdk/network/a;

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/o0;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o0;->g:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic b(Lcom/applovin/impl/o0;)Lcom/applovin/impl/sdk/network/a;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o0;->h:Lcom/applovin/impl/sdk/network/a;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/applovin/impl/k5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object v0

    new-instance v1, Lcom/applovin/impl/o0$a;

    iget-object v2, p0, Lcom/applovin/impl/o0;->h:Lcom/applovin/impl/sdk/network/a;

    iget-object v3, p0, Lcom/applovin/impl/k5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p0}, Lcom/applovin/impl/k5;->d()Z

    move-result v4

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/applovin/impl/o0$a;-><init>(Lcom/applovin/impl/o0;Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;Z)V

    invoke-virtual {v0, v1}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;)V

    return-void
.end method

###### Class com.applovin.impl.o0.a (com.applovin.impl.o0$a)
.class Lcom/applovin/impl/o0$a;
.super Lcom/applovin/impl/o6;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic n:Lcom/applovin/impl/o0;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/o0;Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;Z)V
    .registers 5

    iput-object p1, p0, Lcom/applovin/impl/o0$a;->n:Lcom/applovin/impl/o0;

    invoke-direct {p0, p2, p3, p4}, Lcom/applovin/impl/o6;-><init>(Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;Z)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V
    .registers 5

    check-cast p4, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/applovin/impl/o0$a;->a(Ljava/lang/String;ILjava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;Lorg/json/JSONObject;)V
    .registers 12

    iget-object p1, p0, Lcom/applovin/impl/k5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->u()Lcom/applovin/impl/sdk/k;

    move-result-object v0

    iget-object p1, p0, Lcom/applovin/impl/o0$a;->n:Lcom/applovin/impl/o0;

    invoke-static {p1}, Lcom/applovin/impl/o0;->a(Lcom/applovin/impl/o0;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/applovin/impl/o0$a;->n:Lcom/applovin/impl/o0;

    invoke-static {p1}, Lcom/applovin/impl/o0;->b(Lcom/applovin/impl/o0;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    move v3, p2

    move-object v5, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/applovin/impl/sdk/k;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;Z)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/String;Ljava/lang/Object;I)V
    .registers 4

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2, p3}, Lcom/applovin/impl/o0$a;->a(Ljava/lang/String;Lorg/json/JSONObject;I)V

    return-void
.end method

.method public a(Ljava/lang/String;Lorg/json/JSONObject;I)V
    .registers 11

    iget-object p1, p0, Lcom/applovin/impl/k5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->u()Lcom/applovin/impl/sdk/k;

    move-result-object v0

    iget-object p1, p0, Lcom/applovin/impl/o0$a;->n:Lcom/applovin/impl/o0;

    invoke-static {p1}, Lcom/applovin/impl/o0;->a(Lcom/applovin/impl/o0;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/applovin/impl/o0$a;->n:Lcom/applovin/impl/o0;

    invoke-static {p1}, Lcom/applovin/impl/o0;->b(Lcom/applovin/impl/o0;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v4, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/applovin/impl/sdk/k;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;Z)V

    return-void
.end method
