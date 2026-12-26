# MySQL сервер + графический клиент DBeaver
{ pkgs, ... }:

{
  services.mysql = {
    enable = true;
    package = pkgs.mysql84;
    settings.mysqld = {
      bind-address = "127.0.0.1";
      port = 3306;
    };
    # Создаёт базу aiko и пользователя aiko/aiko при первой инициализации БД
    initialScript = ./mysql-init.sql;
  };

  environment.systemPackages = with pkgs; [
    dbeaver-bin
  ];
}
