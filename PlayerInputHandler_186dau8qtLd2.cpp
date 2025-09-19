// PlayerInputHandler_186dau8qtLd2.cpp
// Implementation of the player input handler class for Unreal Engine

#include "PlayerInputHandler_186dau8qtLd2.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/PlayerController.h"
#include "Engine/World.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
	// Set this actor to call Tick() every frame. You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize input mapping
	MoveForwardAxisMapping = "MoveForward";
	MoveRightAxisMapping = "MoveRight";
	TurnAxisMapping = "Turn";
	LookUpAxisMapping = "LookUp";
	JumpActionMapping = "Jump";
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Setup input bindings
	SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Handle continuous input here if needed
}

// Setup input bindings
void APlayerInputHandler::SetupInputBindings()
{
	// Get the player controller
	APlayerController* PlayerController = GetWorld()->GetFirstPlayerController();
	if (PlayerController)
	{
		// Bind axis inputs
		PlayerController->InputComponent->BindAxis(MoveForwardAxisMapping, this, &APlayerInputHandler::MoveForward);
		PlayerController->InputComponent->BindAxis(MoveRightAxisMapping, this, &APlayerInputHandler::MoveRight);
		PlayerController->InputComponent->BindAxis(TurnAxisMapping, this, &APlayerInputHandler::Turn);
		PlayerController->InputComponent->BindAxis(LookUpAxisMapping, this, &APlayerInputHandler::LookUp);

		// Bind action inputs
		PlayerController->InputComponent->BindAction(JumpActionMapping, IE_Pressed, this, &APlayerInputHandler::Jump);
		PlayerController->InputComponent->BindAction(JumpActionMapping, IE_Released, this, &APlayerInputHandler::StopJumping);
	}
}

// Movement functions
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Assuming we're moving a pawn
		APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
		if (ControlledPawn)
		{
			// Find forward direction
			FRotator Rotation = ControlledPawn->GetActorRotation();
			FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::X);
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Assuming we're moving a pawn
		APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
		if (ControlledPawn)
		{
			// Find right direction
			FRotator Rotation = ControlledPawn->GetActorRotation();
			FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::Y);
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

// Rotation functions
void APlayerInputHandler::Turn(float Rate)
{
	// Calculate delta for this frame
	float DeltaTime = GetWorld()->GetDeltaSeconds();
	AddControllerYawInput(Rate * BaseTurnRate * DeltaTime);
}

void APlayerInputHandler::LookUp(float Rate)
{
	// Calculate delta for this frame
	float DeltaTime = GetWorld()->GetDeltaSeconds();
	AddControllerPitchInput(Rate * BaseLookUpRate * DeltaTime);
}

// Jump functions
void APlayerInputHandler::Jump()
{
	APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
	if (ControlledPawn)
	{
		// Call the pawn's jump function
		ControlledPawn->Jump();
	}
}

void APlayerInputHandler::StopJumping()
{
	APawn* ControlledPawn = GetWorld()->GetFirstPlayerController()->GetPawn();
	if (ControlledPawn)
	{
		// Call the pawn's stop jumping function
		ControlledPawn->StopJumping();
	}
}

// Configurable rates
void APlayerInputHandler::SetTurnRate(float Rate)
{
	BaseTurnRate = Rate;
}

void APlayerInputHandler::SetLookUpRate(float Rate)
{
	BaseLookUpRate = Rate;
}