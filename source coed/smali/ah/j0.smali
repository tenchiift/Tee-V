###### Class ah.j0 (ah.j0)
.class public final Lah/j0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/j0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    iget v0, p0, Lah/j0;->a:I

    packed-switch v0, :pswitch_data_44

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget v0, p1, Lfg/c;->m:I

    iget v1, p1, Lfg/c;->k:I

    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v0

    iget p1, p1, Lfg/c;->j:I

    const v0, 0x186a0

    mul-int p1, p1, v0

    add-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget v1, p2, Lfg/c;->m:I

    iget v2, p2, Lfg/c;->k:I

    mul-int/lit8 v2, v2, 0x64

    add-int/2addr v2, v1

    iget p2, p2, Lfg/c;->j:I

    mul-int p2, p2, v0

    add-int/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_35
    check-cast p1, Lng/c;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    check-cast p2, Lng/c;

    iget-object p2, p2, Lng/c;->b:Ljava/lang/String;

    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method
