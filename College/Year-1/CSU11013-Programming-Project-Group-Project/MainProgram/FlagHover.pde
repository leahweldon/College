void flagHover()
{
  if (mouseX > USposx  && mouseX < USposx+flagWidth && mouseY > USposy && mouseY < flagHeight+USposy)
  USTextBox.draw();
  else if (mouseX > UKposx  && mouseX < UKposx+flagWidth && mouseY > UKposY && mouseY < flagHeight+UKposY)
  UKTextBox.draw();
  else if (mouseX > EUposx  && mouseX < EUposx+flagWidth && mouseY > EUposy && mouseY < flagHeight+EUposy)
  EUTextBox.draw();
  else if (mouseX > chinaposx  && mouseX < chinaposx+flagWidth && mouseY > chinaposy && mouseY < flagHeight+chinaposy)
  chinaTextBox.draw();
  else if (mouseX > russiaSUposx  && mouseX < russiaSUposx+flagWidth && mouseY > russiaSUposy && mouseY < flagHeight+russiaSUposy)
  russiaSUTextBox.draw();
}
