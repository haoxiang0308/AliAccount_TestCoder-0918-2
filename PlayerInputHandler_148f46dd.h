// PlayerInputHandler_148f46dd.h
// A custom class for handling player input in Unreal Engine

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler_148f46dd.generated.h"

UCLASS()
class APlayerInputHandler : public AActor
{
    GENERATED_BODY()

public:
    // Constructor
    APlayerInputHandler();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

private:
    // Setup input bindings
    void SetupInputBindings();

    // Input action handlers
    UFUNCTION()
    void OnJumpPressed();

    UFUNCTION()
    void OnJumpReleased();

    // Input axis handlers
    UFUNCTION()
    void OnMoveForward(float Value);

    UFUNCTION()
    void OnMoveRight(float Value);

    UFUNCTION()
    void OnTurn(float Value);

    UFUNCTION()
    void OnLookUp(float Value);
};