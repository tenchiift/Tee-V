###### Class com.applovin.impl.dc (com.applovin.impl.dc)
.class public final synthetic Lcom/applovin/impl/dc;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/dc;->a:I

    iput-object p1, p0, Lcom/applovin/impl/dc;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/dc;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object p1, p0, Lcom/applovin/impl/dc;->b:Ljava/lang/Object;

    check-cast p1, Lsh/b0;

    iget v0, p1, Lsh/b0;->b:I

    iget v1, p1, Lsh/b0;->d:I

    sub-int/2addr v0, v1

    iput v0, p1, Lsh/b0;->b:I

    invoke-virtual {p1}, Lsh/b0;->d()V

    return-void

    :pswitch_14
    iget-object v0, p0, Lcom/applovin/impl/dc;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    invoke-static {v0, p1}, Lcom/applovin/impl/y1;->a(Lcom/applovin/impl/y1;Landroid/view/View;)V

    return-void

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
