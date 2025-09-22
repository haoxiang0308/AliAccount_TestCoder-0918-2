// PlayerInputHandler.cpp
#include "PlayerInputHandler.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/Controller.h"
#include "GameFramework/Character.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Set this controller to call Tick() every frame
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

	// Bind input actions
	InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
	InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
	InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);

	InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
	InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::StopJumping);
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Find the forward direction
		FRotator Rotation = GetControlRotation();
		FRotator YawRotation(0, Rotation.Yaw, 0);

		// Get forward vector
		FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
		
		// Add movement in that direction
		if (APawn* ControlledPawn = GetPawn())
		{
			ControlledPawn->AddMovementInput(ForwardDirection, Value);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Find the right direction
		FRotator Rotation = GetControlRotation();
		FRotator YawRotation(0, Rotation.Yaw, 0);

		// Get right vector
		FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

		// Add movement in that direction
		if (APawn* ControlledPawn = GetPawn())
		{
			ControlledPawn->AddMovementInput(RightDirection, Value);
		}
	}
}

void APlayerInputHandler::Turn(float Value)
{
	// Calculate delta for this frame
	float DeltaTime = GetWorld()->GetDeltaSeconds();
	AddYawInput(Value * 50.0f * DeltaTime);
}

void APlayerInputHandler::LookUp(float Value)
{
	// Calculate delta for this frame
	float DeltaTime = GetWorld()->GetDeltaSeconds();
	AddPitchInput(Value * 50.0f * DeltaTime);
}

void APlayerInputHandler::Jump()
{
	if (ACharacter* Character = Cast<ACharacter>(GetPawn()))
	{
		Character->Jump();
	}
}

void APlayerInputHandler::StopJumping()
{
	if (ACharacter* Character = Cast<ACharacter>(GetPawn()))
	{
		Character->StopJumping();
	}
}