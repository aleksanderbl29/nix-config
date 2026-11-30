{ ... }:
{
  homelab.services.gatus = {
    enable = true;

    alerting = {
      enable = true;
      environmentFile = "/var/lib/gatus/secrets.env";
      providers.slack = {
        enable = true;
        settings.webhook-url = "\${SLACK_WEBHOOK_URL}";
      };
    };

    endpoints = [
      {
        name = "Website";
        group = "Portfolio";
        url = "https://aleksanderbl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "Dev website";
        group = "Portfolio";
        url = "https://dev.aleksanderbl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "Website API";
        group = "Portfolio";
        url = "https://api.aleksanderbl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "Hvem Vinder Valget";
        group = "Side Projects";
        url = "https://hvemvindervalget.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "dawaR";
        group = "R Packages";
        url = "https://dawar.aleksanderbl.dk";
        interval = "5m";
        conditions = [ "[STATUS] == 200" ];
      }
      {
        name = "dkstat";
        group = "R Packages";
        url = "https://ropengov.github.io/dkstat/";
        interval = "5m";
        conditions = [ "[STATUS] == 200" ];
      }
      {
        name = "geodk";
        group = "R Packages";
        url = "https://ropengov.github.io/geodk/";
        interval = "5m";
        conditions = [ "[STATUS] == 200" ];
      }
      {
        name = "Git";
        group = "Services";
        url = "https://git.aleksanderbl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "Umami";
        group = "Services";
        url = "https://umami.aleksanderbl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "digitalinfrastruktur.dk";
        group = "Work";
        url = "https://dig-in.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
      {
        name = "youthCTRL";
        group = "Work";
        url = "https://youthctrl.dk";
        interval = "5m";
        conditions = [
          "[STATUS] == 200"
          "[CERTIFICATE_EXPIRATION] > 240h"
        ];
      }
    ];

    externalEndpoints = [
      {
        name = "EU conference-tools ingest";
        group = "Work";
        token = "\${GATUS_CONFERENCE_TOOLS_INGEST_TOKEN}";
        heartbeat.interval = "15m";
      }
      {
        name = "EU automailer inbox";
        group = "Work";
        token = "\${GATUS_AUTOMAILER_TOKEN}";
        heartbeat.interval = "15m";
      }
    ];
  };
}
