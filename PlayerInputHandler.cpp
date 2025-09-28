// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

APlayerInputHandler::APlayerInputHandler()
{
	PrimaryActorTick.bCanEverTick = true;

	InputComponent = CreateDefaultSubobject<UInputComponent>(TEXT("InputComponent"));
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	SetupInput();
}

void APlayerInputHandler::SetupInput()
{
	if (const auto InputSubsystem = Cast<UEnhancedInputLocalPlayerSubsystem>(GetGameInstance()->GetFirstLocalPlayerFromController()->GetSubsystem<UEnhancedInputLocalPlayerSubsystem>()))
	{
		InputSubsystem->AddMappingContext(InputMappingContext, 0);
	}

	if (const auto EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Move);
		EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Look);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::Jump);
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &APlayerInputHandler::StopJump);
	}
}

void APlayerInputHandler::Move(const FInputActionValue& Value)
{
	const FVector2D InputVector = Value.Get<FVector2D>();
	AddMovementInput(FRotator::ZeroRotator, InputVector.X);
	AddMovementInput(FRotator(0.f, 90.f, 0.f), InputVector.Y);
}

void APlayerInputHandler::Look(const FInputActionValue& Value)
{
	const FVector2D InputVector = Value.Get<FVector2D>();
	AddControllerYawInput(InputVector.X);
	AddControllerPitchInput(InputVector.Y);
}

void APlayerInputHandler::Jump()
{
	bPressedJump = true;
}

void APlayerInputHandler::StopJump()
{
	bPressedJump = false;
}

void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}