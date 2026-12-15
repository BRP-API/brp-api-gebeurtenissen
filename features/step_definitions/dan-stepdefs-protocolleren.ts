import {BeforeAll, Then} from '@cucumber/cucumber';
import {expect, use} from 'chai';
import chaiExclude from 'chai-exclude';
import {PostgresqlManager} from './support/postgresql-manager.js';
import {poolConfigProjectie} from './support/postgresql-config.js';
import {selectProtocolleringBy} from './support/repository.js';
import {AfnemerFactory} from './support/afnemer-factory.js';

const totaalProtocollering = new Map<string, number>();

BeforeAll(() => {
  use(chaiExclude);
  PostgresqlManager.setup(poolConfigProjectie);
  initProtocolleringMap();
});

Then(
  'is geprotocolleerd dat {string} gebeurtenissen van {string} is verstrekt aan afnemer {string}',
  async function (
    totaal: string,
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

    expect(protocolleringen.length).to.equal(totaalProtocollering.get(totaal));
    expect(protocolleringen[0].afnemer_code.toString() === afnemer.afnemerId);
  },
);

function initProtocolleringMap() {
  totaalProtocollering.set('geen', 0);
  totaalProtocollering.set('een', 1);
  totaalProtocollering.set('twee', 2);
}
