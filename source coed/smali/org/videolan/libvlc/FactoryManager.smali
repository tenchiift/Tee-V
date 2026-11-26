###### Class org.videolan.libvlc.FactoryManager (org.videolan.libvlc.FactoryManager)
.class public Lorg/videolan/libvlc/FactoryManager;
.super Ljava/lang/Object;


# static fields
.field private static factories:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/videolan/libvlc/interfaces/IComponentFactory;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/FactoryManager;->factories:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFactory(Ljava/lang/String;)Lorg/videolan/libvlc/interfaces/IComponentFactory;
    .registers 3

    sget-object v0, Lorg/videolan/libvlc/FactoryManager;->factories:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/videolan/libvlc/interfaces/IComponentFactory;

    if-nez v0, :cond_33

    sget-object v0, Lorg/videolan/libvlc/interfaces/IMediaFactory;->factoryId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    new-instance v1, Lorg/videolan/libvlc/MediaFactory;

    invoke-direct {v1}, Lorg/videolan/libvlc/MediaFactory;-><init>()V

    invoke-static {v0, v1}, Lorg/videolan/libvlc/FactoryManager;->registerFactory(Ljava/lang/String;Lorg/videolan/libvlc/interfaces/IComponentFactory;)V

    :cond_1a
    sget-object v0, Lorg/videolan/libvlc/interfaces/ILibVLCFactory;->factoryId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    new-instance v1, Lorg/videolan/libvlc/LibVLCFactory;

    invoke-direct {v1}, Lorg/videolan/libvlc/LibVLCFactory;-><init>()V

    invoke-static {v0, v1}, Lorg/videolan/libvlc/FactoryManager;->registerFactory(Ljava/lang/String;Lorg/videolan/libvlc/interfaces/IComponentFactory;)V

    :cond_2a
    sget-object v0, Lorg/videolan/libvlc/FactoryManager;->factories:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/videolan/libvlc/interfaces/IComponentFactory;

    return-object p0

    :cond_33
    return-object v0
.end method

.method public static registerFactory(Ljava/lang/String;Lorg/videolan/libvlc/interfaces/IComponentFactory;)V
    .registers 3

    sget-object v0, Lorg/videolan/libvlc/FactoryManager;->factories:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
