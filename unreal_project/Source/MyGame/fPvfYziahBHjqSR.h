// PlayerInputHandler.h
// A class to handle player input in Unreal Engine

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "fPvfYziahBHjqSR.generated.h"

UCLASS()
class AfPvfYziahBHjqSR : public ACharacter
{
    GENERATED_BODY()

public:
    // Sets default values for this character
    AfPvfYziahBHjqSR();

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Movement functions
    UFUNCTION()
    void MoveForward(float Value);

    UFUNCTION()
    void MoveRight(float Value);

    // Rotation functions
    UFUNCTION()
    void Turn(float Rate);

    UFUNCTION()
    void LookUp(float Rate);

    // Action functions
    UFUNCTION()
    void Jump() override;

    UFUNCTION()
    void StopJumping() override;

    // Base turn rates for input sensitivity
    float BaseTurnRate = 45.0f;
    float BaseLookUpRate = 45.0f;
};