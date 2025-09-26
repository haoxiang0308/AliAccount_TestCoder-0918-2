// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "InputActionValue.h"
#include "PlayerInputComponent.generated.h"

class APlayerController;
class UInputMappingContext;
class UInputAction;

UCLASS( ClassGroup=(Custom), meta=(BlueprintSpawnableComponent) )
class SNAKEGAME_API UPlayerInputComponent : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputComponent();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	/** Setup the input component */
	void SetupInputComponent(APlayerController* PlayerController);

	/** Input Mapping Context to use for this component */
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputMappingContext* DefaultMappingContext;

	/** Input Action for moving the character */
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* MoveAction;

	/** Input Action for looking */
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* LookAction;

	/** Input Action for jumping */
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = Input)
	class UInputAction* JumpAction;

private:
	/** Input callback for the Move action */
	void Move(const FInputActionValue& Value);

	/** Input callback for the Look action */
	void Look(const FInputActionValue& Value);

	/** Input callback for the Jump action (Started event) */
	void Jump(const UInputAction* Action, ETriggerEvent TriggerEvent, const FInputActionInstance& Instance);

	/** Input callback for the Jump action (Completed event) */
	void StopJump(const UInputAction* Action, ETriggerEvent TriggerEvent, const FInputActionInstance& Instance);
};