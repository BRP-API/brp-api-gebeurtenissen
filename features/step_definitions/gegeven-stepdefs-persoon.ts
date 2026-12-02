import {Given} from '@cucumber/cucumber';
import {Persoon} from './brp/persoon-entity.js';
import {Aanduiding} from './support/aanduiding.js';
import {PersoonFactory} from './support/persoon-factory.js';

Given('de persoon {string}', function (persoonAanduiding: string) {
  if (!this.context.personen) {
    this.context.personen = {};
  }
  this.context.personen[persoonAanduiding] = new Persoon(
    undefined,
    undefined,
    persoonAanduiding,
  );
  this.huidigAanduiding = Aanduiding.persoon(persoonAanduiding);
});

Given('met A-nummer {string}', function (aNummer: string) {
  if (this.huidigAanduiding?.isPersoon) {
    const persoon = this.context.personen[this.huidigAanduiding.id];
    persoon.a_nr = aNummer;
  }
});

Given(
  'met burgerservicenummer {string}',
  function (burgerservicenummer: string) {
    if (this.huidigAanduiding?.isPersoon) {
      const persoon = this.context.personen[this.huidigAanduiding.id];
      persoon.burger_service_nr = burgerservicenummer;
    }
  },
);

Given(
  'de persoon {string} is geregistreerd in de BRP',
  async function (persoonAanduiding: string) {
    await PersoonFactory.create(this.context, persoonAanduiding);
  },
);

Given(
  'de persoon {string} is geregistreerd in de BRP met burgerservicenummer {string}',
  async function (persoonAanduiding: string, bsn: string) {
    await PersoonFactory.createWithBSN(this.context, persoonAanduiding, bsn);
  },
);

Given(
  'de persoonslijst van {string} is opgeschort met reden {string}',

  async function (persoonAanduiding: string, reden: string) {
    const persoon = await PersoonFactory.create(
      this.context,
      persoonAanduiding,
    );

    await PersoonFactory.update(this.context, persoon, undefined, [
      'bijhouding_opschort_reden',
      reden,
    ]);
  },
);
