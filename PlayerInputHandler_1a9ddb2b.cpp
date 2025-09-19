// PlayerInputHandler.cpp
// A class to handle player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "InputCoreTypes.h"
#include "Engine/World.h"

// Player input handler class
class PlayerInputHandler
{
public:
    // Constructor
    PlayerInputHandler(class APlayerController* InPlayerController)
        : PlayerController(InPlayerController)
    {
    }

    // Bind input actions
    void BindInputActions()
    {
        if (PlayerController)
        {
            // Bind movement inputs
            PlayerController->InputComponent->BindAxis("MoveForward", this, &PlayerInputHandler::MoveForward);
            PlayerController->InputComponent->BindAxis("MoveRight", this, &PlayerInputHandler::MoveRight);
            
            // Bind look inputs
            PlayerController->InputComponent->BindAxis("Turn", this, &PlayerInputHandler::Turn);
            PlayerController->InputComponent->BindAxis("LookUp", this, &PlayerInputHandler::LookUp);
            
            // Bind action inputs
            PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &PlayerInputHandler::JumpPressed);
            PlayerController->InputComponent->BindAction("Jump", IE_Released, this, &PlayerInputHandler::JumpReleased);
            
            PlayerController->InputComponent->BindAction("Crouch", IE_Pressed, this, &PlayerInputHandler::CrouchPressed);
            PlayerController->InputComponent->BindAction("Sprint", IE_Pressed, this, &PlayerInputHandler::SprintPressed);
            PlayerController->InputComponent->BindAction("Sprint", IE_Released, this, &PlayerInputHandler::SprintReleased);
        }
    }

    // Movement functions
    void MoveForward(float Value)
    {
        if (PlayerController && Value != 0.0f)
        {
            // Find the owning character
            APawn* Pawn = PlayerController->GetPawn();
            if (Pawn)
            {
                // Get forward direction
                FRotator Rotation = Pawn->GetActorRotation();
                FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::X);
                Direction.Z = 0.0f; // Keep movement horizontal
                Direction.Normalize();
                
                // Apply movement
                Pawn->AddMovementInput(Direction, Value);
            }
        }
    }

    void MoveRight(float Value)
    {
        if (PlayerController && Value != 0.0f)
        {
            // Find the owning character
            APawn* Pawn = PlayerController->GetPawn();
            if (Pawn)
            {
                // Get right direction
                FRotator Rotation = Pawn->GetActorRotation();
                FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::Y);
                Direction.Z = 0.0f; // Keep movement horizontal
                Direction.Normalize();
                
                // Apply movement
                Pawn->AddMovementInput(Direction, Value);
            }
        }
    }

    // Look functions
    void Turn(float Value)
    {
        if (PlayerController && Value != 0.0f)
        {
            APawn* Pawn = PlayerController->GetPawn();
            if (Pawn)
            {
                Pawn->AddControllerYawInput(Value);
            }
        }
    }

    void LookUp(float Value)
    {
        if (PlayerController && Value != 0.0f)
        {
            APawn* Pawn = PlayerController->GetPawn();
            if (Pawn)
            {
                Pawn->AddControllerPitchInput(Value);
            }
        }
    }

    // Action functions
    void JumpPressed()
    {
        APawn* Pawn = PlayerController->GetPawn();
        if (Pawn)
        {
            Pawn->Jump();
        }
    }

    void JumpReleased()
    {
        APawn* Pawn = PlayerController->GetPawn();
        if (Pawn)
        {
            Pawn->StopJumping();
        }
    }

    void CrouchPressed()
    {
        APawn* Pawn = PlayerController->GetPawn();
        if (Pawn)
        {
            Pawn->Crouch();
        }
    }

    void SprintPressed()
    {
        // Sprinting logic would go here
        // This is typically handled in the character class
    }

    void SprintReleased()
    {
        // Stop sprinting logic would go here
    }

private:
    // Reference to the player controller
    class APlayerController* PlayerController;
};