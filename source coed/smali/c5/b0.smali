###### Class c5.b0 (c5.b0)
.class public final synthetic Lc5/b0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Li2/g$b;
.implements Ll5/a$d;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/b0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)J
    .registers 12

    iget-object v0, p0, Lc5/b0;->a:Ljava/lang/Object;

    check-cast v0, Ll5/p;

    iget v1, v0, Ll5/p;->e:I

    int-to-long v1, v1

    mul-long p1, p1, v1

    const-wide/32 v1, 0xf4240

    div-long v3, p1, v1

    iget-wide p1, v0, Ll5/p;->j:J

    const-wide/16 v0, 0x1

    sub-long v7, p1, v0

    const-wide/16 v5, 0x0

    invoke-static/range {v3 .. v8}, Ld7/j0;->l(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lc5/b0;->a:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget v0, v0, Lc5/e1;->e:I

    invoke-interface {p1, v0}, Lc5/g1$b;->n(I)V

    return-void
.end method

.method public onPostMessage(Landroid/webkit/WebView;Li2/d;Landroid/net/Uri;ZLi2/a;)V
    .registers 13

    iget-object v0, p0, Lc5/b0;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/unity3d/services/core/webview/bridge/WebViewBridgeInterface;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/unity3d/services/core/webview/bridge/WebViewBridgeInterface;->onHandleInvocation(Landroid/webkit/WebView;Li2/d;Landroid/net/Uri;ZLi2/a;)V

    return-void
.end method
