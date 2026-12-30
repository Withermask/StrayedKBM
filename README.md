# StrayedKBM

**THIS HAS BEEN TRIGGERING THE F OUT OF WINDOWS DEFENDER, THIS IS NOT A VIRUS IT WAS MADE WITH AI.**

This is extremely buggy and does not work well, but it brings people together and is a fun janky time

Play [Strayed](https://store.steampowered.com/app/2359470) with a mouse and keyboard, without a VR headset.

StrayedKBM gives SteamVR a pretend headset and two pretend controllers, and moves them with your mouse
and keyboard. It is an unofficial fan project, not made or supported by the Strayed developers or Valve.

**What it does not do:** it never opens or changes Strayed's files or its process, and it does not hide
from anti-cheat. There is no aim assist, recoil control or macros. It reads your keys only while its own
window is in use.

Strayed is a multiplayer game with anti-cheat. THIS MIGHT GET YOU BANNED, USE AT YOUR OWN RISK

## Install

You need Windows 10 or 11 (64-bit), Strayed, and SteamVR in your main Steam folder. Start SteamVR once before installing.

1. Download `StrayedKBM.zip` from the **Releases** page.
2. Right-click it, choose **Extract All**, and open the extracted folder.
3. Close Strayed and SteamVR, then double-click **Install.cmd**.

Windows may warn that the program is from an unknown publisher, because it is not signed. If you would
rather not trust the download don't play.

## Play

1. Double-click **Strayed (mouse and keyboard)** on your desktop. It starts StrayedKBM and Strayed.
2. Click the small StrayedKBM window to start controlling the game.
3. Press **F10** or Alt+Tab to get your mouse back. This also lets go of anything you are holding.

**To use a real headset again:** close SteamVR, then choose **Use my real headset** from the StrayedKBM
folder in the Start menu. Your headset will not work in SteamVR until you do.

## Controls

Press **0** in the game to change any of these.

| Key | Does |
|---|---|
| Mouse, W A S D | Look, walk |
| Space, Ctrl (hold), Shift | Jump, crouch, sprint (left stick click) |
| Left / right mouse button | Left / right trigger |
| Left Alt / Right Alt | Grab or let go with the left / right hand |
| Q / E (hold) + mouse | Move the left / right hand; the wheel changes reach |
| H | Reset the hands |
| Z / X (hold) | Reach behind the left / right shoulder |
| F, V | Right controller A (inventory), B |
| R, G | Left controller X, Y |
| T, Tab | Right stick click, left menu button |
| Left, Right, Down arrows | Right stick |
| 1 to 9 | Raise a gun to that number's position; press again to lower it |
| ` (left of 1) | Save the position for the raised number |
| 0 | Settings |
| F10 | Free the mouse |

### Gun positions

StrayedKBM cannot see which gun you are holding, so each number key remembers one position. All nine start blank.

1. Hold the gun in your right hand and press a number. Press Left Alt to grip the front.
2. Line up the sights. Hold Q and E together to move the whole gun, or Q alone to turn the barrel.
3. Press ` to save. You will hear a sound.

## Settings

Press **0**, or the **Settings** button in the StrayedKBM window, to change keys, graphics, mouse speed and
crouch depth, or to clear gun positions. Graphics changes start after you restart SteamVR and Strayed.
More options are in `%LOCALAPPDATA%\Programs\StrayedKBM\strayedkbm\settings.ini`.

## If something goes wrong

- **The picture is stretched or zoomed in:** that is the game's own preview window. Click the sa window.
- **It is choppy:** lower **Picture sharpness**, or turn down the graphics in Strayed's own options.
- **SteamVR does not find a headset:** close SteamVR and start with the desktop shortcut again.
- **Anything else:** look for `strayedkbm` in `Steam\logs\vrserver.txt`.

## Update or uninstall

To update, run the new version's Install.cmd. Your settings and gun positions are kept.
To remove it, close SteamVR and choose **Uninstall StrayedKBM** from the Start menu. That also restores your real headset.

## Licence

MIT, see [LICENSE](LICENSE). Valve's OpenVR header has its own licence, see [THIRD-PARTY.txt](THIRD-PARTY.txt).



<img width="1919" height="1079" alt="{FF5AA5E7-924E-4C99-B80A-5BF041A4E781}" src="https://github.com/user-attachments/assets/38ff37ac-7025-4e2a-b2c7-2599fb4075f8" />
<img width="1920" height="1080" alt="{FA906206-94CE-4BC6-829F-13F42576D191}" src="https://github.com/user-attachments/assets/df3f0863-df3a-4d0f-9793-66ade767bf61" />





