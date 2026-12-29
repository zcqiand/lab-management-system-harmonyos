// 六语 UI 界面语言内核（2026-12-27 多语言镜像波）：零依赖，文案键集六语齐。
// 契约：LOCALES 顺序与原生名称固定；translate 缺失回退 zh-CN，再缺失回键名。
export type Locale = 'zh-CN' | 'zh-TW' | 'en' | 'ja' | 'de' | 'es';

export interface LocaleInfo {
  locale: Locale;
  displayName: string;
}

export const LOCALES: LocaleInfo[] = [
  { locale: 'zh-CN', displayName: '简体中文' },
  { locale: 'zh-TW', displayName: '繁體中文' },
  { locale: 'en', displayName: 'English' },
  { locale: 'ja', displayName: '日本語' },
  { locale: 'de', displayName: 'Deutsch' },
  { locale: 'es', displayName: 'Español' }
];

export const DEFAULT_LOCALE: Locale = 'zh-CN';

export function localeForCode(code: string): Locale | null {
  for (let i = 0; i < LOCALES.length; i++) {
    if (LOCALES[i].locale === code) {
      return LOCALES[i].locale;
    }
  }
  return null;
}

function buildMessages(pairs: string[][]): Map<string, string> {
  const table = new Map<string, string>();
  for (let i = 0; i < pairs.length; i++) {
    table.set(pairs[i][0], pairs[i][1]);
  }
  return table;
}

const ZH_CN_PAIRS: string[][] = [
  ['language.switch', '界面语言'],
  ['login.title', '登录'],
  ['login.username', '用户名'],
  ['login.password', '密码'],
  ['login.submit', '登录'],
  ['login.submitting', '登录中…'],
  ['login.reconfigure', '重新配置'],
  ['backend.switch', '切换后端'],
  ['backend.switch.current', '切换后端：{label} ▾'],
  ['config.title', '连接配置'],
  ['config.baseUrl', '后端地址'],
  ['config.clientId', '应用标识'],
  ['config.save', '保存并进入']
];

const ZH_TW_PAIRS: string[][] = [
  ['language.switch', '介面語言'],
  ['login.title', '登入'],
  ['login.username', '使用者名稱'],
  ['login.password', '密碼'],
  ['login.submit', '登入'],
  ['login.submitting', '登入中…'],
  ['login.reconfigure', '重新設定'],
  ['backend.switch', '切換後端'],
  ['backend.switch.current', '切換後端：{label} ▾'],
  ['config.title', '連線設定'],
  ['config.baseUrl', '後端位址'],
  ['config.clientId', '應用程式識別碼'],
  ['config.save', '儲存並進入']
];

const EN_PAIRS: string[][] = [
  ['language.switch', 'Language'],
  ['login.title', 'Sign in'],
  ['login.username', 'Username'],
  ['login.password', 'Password'],
  ['login.submit', 'Sign in'],
  ['login.submitting', 'Signing in…'],
  ['login.reconfigure', 'Reconfigure'],
  ['backend.switch', 'Switch backend'],
  ['backend.switch.current', 'Switch backend: {label} ▾'],
  ['config.title', 'Connection settings'],
  ['config.baseUrl', 'Backend URL'],
  ['config.clientId', 'Application ID'],
  ['config.save', 'Save and continue']
];

const JA_PAIRS: string[][] = [
  ['language.switch', '表示言語'],
  ['login.title', 'ログイン'],
  ['login.username', 'ユーザー名'],
  ['login.password', 'パスワード'],
  ['login.submit', 'ログイン'],
  ['login.submitting', 'ログイン中…'],
  ['login.reconfigure', '再設定'],
  ['backend.switch', 'バックエンドを切り替え'],
  ['backend.switch.current', 'バックエンドを切り替え：{label} ▾'],
  ['config.title', '接続設定'],
  ['config.baseUrl', 'バックエンド URL'],
  ['config.clientId', 'アプリケーション識別子'],
  ['config.save', '保存して続行']
];

const DE_PAIRS: string[][] = [
  ['language.switch', 'Sprache'],
  ['login.title', 'Anmelden'],
  ['login.username', 'Benutzername'],
  ['login.password', 'Passwort'],
  ['login.submit', 'Anmelden'],
  ['login.submitting', 'Anmeldung läuft…'],
  ['login.reconfigure', 'Neu konfigurieren'],
  ['backend.switch', 'Backend wechseln'],
  ['backend.switch.current', 'Backend wechseln: {label} ▾'],
  ['config.title', 'Verbindungseinstellungen'],
  ['config.baseUrl', 'Backend-URL'],
  ['config.clientId', 'Anwendungskennung'],
  ['config.save', 'Speichern und fortfahren']
];

const ES_PAIRS: string[][] = [
  ['language.switch', 'Idioma'],
  ['login.title', 'Iniciar sesión'],
  ['login.username', 'Usuario'],
  ['login.password', 'Contraseña'],
  ['login.submit', 'Iniciar sesión'],
  ['login.submitting', 'Iniciando sesión…'],
  ['login.reconfigure', 'Reconfigurar'],
  ['backend.switch', 'Cambiar backend'],
  ['backend.switch.current', 'Cambiar backend: {label} ▾'],
  ['config.title', 'Configuración de conexión'],
  ['config.baseUrl', 'URL del backend'],
  ['config.clientId', 'Identificador de aplicación'],
  ['config.save', 'Guardar y continuar']
];

const ZH_CN: Map<string, string> = buildMessages(ZH_CN_PAIRS);
const ZH_TW: Map<string, string> = buildMessages(ZH_TW_PAIRS);
const EN: Map<string, string> = buildMessages(EN_PAIRS);
const JA: Map<string, string> = buildMessages(JA_PAIRS);
const DE: Map<string, string> = buildMessages(DE_PAIRS);
const ES: Map<string, string> = buildMessages(ES_PAIRS);

export function messagesFor(locale: Locale): Map<string, string> {
  if (locale === 'zh-TW') {
    return ZH_TW;
  }
  if (locale === 'en') {
    return EN;
  }
  if (locale === 'ja') {
    return JA;
  }
  if (locale === 'de') {
    return DE;
  }
  if (locale === 'es') {
    return ES;
  }
  return ZH_CN;
}

export function translate(locale: Locale, key: string, params?: Map<string, string>): string {
  let template = messagesFor(locale).get(key);
  if (template === undefined) {
    template = messagesFor(DEFAULT_LOCALE).get(key);
  }
  if (template === undefined) {
    return key;
  }
  if (params === undefined) {
    return template;
  }
  const names: string[] = [];
  params.forEach((_value: string, name: string) => {
    names.push(name);
  });
  let result = template;
  for (let i = 0; i < names.length; i++) {
    const name = names[i];
    const value = params.get(name);
    if (value !== undefined) {
      result = result.replace(`{${name}}`, value);
    }
  }
  return result;
}
