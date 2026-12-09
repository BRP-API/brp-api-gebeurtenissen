import {Given, When} from '@cucumber/cucumber';
import {RegistreerAdresCommand} from './brp-api/adres-commands.js';
import {RegistreerPersoonCommand} from './brp-api/persoon-commands.js';
import {
  sendMuteerAdresCommand,
  sendMuteerPersoonCommand,
} from './support/mutatie-api-helpers.js';
import {gemeenteCodeMap} from './support/gemeente-codes.js';
import {Adres} from './brp/adres-entity.js';
import {Persoon} from './brp/persoon-entity.js';
import {logger} from './support/logger.js';

When(
  'een adres in een gemeente wordt geregistreerd in de BRP zonder het opgeven van de code van de gemeente',
  async function () {
    const response = await registreerAdres(
      this.context,
      'een-adres',
      undefined,
    );

    this.result = response.body;
  },
);

When(
  'een adres in een gemeente wordt geregistreerd in de BRP met een gemeentecode {string}',
  async function (gemeentecode: string) {
    const response = await registreerAdres(
      this.context,
      'een-adres',
      gemeentecode,
    );

    this.result = response.body;
  },
);

When(
  'een adres in een gemeente wordt geregistreerd in de BRP met een gemeentecode die niet bestaat',
  async function () {
    const response = await registreerAdres(this.context, 'een-adres', '9999');

    this.result = response.body;
  },
);

async function registreerAdres(
  context: any,
  adresAanduiding: string,
  gemeentenaam?: string,
): Promise<any> {
  const command = new RegistreerAdresCommand();
  command.gemeentecode = gemeentenaam
    ? gemeenteCodeMap[gemeentenaam] || gemeentenaam
    : undefined;

  const response = await sendMuteerAdresCommand(context, command);
  if (response.statusCode === 201) {
    if (!context.adressen) {
      context.adressen = {};
    }

    context.actueelAdres = adresAanduiding;

    let adres = context.adressen[adresAanduiding];

    if (!adres) {
      adres = new Adres(
        command.gemeentecode,
        response.body.adresseerbaarObjectIdentificatie,
      );

      context.adressen[adresAanduiding] = adres;
    }

    adres['adres_id'] = response.body.adresId;
  }

  return response;
}

When(
  'het adres {string} in gemeente {string} wordt geregistreerd in de BRP',
  async function (adresAanduiding: string, gemeentenaam: string) {
    const response = await registreerAdres(
      this.context,
      adresAanduiding,
      gemeentenaam,
    );

    this.result = response.body;
  },
);

Given(
  'het adres {string} in gemeente {string} is geregistreerd in de BRP',
  async function (adresAanduiding: string, gemeentenaam: string) {
    const response = await registreerAdres(
      this.context,
      adresAanduiding,
      gemeentenaam,
    );

    this.result = response.body;
    this.expected = null;
  },
);

async function registreerPersoon(
  context: any,
  persoonAanduiding: string,
  datumInschrijving?: string,
  adresseerbaarObjectIdentificatie?: string,
): Promise<any> {
  const command = new RegistreerPersoonCommand(
    persoonAanduiding,
    datumInschrijving,
    adresseerbaarObjectIdentificatie,
  );

  const response = await sendMuteerPersoonCommand(context, command);
  if (response.statusCode === 201) {
    if (!context.personen) {
      context.personen = {};
    }

    context.actueelPersoon = persoonAanduiding;

    let persoon = context.personen[persoonAanduiding];

    if (!persoon) {
      persoon = new Persoon(
        response.body.anummer,
        response.body.burgerservicenummer,
        persoonAanduiding,
      );

      context.personen[persoonAanduiding] = persoon;
    }

    persoon['pl_id'] = response.body.persoonId;
  }

  return response;
}

When(
  'een persoon wordt geregistreerd in de BRP zonder het opgeven van een adresseerbaar object identificatie en verblijfdatum',
  async function () {
    const response = await registreerPersoon(
      this.context,
      'een-persoon',
      undefined,
      undefined,
    );

    logger.info('response', response);
    this.result = response.body;
  },
);

When(
  'een persoon wordt geregistreerd in de BRP zonder het opgeven van een adresseerbaar object identificatie',
  async function () {
    const response = await registreerPersoon(
      this.context,
      'een-persoon',
      '2025-01-01',
    );

    this.result = response.body;
  },
);

When(
  'een persoon wordt geregistreerd in de BRP met adresseerbaar object identificatie {string}',
  async function (adresseerbaarObjectIdentificatie: string) {
    const response = await registreerPersoon(
      this.context,
      'een-persoon',
      '2025-01-01',
      adresseerbaarObjectIdentificatie,
    );

    this.result = response.body;
  },
);

When(
  'de persoon {string} die verblijft op het adres {string} wordt geregistreerd in de BRP zonder het opgeven van de verblijfdatum',
  async function (persoonAanduiding: string, adresAanduiding: string) {
    const response = await registreerPersoon(
      this.context,
      persoonAanduiding,
      undefined,
      this.context.adressen[adresAanduiding].verblijf_plaats_ident_code,
    );

    this.result = response.body;
  },
);

When(
  'een persoon wordt geregistreerd in de BRP met een verblijfdatum in ongeldig formaat',
  async function () {
    const response = await registreerPersoon(
      this.context,
      'Jan',
      '01-01-2025',
      '1234567890123456',
    );

    this.result = response.body;
  },
);

// Registreert eerst zelf een adres: de mutatie-service geeft anders ook de fout dat het adres niet bestaat.
When(
  'een persoon wordt geregistreerd in de BRP met een verblijfdatum dat in de toekomst ligt',
  async function () {
    const adresAanduiding = 'adres voor persoon met verblijfdatum in de toekomst';
    await registreerAdres(this.context, adresAanduiding, 'Hengelo');
    const response = await registreerPersoon(
      this.context,
      'Jan',
      '2099-01-01',
      this.context.adressen[adresAanduiding].verblijf_plaats_ident_code,
    );

    this.result = response.body;
  },
);

When(
  'de persoon {string} die vanaf {dd-mm-yyyy datum} verblijft op het adres {string} wordt geregistreerd in de BRP',
  async function (
    persoonAanduiding: string,
    datumInschrijving: string,
    adresAanduiding: string,
  ) {
    const response = await registreerPersoon(
      this.context,
      persoonAanduiding,
      datumInschrijving,
      this.context.adressen[adresAanduiding].verblijf_plaats_ident_code,
    );

    this.result = response.body;
  },
);

Given(
  'de persoon {string} die vanaf {dd-mm-yyyy datum} verblijft op het adres {string} is geregistreerd in de BRP',
  async function (
    persoonAanduiding: string,
    datumInschrijving: string,
    adresAanduiding: string,
  ) {
    const response = await registreerPersoon(
      this.context,
      persoonAanduiding,
      datumInschrijving,
      this.context.adressen[adresAanduiding].verblijf_plaats_ident_code,
    );

    this.result = response.body;
    this.expected = null;
  },
);
