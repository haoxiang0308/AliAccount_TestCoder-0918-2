#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "Components/InputComponent.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
    {
        // Set up gameplay key bindings
        PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MoveForwardValue = Value;
        // Add movement in the forward direction
        AddMovementInput(GetActorForwardVector(), Value);
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MoveRightValue = Value;
        // Add movement in the right direction
        AddMovementInput(GetActorRightVector(), Value);
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        AddControllerPitchInput(Value);
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        AddControllerYawInput(Value);
    }
}

void APlayerInputHandler::Jump()
{
    // Handle jump input
    ACharacter* Character = Cast<ACharacter>(GetPawn());
    if (Character)
    {
        Character->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Handle fire input
    // Add your firing logic here
}