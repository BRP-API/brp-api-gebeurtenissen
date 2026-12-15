export class Protocollering {
  request_id: string;
  afnemer_code: number;
  pl_id: bigint;
  request_datum: number;
  request_zoek_rubrieken?: string;
  request_gevraagde_rubrieken?: string;
  verwerkt: boolean;

  constructor(
    requestId: string,
    afnemerCode: number,
    plId: bigint,
    requestDatum: number,
    verwerkt: boolean,
    requestZoekRubrieken?: string,
    requestGevraagdeRubrieken?: string,
  ) {
    this.request_id = requestId;
    this.afnemer_code = afnemerCode;
    this.pl_id = plId;
    this.request_datum = requestDatum;
    this.request_zoek_rubrieken = requestZoekRubrieken;
    this.request_gevraagde_rubrieken = requestGevraagdeRubrieken;
    this.verwerkt = verwerkt;
  }

  getPropertyNames(): string[] {
    return [
      'request_id',
      'afnemer_code',
      'pl_id',
      'request_datum',
      'request_zoek_rubrieken',
      'request_gevraagde_rubrieken',
      'verwerkt',
    ];
  }

  getValue(propertyName: keyof Protocollering): string {
    return String(this[propertyName]) || '';
  }
}
