import { display } from "@kit.ArkUI";
import { BusinessError } from "@ohos.base";
import { hilog } from "@kit.PerformanceAnalysisKit";
import { preferences } from "@kit.ArkData";

const TAG = 'PreferenceUtils';

const TEXT_FONT_SIZE = 'textFontSize';
const TEXT_FONT_WEIGHT = 'textFontWeight';
const TEXT_FONT = 'textFont';
export class  PreferenceUtils{
  preference?:preferences.Preferences;

  getTextFontPreference(context:Context){
    try {
      this.preference = preferences.getPreferencesSync(context,{name:'TextFontPreference'})
      hilog.info(0x0000, TAG, 'create preference success');
    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG, `create preference faile. code: ${error.code}, message:${err.message}`);
    }
  }

  getFontSize():number {
    let textFontSize:number = 0;
    try {
      textFontSize = this.preference?.getSync(TEXT_FONT_SIZE,0) as number;
    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG, `getSync fontSize preference data faile. code: ${error.code}, message:${err.message}`);
    }
    return textFontSize;
  }

  getFontWeight():number {
    let textFontWeight: number = 0;
    try {
      textFontWeight = this.preference?.getSync(TEXT_FONT_WEIGHT,400) as number;
    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG, `getSync fontWeight preference data faile. code: ${error.code}, message:${err.message}`);
    }
    return textFontWeight;
  }

  // Get Font
  getFont(): string {
    let textFont: string = '';
    try {
      textFont = this.preference?.getSync(TEXT_FONT, '') as string;
    } catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG, `getSync font preference data faile. code: ${error.code}, message:${err.message}`);
    }
    return textFont;
  }

  saveModifyFont(textFont: string){
    try {
      this.preference?.putSync(TEXT_FONT,textFont)
      this.preference?.flush((err:BusinessError)=>{
        if (err) {
          hilog.error(0x0000, TAG, `Failed to flush. code:${err.code}, message:${err.message}`);
          return;
        }
        hilog.info(0x0000, TAG, 'Succeeded in flushing.');
      })

    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG,
        `putSync or flush font preference data faile. code: ${error.code}, message:${err.message}`);
    }
  }

  saveModifyFontSize(fontVValue:number){
    try {
      this.preference?.putSync(TEXT_FONT_SIZE,fontVValue);
      this.preference?.flush((err:BusinessError)=>{
        if (err) {
          hilog.error(0x0000, TAG, `Failed to flush. code:${err.code}, message:${err.message}`);
          return;
        }
      })
    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG,
        `putSync or flush fontSize preference data faile. code: ${error.code}, message:${err.message}`);
    }
  }

  saveModifyFontWeight(fontValue:number){
    try {
      this.preference?.putSync(TEXT_FONT_WEIGHT, fontValue);
      this.preference?.flush((err: BusinessError) => {
        if (err) {
          hilog.error(0x0000, TAG, `Failed to flush. code:${err.code}, message:${err.message}`);
          return;
        }
        hilog.info(0x0000, TAG, 'Succeeded in flushing.');
      })
    }catch (err) {
      let error = err as BusinessError;
      hilog.error(0x0000, TAG,
        `putSync or flush fontWeight preference data faile. code: ${error.code}, message:${err.message}`);
    }
  }

}

export default new PreferenceUtils();


export  function registerMyFont(uiContext:UIContext){
  try {
    uiContext.getFont().registerFont({
      familyName:$r('app.string.HarmonyOS_Italic'),
      familySrc:$rawfile('HarmonyOS_SansItalic.ttf')
    })
    uiContext.getFont().registerFont({
      familyName: $r('app.string.HarmonyOS_Condensed'),
      familySrc: $rawfile('HarmonyOS_Condensed.ttf')
    });
  }catch (err) {
    let error = err as BusinessError;
    hilog.error(0x0000, TAG, `registerFont faile. code: ${error.code}, message:${err.message}`);
  }
}


export  function  fp2pxUtil(fp:number):string {
  const  pxStr:string = 'px';
  let pxVal:number = 0;
  let  displayClass :display.Display | null = null
  try {
    displayClass = display.getDefaultDisplaySync();
    pxVal = fp * (displayClass.densityDPI/160)
  }catch (err) {
    let error = err as BusinessError;
    hilog.error(0x0000, TAG,  `get densityDPI faile. code: ${error.code}, message:${err.message}`);
  }
  return pxVal + pxStr;
}