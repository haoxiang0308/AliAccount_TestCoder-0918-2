// PlayerInputHandler_6223a3bf.cpp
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
    PlayerInputHandler();
    
    // Destructor
    ~PlayerInputHandler();
    
    // Initialize input bindings
    void InitializeInput(class APlayerController* PlayerController);
    
    // Movement input functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    
    // Look input functions
    void Turn(float Value);
    void LookUp(float Value);
    
    // Action input functions
    void Jump();
    void StopJumping();
    void SprintStart();
    void SprintStop();
    
private:
    // Reference to the player character
    class ACharacter* PlayerCharacter;
    
    // Reference to the player controller
    class APlayerController* PlayerController;
    
    // Movement properties
    float MoveForwardValue;
    float MoveRightValue;
    bool bIsSprinting;
};

// Constructor implementation
PlayerInputHandler::PlayerInputHandler()
    : PlayerCharacter(nullptr)
    , PlayerController(nullptr)
    , MoveForwardValue(0.0f)
    , MoveRightValue(0.0f)
    , bIsSprinting(false)
{
}

// Destructor implementation
PlayerInputHandler::~PlayerInputHandler()
{
}

// Initialize input bindings
void PlayerInputHandler::InitializeInput(APlayerController* InPlayerController)
{
    if (!InPlayerController)
        return;
        
    PlayerController = InPlayerController;
    PlayerCharacter = Cast<ACharacter>(PlayerController->GetPawn());
    
    // Bind input actions
    PlayerController->InputComponent->BindAxis("MoveForward", this, &PlayerInputHandler::MoveForward);
    PlayerController->InputComponent->BindAxis("MoveRight", this, &PlayerInputHandler::MoveRight);
    PlayerController->InputComponent->BindAxis("Turn", this, &PlayerInputHandler::Turn);
    PlayerController->InputComponent->BindAxis("LookUp", this, &PlayerInputHandler::LookUp);
    
    PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &PlayerInputHandler::Jump);
    PlayerController->InputComponent->BindAction("Jump", IE_Released, this, &PlayerInputHandler::StopJumping);
    PlayerController->InputComponent->BindAction("Sprint", IE_Pressed, this, &PlayerInputHandler::SprintStart);
    PlayerController->InputComponent->BindAction("Sprint", IE_Released, this, &PlayerInputHandler::SprintStop);
}

// Movement forward/backward
void PlayerInputHandler::MoveForward(float Value)
{
    MoveForwardValue = Value;
    
    if (PlayerCharacter && Value != 0.0f)
    {
        // Find forward direction
        FRotator Rotation = PlayerCharacter->GetControlRotation();
        FRotator YawRotation(0, Rotation.Yaw, 0);
        
        // Get forward vector
        FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        
        // Apply movement
        PlayerCharacter->AddMovementInput(Direction, Value);
    }
}

// Movement right/left
void PlayerInputHandler::MoveRight(float Value)
{
    MoveRightValue = Value;
    
    if (PlayerCharacter && Value != 0.0f)
    {
        // Find right direction
        FRotator Rotation = PlayerCharacter->GetControlRotation();
        FRotator YawRotation(0, Rotation.Yaw, 0);
        
        // Get right vector
        FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
        
        // Apply movement
        PlayerCharacter->AddMovementInput(Direction, Value);
    }
}

// Turn (horizontal look)
void PlayerInputHandler::Turn(float Value)
{
    if (PlayerCharacter && Value != 0.0f)
    {
        PlayerCharacter->AddControllerYawInput(Value);
    }
}

// Look up/down (vertical look)
void PlayerInputHandler::LookUp(float Value)
{
    if (PlayerCharacter && Value != 0.0f)
    {
        PlayerCharacter->AddControllerPitchInput(Value);
    }
}

// Jump action
void PlayerInputHandler::Jump()
{
    if (PlayerCharacter)
    {
        PlayerCharacter->Jump();
    }
}

// Stop jumping
void PlayerInputHandler::StopJumping()
{
    if (PlayerCharacter)
    {
        PlayerCharacter->StopJumping();
    }
}

// Start sprinting
void PlayerInputHandler::SprintStart()
{
    bIsSprinting = true;
    // Sprinting logic would go here
    // For example, modifying character's max walk speed
}

// Stop sprinting
void PlayerInputHandler::SprintStop()
{
    bIsSprinting = false;
    // Reset sprinting logic would go here
}