/**
  * @file Menu.cpp
  * @date June 2025
  * @brief This file implements the Menu part of the PacMan game.
  *
  * @defgroup ELE3312
  * @{
  */

#include "Game/Sections/Menu.h"
#include "Game/Graphics/GraphObjects/Ghost.h"
#include "Game/Graphics/GraphObjects/PacMan.h"
#include "Game/ComMessages/PlayerChoiceMessage.h"
#include "main.h"
#include <cstdio>

namespace ELE3312 {

/** @brief Default constructor for the Menu class. */
Menu::Menu() {}
/* ============================================================================
 *  TÂCHE 2 - Action 2: Changer la forme/couleur du curseur
 * ========================================================================== */
static constexpr uint16_t kRingRadius      = 12; // taille anneaux verts
static constexpr uint16_t kRingThickness   = 3;  // épaisseur anneaux
static constexpr uint16_t kCursorRadius    = 9;  // taille curseur cyan
static constexpr int16_t  kCursorStep      = 2;  // déplacement du curseur

/** @brief Dessine un anneau (contour) */
static inline void drawRing(Display* disp,
                            Color ringColor,
                            Color bgColor,
                            int cx, int cy,
                            int radius,
                            int thickness)
{
    disp->fillCircle(ringColor, cx, cy, radius);
    disp->fillCircle(bgColor,   cx, cy, radius - thickness);
}

/** @brief Setup routine for a Menu object. */
void Menu::setup(Display *disp,
                 Keypad *keypad,
                 Communication *comm,
                 RGBLight *rgb,
                 PlayerManager *players)
{
    this->disp    = disp;
    this->keypad  = keypad;
    this->comm    = comm;
    this->rgb     = rgb;
    this->players = players;

    x = cursorStartPosX;
    y = cursorStartPosY;
}

/** @brief Method that contains the mechanics of the menu. It will update one frame.
  * @retval true  player has chosen a game character.
  * @retval false player has not yet chosen a game character.
  */
bool Menu::run()
{
    switch (state) {

        /* ====================================================================
         *  TÂCHE 1 - Ajout des prints (entrée/sortie des états)
         * ================================================================== */
        case MenuState::Initialization:
            printf("2231998 2214033 2204425 - Debut state Initialization\r\n");
            initialize();
            printf("2231998 2214033 2204425 - Sortie state Initialization\r\n");
            state = MenuState::Run;


        case MenuState::Run:
            //printf("2231998 2214033 2204425 - Debut state Run\r\n"); //je comente ca parce que ca spam putty


            if (players->getPlayer().getCharacter() != PlayerCharacter::Unknown) {

                /* ============================================================
                 *  TÂCHE 4 - Changer la couleur de la DEL RGB
                 * ========================================================== */
                if (players->getPlayer().getCharacter() == PlayerCharacter::Pacman) {
                    rgb->setColorRGB(0, 100, 0);  // vert
                } else {
                    rgb->setColorRGB(0, 100, 0);
                }

                printf("2231998 2214033 2204425 - Sortie state Run\r\n");
                state = MenuState::Initialization;
                return true;
            }

            /* =================================================================
             *  TÂCHE 2 - Action 2: Curseur rond cyan qui se déplace (au lieu rectangle)
             * ================================================================ */
            int16_t step = 0;

            if (keypad->isAnyKeyPressed()) {
                switch (keypad->getFirstKeyPressed()) {
                    case KeyCode::FOUR: step = -kCursorStep; break;
                    case KeyCode::SIX:  step =  kCursorStep; break;
                    default:            step = 0; break;
                }
            }

            if (step != 0) {
                disp->fillCircle(Color::BLACK, x, y, kCursorRadius); // effacer ancien curseur
                x += step;
                disp->fillCircle(Color::CYAN,  x, y, kCursorRadius); // dessiner curseur cyan
            }

            /* =================================================================
             *  TÂCHE 3 - Print du personnage choisi + sélection
             * ================================================================ */
            if (x < 76) {
                // Ghost choisi
                choiceGhost_ = true;
                printf("2231998 2214033 2204425 - personnage choisi: Ghost\r\n");

                players->getOpponent().setCharacter(PlayerCharacter::Pacman);
                players->getPlayer().setCharacter(PlayerCharacter::Ghost);

                if (comm) {
                    PlayerChoiceMessage msg(PlayerCharacter::Ghost);
                    comm->send(&msg);
                }

                /* TÂCHE 4 - Changer couleur DEL */
                rgb->setColorRGB(0, 100, 0);

                printf("2231998 2214033 2204425 - Sortie state Run\r\n");
                state = MenuState::Initialization;
                return true;

            } else if (x > 230) {
                // Pacman choisi
                choiceGhost_ = false;
                printf("2231998 2214033 2204425 - personnage choisi: Pacman\r\n");

                players->getPlayer().setCharacter(PlayerCharacter::Pacman);
                players->getOpponent().setCharacter(PlayerCharacter::Ghost);

                if (comm) {
                    PlayerChoiceMessage msg(PlayerCharacter::Pacman);
                    comm->send(&msg);
                }

                /* TÂCHE 4 - Changer couleur DEL */
                rgb->setColorRGB(0, 100, 0);

                printf("2231998 2214033 2204425 - Sortie state Run\r\n");
                state = MenuState::Initialization;
                return true;
            }

            break; // bon style même si pas obligatoire ici
    }

    return false;
}

/** @brief Initializes the menu. */
void Menu::initialize()
{
    // Initialisation joueurs
    players->getPlayer().reset();
    players->getOpponent().reset();

    // Dessin menu
    PacMan pacMan;
    Ghost  ghost;
    pacMan.setup({{190, 130}, 50, 50}, disp);
    ghost.setup( {{41, 40}, 100, 100 }, disp, Color::RED);

    disp->clearScreen();
    pacMan.draw();
    ghost.draw();

    /* =====================================================================
     *  TÂCHE 2 - Action 1: afficher matricules à l’écran
     * =================================================================== */
    disp->drawString(10, 10, "2231998 2214033 2204425", Color::WHITE);

    /* =====================================================================
     *  TÂCHE 2 - Action 2: 2 anneaux verts + curseur cyan (comme l’exemple)
     * =================================================================== */
    const int leftCx  = chbxLeftX  + checkboxWidth  / 2;
    const int leftCy  = chbxLeftY  + checkboxHeight / 2;
    const int rightCx = chbxRightX + checkboxWidth  / 2;
    const int rightCy = chbxRightY + checkboxHeight / 2;

    drawRing(disp, Color::GREEN, Color::BLACK, leftCx,  leftCy,  kRingRadius, kRingThickness);
    drawRing(disp, Color::GREEN, Color::BLACK, rightCx, rightCy, kRingRadius, kRingThickness);

    // curseur au milieu
    x = (leftCx + rightCx) / 2;
    y = leftCy;
    disp->fillCircle(Color::CYAN, x, y, kCursorRadius);

    /* =====================================================================
     *  TÂCHE 4 - Changer la couleur de la DEL RGB
     * =================================================================== */
    rgb->setColorRGB(0, 100, 0); // vert
    rgb->turnOn();
}

/** @brief Handles incoming messages. */
void Menu::handleRemote(PlayerChoiceMessage msg)
{
    if (msg.getPlayerChoice() == PlayerCharacter::Pacman) {
        players->getOpponent().setCharacter(PlayerCharacter::Pacman);
        players->getPlayer().setCharacter(PlayerCharacter::Ghost);
    } else {
        players->getOpponent().setCharacter(PlayerCharacter::Ghost);
        players->getPlayer().setCharacter(PlayerCharacter::Pacman);
    }
}

} /* namespace ELE3312 */

/**
  * @}
  */
