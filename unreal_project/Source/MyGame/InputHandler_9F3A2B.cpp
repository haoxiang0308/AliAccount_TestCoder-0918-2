#include "MyGamePlayerController.h"
#include "Engine/World.h"

AMyGamePlayerController::AMyGamePlayerController()
{
	// Enable ticking for this controller
	PrimaryActorTick.bCanEverTick = true;
}

void AMyGamePlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input functions
	check(InputComponent);

	InputComponent->BindAxis("MoveForward", this, &AMyGamePlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyGamePlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AMyGamePlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyGamePlayerController::Turn);
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyGamePlayerController::Jump);
}

void AMyGamePlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Example: Use input values here
	// FVector Direction = FVector(MoveForwardValue, MoveRightValue, 0.0f);
	// GetPawn()->AddMovementInput(Direction, DeltaTime);
}

void AMyGamePlayerController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		MoveForwardValue = Value;
	}
}

void AMyGamePlayerController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		MoveRightValue = Value;
	}
}

void AMyGamePlayerController::LookUp(float Value)
{
	// Add look up/down logic here
}

void AMyGamePlayerController::Turn(float Value)
{
	// Add turn logic here
}

void AMyGamePlayerController::Jump()
{
	// Add jump logic here
}