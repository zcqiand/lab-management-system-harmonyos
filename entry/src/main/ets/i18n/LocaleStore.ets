// 语言选择持久层（2026-12-27 多语言镜像波）：存储键 lab.locale；
// 非法存量值自愈删除，空值只回退默认不写入。
import { DEFAULT_LOCALE, Locale, localeForCode } from './Messages';

export const LOCALE_STORAGE_KEY: string = 'lab.locale';

export interface KeyValueStorage {
  getString(key: string): string | null;
  putString(key: string, value: string): void;
  remove(key: string): void;
}

export class MemoryKeyValueStorage implements KeyValueStorage {
  private readonly values: Map<string, string> = new Map<string, string>();
  writes: number = 0;
  removes: number = 0;

  getString(key: string): string | null {
    const value = this.values.get(key);
    if (value === undefined) {
      return null;
    }
    return value;
  }

  putString(key: string, value: string): void {
    this.values.set(key, value);
    this.writes += 1;
  }

  remove(key: string): void {
    this.values.delete(key);
    this.removes += 1;
  }
}

export class LocaleStore {
  private readonly storage: KeyValueStorage;

  constructor(storage: KeyValueStorage) {
    this.storage = storage;
  }

  hydrate(): Locale {
    const raw = this.storage.getString(LOCALE_STORAGE_KEY);
    if (raw === null || raw === '') {
      return DEFAULT_LOCALE;
    }
    const locale = localeForCode(raw);
    if (locale !== null) {
      return locale;
    }
    this.storage.remove(LOCALE_STORAGE_KEY);
    return DEFAULT_LOCALE;
  }

  select(locale: Locale): void {
    this.storage.putString(LOCALE_STORAGE_KEY, locale);
  }
}
