// Copyright Epic Games, Inc. All Rights Reserved.

#include "MyCharacter.h"
#include "Camera/CameraComponent.h"
#include "GameFramework/SpringArmComponent.h"

// Sets default values
AMyCharacter::AMyCharacter()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
 PrimaryActorTick.bCanEverTick = true;

 // Create the spring arm component
 SpringArm = CreateDefaultSubobject<USpringArmComponent>(TEXT("SpringArm"));
 SpringArm->SetupAttachment(RootComponent);

 // Create the camera component
 Camera = CreateDefaultSubobject<UCameraComponent>(TEXT("Camera"));
 Camera->SetupAttachment(SpringArm);
}

// Called to bind functionality to input
void AMyCharacter::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
 Super::SetupPlayerInputComponent(PlayerInputComponent);

 // Bind movement events
 PlayerInputComponent->BindAxis(TEXT("MoveForward"), this, &AMyCharacter::MoveForward);
 PlayerInputComponent->BindAxis(TEXT("MoveRight"), this, &AMyCharacter::MoveRight);

 // Bind action events
 PlayerInputComponent->BindAction(TEXT("Jump"), IE_Pressed, this, &ACharacter::Jump);
 PlayerInputComponent->BindAction(TEXT("Jump"), IE_Released, this, &ACharacter::StopJumping);
}

void AMyCharacter::MoveForward(float Value)
{
 if (Value != 0.0f)
 {
  // Add movement in the forward direction
  AddMovementInput(GetActorForwardVector(), Value);
 }
}

void AMyCharacter::MoveRight(float Value)
{
 if (Value != 0.0f)
 {
  // Add movement in the right direction
  AddMovementInput(GetActorRightVector(), Value);
 }
}