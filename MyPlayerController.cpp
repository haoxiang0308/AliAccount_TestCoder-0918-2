// Copyright Epic Games, Inc. All Rights Reserved.

#include "MyPlayerController.h"
#include "Engine/World.h"

AMyPlayerController::AMyPlayerController()
{
	// Enable ticking for this component
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::SetupInputComponent()
{
	// Call the base class implementation
	Super::SetupInputComponent();

	// Bind input actions
	if (InputComponent)
	{
		// Example: Bind the "Jump" action
		InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
		InputComponent->BindAction("Jump", IE_Released, this, &AMyPlayerController::StopJumping);

		// Example: Bind the "MoveForward" axis
		InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	}
}

void AMyPlayerController::Jump()
{
	// Add jump logic here
}

void AMyPlayerController::StopJumping()
{
	// Add stop jumping logic here
}

void AMyPlayerController::MoveForward(float Value)
{
	// Add forward movement logic here
}