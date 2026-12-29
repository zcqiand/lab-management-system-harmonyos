// ArkData Preferences 适配器：仅 Index.ets 装配用，单测走 MemoryKeyValueStorage。
import { common } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';
import { KeyValueStorage } from './LocaleStore';

export class PreferencesKeyValueStorage implements KeyValueStorage {
  private readonly prefs: preferences.Preferences;

  constructor(context: common.UIAbilityContext) {
    this.prefs = preferences.getPreferencesSync(context, { name: 'harness.locale' });
  }

  getString(key: string): string | null {
    const value = this.prefs.getSync(key, '');
    if (typeof value !== 'string' || value === '') {
      return null;
    }
    return value;
  }

  putString(key: string, value: string): void {
    this.prefs.putSync(key, value);
    this.prefs.flushSync();
  }

  remove(key: string): void {
    this.prefs.deleteSync(key);
    this.prefs.flushSync();
  }
}
