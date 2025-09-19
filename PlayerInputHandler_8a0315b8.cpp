// PlayerInputHandler_8a0315b8.cpp
// A custom class for handling player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler_148f46dd.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Setup input bindings
    SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Setup input bindings for the player
void APlayerInputHandler::SetupInputBindings()
{
    // Get the player controller
    APlayerController* PlayerController = GetWorld()->GetFirstPlayerController();
    
    if (PlayerController)
    {
        // Bind input actions
        PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::OnJumpPressed);
        PlayerController->InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::OnJumpReleased);
        
        PlayerController->InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::OnMoveForward);
        PlayerController->InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::OnMoveRight);
        PlayerController->InputComponent->BindAxis("Turn", this, &APlayerInputHandler::OnTurn);
        PlayerController->InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::OnLookUp);
    }
}

// Input action handlers
void APlayerInputHandler::OnJumpPressed()
{
    // Handle jump pressed
    UE_LOG(LogTemp, Warning, TEXT("Jump Pressed"));
}

void APlayerInputHandler::OnJumpReleased()
{
    // Handle jump released
    UE_LOG(LogTemp, Warning, TEXT("Jump Released"));
}

// Input axis handlers
void APlayerInputHandler::OnMoveForward(float Value)
{
    // Handle forward/backward movement
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Warning, TEXT("Moving Forward/Backward: %f"), Value);
    }
}

void APlayerInputHandler::OnMoveRight(float Value)
{
    // Handle left/right movement
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Warning, TEXT("Moving Right/Left: %f"), Value);
    }
}

void APlayerInputHandler::OnTurn(float Value)
{
    // Handle turning (mouse X-axis)
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Warning, TEXT("Turning: %f"), Value);
    }
}

void APlayerInputHandler::OnLookUp(float Value)
{
    // Handle looking up/down (mouse Y-axis)
    if (Value != 0.0f)
    {
        UE_LOG(LogTemp, Warning, TEXT("Looking Up/Down: %f"), Value);
    }
}