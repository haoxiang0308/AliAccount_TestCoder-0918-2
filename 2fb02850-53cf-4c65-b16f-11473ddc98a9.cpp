// 2fb02850-53cf-4c65-b16f-11473ddc98a9.cpp : This file was randomly generated.

#include "MyPlayerController.h"

AMyPlayerController::AMyPlayerController()
{
	// Enable ticking for this controller
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::SetupInputComponent()
{
	// Call the base class implementation
	Super::SetupInputComponent();

	// Bind input functions to input actions/events
	InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AMyPlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyPlayerController::Turn);
}

void AMyPlayerController::MoveForward(float Value)
{
	// Store the input value
	MoveForwardInput = Value;
	// Add your movement logic here
	// e.g., GetPawn()->AddMovementInput(GetPawn()->GetActorForwardVector(), Value);
}

void AMyPlayerController::MoveRight(float Value)
{
	// Store the input value
	MoveRightInput = Value;
	// Add your movement logic here
	// e.g., GetPawn()->AddMovementInput(GetPawn()->GetActorRightVector(), Value);
}

void AMyPlayerController::LookUp(float Value)
{
	// Add your look up/down logic here
	// e.g., AddControllerPitchInput(Value);
}

void AMyPlayerController::Turn(float Value)
{
	// Add your turn logic here
	// e.g., AddControllerYawInput(Value);
}