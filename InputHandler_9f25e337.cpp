#include "PlayerInputHandler.h"
#include "Engine/Engine.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Enable ticking
	PrimaryActorTick.bCanEverTick = true;

	// Set this character to call Tick() every frame
	bReplicates = true;
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Setup input bindings
	SetupInputBindings();
}

void APlayerInputHandler::SetupInputBindings()
{
	// Check if player input component is valid
	if (UInputComponent* PlayerInputComponent = GetInputComponent())
	{
		// Bind movement axis
		PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

		// Bind action events
		PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
		MoveForwardValue = Value;
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
		MoveRightValue = Value;
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump action
	if (CanJump())
	{
		// Perform jump
		ACharacter* Character = Cast<ACharacter>(GetPawn());
		if (Character)
		{
			Character->Jump();
		}
	}
}

void APlayerInputHandler::Fire()
{
	// Handle fire action
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Firing!"));
	}
	// Add firing logic here
}

bool APlayerInputHandler::CanJump() const
{
	// Check if character is on the ground
	ACharacter* Character = Cast<ACharacter>(GetPawn());
	if (Character)
	{
		return Character->GetMovementComponent()->IsMovingOnGround();
	}
	return false;
}