// PlayerInputHandler_186dau8qtLd2.h
// Declaration of the player input handler class for Unreal Engine

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler_186dau8qtLd2.generated.h"

UCLASS()
class APlayerInputHandler : public AActor
{
	GENERATED_BODY()
	
public:	
	// Sets default values for this actor's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Setup input bindings
	void SetupInputBindings();

	// Movement functions
	UFUNCTION()
	void MoveForward(float Value);
	
	UFUNCTION()
	void MoveRight(float Value);

	// Rotation functions
	UFUNCTION()
	void Turn(float Rate);
	
	UFUNCTION()
	void LookUp(float Rate);

	// Jump functions
	UFUNCTION()
	void Jump();
	
	UFUNCTION()
	void StopJumping();

	// Configurable rates
	void SetTurnRate(float Rate);
	void SetLookUpRate(float Rate);

	// Input mapping names
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
	FString MoveForwardAxisMapping;
	
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
	FString MoveRightAxisMapping;
	
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
	FString TurnAxisMapping;
	
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
	FString LookUpAxisMapping;
	
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
	FString JumpActionMapping;

	// Base rates for turning and looking up
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Rates")
	float BaseTurnRate = 45.0f;
	
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Rates")
	float BaseLookUpRate = 45.0f;
};