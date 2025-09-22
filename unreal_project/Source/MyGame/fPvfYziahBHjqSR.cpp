// PlayerInputHandler.cpp
// A class to handle player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Pawn.h"
#include "Components/InputComponent.h"
#include "fPvfYziahBHjqSR.h"

// Constructor
AfPvfYziahBHjqSR::AfPvfYziahBHjqSR()
{
    // Set this actor to call Tick() every frame. You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void AfPvfYziahBHjqSR::BeginPlay()
{
    Super::BeginPlay();
}

// Called every frame
void AfPvfYziahBHjqSR::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Setup player input bindings
void AfPvfYziahBHjqSR::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);

    // Bind movement events
    PlayerInputComponent->BindAxis("MoveForward", this, &AfPvfYziahBHjqSR::MoveForward);
    PlayerInputComponent->BindAxis("MoveRight", this, &AfPvfYziahBHjqSR::MoveRight);
    
    // Bind rotation events
    PlayerInputComponent->BindAxis("Turn", this, &AfPvfYziahBHjqSR::Turn);
    PlayerInputComponent->BindAxis("LookUp", this, &AfPvfYziahBHjqSR::LookUp);
    
    // Bind action events
    PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &AfPvfYziahBHjqSR::Jump);
    PlayerInputComponent->BindAction("Jump", IE_Released, this, &AfPvfYziahBHjqSR::StopJumping);
}

// Movement functions
void AfPvfYziahBHjqSR::MoveForward(float Value)
{
    if ((Controller != nullptr) && (Value != 0.0f))
    {
        // Find out which way is forward
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get forward vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        AddMovementInput(Direction, Value);
    }
}

void AfPvfYziahBHjqSR::MoveRight(float Value)
{
    if ((Controller != nullptr) && (Value != 0.0f))
    {
        // Find out which way is right
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get right vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
        AddMovementInput(Direction, Value);
    }
}

// Rotation functions
void AfPvfYziahBHjqSR::Turn(float Rate)
{
    // Calculate delta for this frame from the rate information
    AddControllerYawInput(Rate * BaseTurnRate * GetWorld()->GetDeltaSeconds());
}

void AfPvfYziahBHjqSR::LookUp(float Rate)
{
    // Calculate delta for this frame from the rate information
    AddControllerPitchInput(Rate * BaseLookUpRate * GetWorld()->GetDeltaSeconds());
}

// Action functions
void AfPvfYziahBHjqSR::Jump()
{
    bPressedJump = true;
}

void AfPvfYziahBHjqSR::StopJumping()
{
    bPressedJump = false;
}