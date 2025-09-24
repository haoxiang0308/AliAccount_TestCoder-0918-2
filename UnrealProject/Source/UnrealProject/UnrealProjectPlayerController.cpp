#include "UnrealProjectPlayerController.h"
#include "GameFramework/Pawn.h"
#include "Components/InputComponent.h"

void AUnrealProjectPlayerController::MoveForward(float Value)
{
    if (GetPawn() && Value != 0.0f)
    {
        GetPawn()->AddMovementInput(GetPawn()->GetActorForwardVector(), Value);
    }
}

void AUnrealProjectPlayerController::MoveRight(float Value)
{
    if (GetPawn() && Value != 0.0f)
    {
        GetPawn()->AddMovementInput(GetPawn()->GetActorRightVector(), Value);
    }
}

void AUnrealProjectPlayerController::Jump()
{
    if (GetPawn())
    {
        GetPawn()->Jump();
    }
}

void AUnrealProjectPlayerController::StopJump()
{
    if (GetPawn())
    {
        GetPawn()->StopJumping();
    }
}

void AUnrealProjectPlayerController::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
    {
        // Bind axis mappings
        PlayerInputComponent->BindAxis("MoveForward", this, &AUnrealProjectPlayerController::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &AUnrealProjectPlayerController::MoveRight);

        // Bind action mappings
        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &AUnrealProjectPlayerController::Jump);
        PlayerInputComponent->BindAction("Jump", IE_Released, this, &AUnrealProjectPlayerController::StopJump);

        CachedInputComponent = PlayerInputComponent;
    }
}