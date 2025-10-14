// Fill out your copyright notice in the Description page of Project Settings.

#include "MyPlayerController.h"


AMyPlayerController::AMyPlayerController()
{
	// Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind actions
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &AMyPlayerController::StopJumping);

	// Bind axis
	PlayerInputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
}

void AMyPlayerController::Jump()
{
	// Add jump functionality here
}

void AMyPlayerController::StopJumping()
{
	// Add stop jumping functionality here
}

void AMyPlayerController::MoveForward(float Value)
{
	// Add forward movement logic here
}

void AMyPlayerController::MoveRight(float Value)
{
	// Add right movement logic here
}