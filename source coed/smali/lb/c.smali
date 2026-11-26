###### Class lb.c (lb.c)
.class public abstract Llb/c;
.super Ljava/lang/Object;

# interfaces
.implements Llb/b;

###### Class lb.c.a (lb.c$a)
.class public final Llb/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Llb/a;

.field public final b:Lg4/c;


# direct methods
.method public constructor <init>(Llb/a;Lg4/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llb/c$a;->a:Llb/a;

    iput-object p2, p0, Llb/c$a;->b:Lg4/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Llb/c$a;->b:Lg4/c;

    iget-object v0, v0, Lg4/c;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v1

    iget-object v2, p0, Llb/c$a;->a:Llb/a;

    if-lez v1, :cond_1b

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Llb/a;->onSignalsCollected(Ljava/lang/String;)V

    return-void

    :cond_1b
    const-string v0, ""

    invoke-interface {v2, v0}, Llb/a;->onSignalsCollected(Ljava/lang/String;)V

    return-void
.end method
