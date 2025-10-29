#include "PlayerInputHandler.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Enable ticking
	PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind axis mappings
	if (InputComponent)
	{
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
		
		// Bind action mappings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Initialization code here
}

void APlayerInputHandler::MoveForward(float Value)
{
	MoveForwardValue = Value;
	// Add forward movement logic here
}

void APlayerInputHandler::MoveRight(float Value)
{
	MoveRightValue = Value;
	// Add right movement logic here
}

void APlayerInputHandler::LookUp(float Value)
{
	// Add look up/down logic here
	AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
	// Add turn logic here
	AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
	// Add jump logic here
}

void APlayerInputHandler::Fire()
{
	// Add fire logic here
}