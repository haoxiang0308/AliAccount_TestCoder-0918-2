#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "UnrealProjectPlayerController.generated.h"

/**
 * APlayerController class for handling player input in the Unreal Project.
 */
UCLASS()
class UNREALPROJECT_API AUnrealProjectPlayerController : public APlayerController
{
	GENERATED_BODY()

public:
	/** Called when the 'Move Forward' action is triggered. */
	void MoveForward(float Value);

	/** Called when the 'Move Right' action is triggered. */
	void MoveRight(float Value);

	/** Called when the 'Jump' action is triggered. */
	void Jump();

	/** Called when the 'Jump' action is released. */
	void StopJump();

protected:
	/** Binds input functions to input mappings. */
	virtual void SetupInputComponent() override;

private:
	/** Cached reference to the possessed Pawn's input component. */
	class UInputComponent* CachedInputComponent;
};