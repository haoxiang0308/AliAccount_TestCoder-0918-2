#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "Engine/Engine.h"

// Sets default values for this actor's properties
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize movement variables
	MoveForwardValue = 0.0f;
	MoveRightValue = 0.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Setup input component
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement axis
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

	// Bind action functions
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
	PlayerInputComponent->BindAction("Shoot", IE_Pressed, this, &APlayerInputHandler::Shoot);
}

// Handle forward movement
void APlayerInputHandler::MoveForward(float Value)
{
	MoveForwardValue = Value;
	// Add movement logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Move Forward: %f"), Value));
	}
}

// Handle right movement
void APlayerInputHandler::MoveRight(float Value)
{
	MoveRightValue = Value;
	// Add movement logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, FString::Printf(TEXT("Move Right: %f"), Value));
	}
}

// Handle jump action
void APlayerInputHandler::Jump()
{
	// Add jump logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Yellow, TEXT("Jump pressed"));
	}
}

// Handle shoot action
void APlayerInputHandler::Shoot()
{
	// Add shoot logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Red, TEXT("Shoot pressed"));
	}
}