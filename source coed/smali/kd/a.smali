###### Class kd.a (kd.a)
.class public interface abstract Lkd/a;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class kd.a.C0262a (kd.a$a)
.class public final Lkd/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static synthetic a(Lkd/a;Ljava/util/HashMap;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lkd/a;->a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;

    move-result-object p0

    return-object p0
.end method
