import {PoolConfig} from 'pg';
import * as dotenv from 'dotenv';

dotenv.config();

export const poolConfig: PoolConfig = {
  user: process.env.PG_USER || '',
  host: 'localhost',
  database: 'rvig_haalcentraal_testdata',
  password: process.env.PG_PASSWORD || '',
  port: 5432,
  allowExitOnIdle: true,
};

export const poolConfigProjectie: PoolConfig = {
  user: process.env.PG_PROJECTIE_USER || '',
  host: 'localhost',
  database: 'rvig_brpapi_projecties',
  password: process.env.PG_PROJECTIE_PASSWORD || '',
  port: 5432,
  allowExitOnIdle: true,
};
