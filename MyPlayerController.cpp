#include "MyPlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "Components/InputComponent.h"

void AMyPlayerController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Find the owning character and call its movement function
		APawn* const MyPawn = GetPawn();
		if (MyPawn)
		{
			MyPawn->AddMovementInput(MyPawn->GetActorForwardVector(), Value);
		}
	}
}

void AMyPlayerController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Find the owning character and call its movement function
		APawn* const MyPawn = GetPawn();
		if (MyPawn)
		{
			MyPawn->AddMovementInput(MyPawn->GetActorRightVector(), Value);
		}
	}
}

void AMyPlayerController::Jump()
{
	// Find the owning character and call its jump function
	ACharacter* const MyCharacter = Cast<ACharacter>(GetPawn());
	if (MyCharacter)
	{
		MyCharacter->Jump();
	}
}

void AMyPlayerController::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down input to the controller
		AddControllerPitchInput(Value);
	}
}

void AMyPlayerController::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn left/right input to the controller
		AddControllerYawInput(Value);
	}
}

void AMyPlayerController::SetupInputComponent()
{
	// Set up gameplay key bindings
	Super::SetupInputComponent();

	// Bind movement events
	InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);

	// Bind action events
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);

	// Bind look events
	InputComponent->BindAxis("LookUp", this, &AMyPlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyPlayerController::Turn);
}