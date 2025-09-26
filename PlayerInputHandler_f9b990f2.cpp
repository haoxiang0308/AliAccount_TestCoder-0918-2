// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputActionValue.h"


// Sets default values for this component's properties
UPlayerInputComponent::UPlayerInputComponent()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;

	// ...
}


// Called when the game starts
void UPlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UPlayerInputComponent::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UPlayerInputComponent::SetupInputComponent(APlayerController* PlayerController)
{
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
	{
		Subsystem->AddMappingContext(DefaultMappingContext, 0);
	}

	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerController->InputComponent))
	{
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::Move);
		EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::Look);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputComponent::Jump);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &UPlayerInputComponent::StopJump);
	}
}

void UPlayerInputComponent::Move(const FInputActionValue& Value)
{
	// Get the input vector and use it
	FVector2D MovementVector = Value.Get<FVector2D>();
	// Example: Add movement to the owning character
	// APawn* OwnerPawn = GetOwner()->GetPawn();
	// OwnerPawn->AddMovementInput(OwnerPawn->GetActorForwardVector(), MovementVector.Y);
	// OwnerPawn->AddMovementInput(OwnerPawn->GetActorRightVector(), MovementVector.X);
}

void UPlayerInputComponent::Look(const FInputActionValue& Value)
{
	FVector2D LookAxisVector = Value.Get<FVector2D>();
	// Example: Add camera look input to the owning character's controller
	// APawn* OwnerPawn = GetOwner()->GetPawn();
	// OwnerPawn->AddControllerYawInput(LookAxisVector.X);
	// OwnerPawn->AddControllerPitchInput(LookAxisVector.Y);
}

void UPlayerInputComponent::Jump(const UInputAction* Action, ETriggerEvent TriggerEvent, const FInputActionInstance& Instance)
{
	// Handle jump start
}

void UPlayerInputComponent::StopJump(const UInputAction* Action, ETriggerEvent TriggerEvent, const FInputActionInstance& Instance)
{
	// Handle jump stop
}