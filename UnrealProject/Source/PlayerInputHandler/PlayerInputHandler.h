// PlayerInputHandler.h
// Declaration of the player input handling class for Unreal Engine

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;
	
	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	
	void Turn(float Rate);
	void LookUp(float Rate);
	
	// Input variables
	UPROPERTY(EditAnywhere, Category = "Input")
	float BaseTurnRate = 45.0f;
	
	UPROPERTY(EditAnywhere, Category = "Input")
	float BaseLookUpRate = 45.0f;
};