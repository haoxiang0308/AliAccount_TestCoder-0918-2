#include "MyPlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

AMyPlayerController::AMyPlayerController()
{
}

void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();

	// Get the Enhanced Input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the input mapping context
		// Subsystem->AddMappingContext(InputMappingContext, 0); // You would bind a UInputMappingContext here
	}
}

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Cast the InputComponent to UEnhancedInputComponent
	UEnhancedInputComponent* PlayerInputComponent = Cast<UEnhancedInputComponent>(InputComponent);
	if (PlayerInputComponent)
	{
		// Bind actions
		// PlayerInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AMyPlayerController::MoveForward); // Example binding
		// PlayerInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AMyPlayerController::MoveRight);
		// PlayerInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AMyPlayerController::LookUp);
		// PlayerInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AMyPlayerController::Turn);
	}
}

void AMyPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

void AMyPlayerController::MoveForward(float Value)
{
	// Handle forward movement input
}

void AMyPlayerController::MoveRight(float Value)
{
	// Handle right movement input
}

void AMyPlayerController::LookUp(float Value)
{
	// Handle look up input
}

void AMyPlayerController::Turn(float Value)
{
	// Handle turn input
}