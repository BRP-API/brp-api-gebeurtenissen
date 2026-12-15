import {AfterAll, BeforeAll, Then} from '@cucumber/cucumber';
import {expect} from 'chai';
import {PostgresqlManager} from './support/postgresql-manager.js';
import {poolConfig, poolConfigProjectie} from './support/postgresql-config.js';
import {selectProtocolleringBy} from './support/repository.js';
import {AfnemerFactory} from './support/afnemer-factory.js';
import {defineParameterType} from '@cucumber/cucumber';
import {xRequestId} from './support/oauth-helpers.js';

defineParameterType({
  name: 'aantal',
  regexp: /geen|een|twee/,
  transformer(aantalString: string) {
    switch (aantalString) {
      case 'geen':
        return 0;
      case 'een':
        return 1;
      case 'twee':
        return 2;
      default:
        return -1;
    }
  },
});

BeforeAll(async () => {
  await PostgresqlManager.getInstance().close();
  PostgresqlManager.setup(poolConfigProjectie);
});

Then(
  'is geprotocolleerd dat {aantal} gebeurtenis(sen) van {string} is/zijn verstrekt aan afnemer {string}',
  async function (
    aantal: string,
    persoonAanduiding: string,
    afnemerAanduiding: string,
  ) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const afnemer = await AfnemerFactory.create(
      this.context,
      afnemerAanduiding,
    );
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(protocolleringen.length).to.equal(aantal);
    expect(protocolleringen[0].getValue('afnemer_code') === afnemer.afnemerId);
  },
);

Then(
  'is request_id in de protocollering van {string} gelijk aan de Request-ID van de vraag van de gebeurtenis',
  async function (persoonAanduiding: string) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(protocolleringen[0].getValue('request_id') === xRequestId());
  },
);

Then(
  'is afnemer_code in de protocollering van {string} gelijk aan de afnemerId van afnemer {string}',
  async function (persoonAanduiding: string, afnemerAanduiding: string) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const afnemer = await AfnemerFactory.create(
      this.context,
      afnemerAanduiding,
    );
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(
      protocolleringen[0].getValue('afnemer_code').toString() ===
        afnemer.afnemerId,
    );
  },
);

Then(
  'is pl_id in de protocollering van {string} gelijk aan de waarde van de plId van {string}',
  async function (persoonAanduiding: string) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(protocolleringen[0].getValue('pl_id') === plId);
  },
);

Then(
  'is verwerkt in de protocollering van {string} gelijk aan false',
  async function (persoonAanduiding: string) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(protocolleringen[0].getValue('verwerkt')).to.equal(false);
  },
);

Then(
  'is request_gevraagde_rubrieken in de protocollering van {string} gelijk aan {string}',
  async function (persoonAanduiding: string, rubriekWaarde: string) {
    this.expected = null;
    const plId = this.context.personen[persoonAanduiding].pl_id;
    const protocolleringen = await selectProtocolleringBy(plId);

    expect(
      protocolleringen[0].getValue('request_gevraagde_rubrieken') ===
        rubriekWaarde,
    );
  },
);

AfterAll(async () => {
  await PostgresqlManager.getInstance().close();
  PostgresqlManager.setup(poolConfig);
});
