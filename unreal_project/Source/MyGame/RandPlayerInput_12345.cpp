#include "MyPlayerController.h"

AMyPlayerController::AMyPlayerController()
{
	// Set this pawn to call Tick() every frame.
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input actions
	InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AMyPlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyPlayerController::Turn);
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
}

void AMyPlayerController::MoveForward(float Value)
{
	MoveForwardValue = Value;
	// Add actual movement logic here
}

void AMyPlayerController::MoveRight(float Value)
{
	MoveRightValue = Value;
	// Add actual movement logic here
}

void AMyPlayerController::LookUp(float Value)
{
	// Add camera look up logic here
}

void AMyPlayerController::Turn(float Value)
{
	// Add camera turn logic here
}

void AMyPlayerController::Jump()
{
	// Add jump logic here
}