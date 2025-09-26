// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "MyPlayerController.generated.h"

/**
 * 
 */
UCLASS()
class MYGAME_API AMyPlayerController : public APlayerController
{
	GENERATED_BODY()

public:
	AMyPlayerController();

protected:
	// Called when the game starts or when spawned
	virtual void SetupPlayerInputComponent(class UInputComponent* InputComponent) override;

public:
	// Input functions
	void Jump();
	void StopJumping();
	void MoveForward(float Value);
	void MoveRight(float Value);
};