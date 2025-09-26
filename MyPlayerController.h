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
	/** Handles input for moving forward/backward */
	void MoveForward(float Value);

	/** Handles input for strafing */
	void MoveRight(float Value);

	/** Handles jumping */
	void Jump();

	/** Handles looking up/down */
	void LookUp(float Value);

	/** Handles turning left/right */
	void Turn(float Value);
	
protected:
	virtual void SetupInputComponent() override;
};