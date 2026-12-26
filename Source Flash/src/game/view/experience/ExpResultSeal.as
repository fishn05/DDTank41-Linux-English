package game.view.experience
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.utils.PositionUtils;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ExpResultSeal extends Sprite implements Disposeable
   {
      
      public static const WIN:String = "win";
      
      public static const LOSE:String = "lose";
       
      
      private var _luckyShapes:Vector.<DisplayObject>;
      
      private var _luckyExp:Boolean;
      
      private var _luckyOffer:Boolean;
      
      private var _bitmap:Sprite;
      
      private var _starMc:MovieClip;
      
      private var _effectMc:MovieClip;
      
      private var _result:String;
      
      public function ExpResultSeal(param1:String = "lose", param2:Boolean = false, param3:Boolean = false)
      {
         this._luckyShapes = new Vector.<DisplayObject>();
         super();
         this._result = param1;
         this._luckyExp = param2;
         this._luckyOffer = param3;
         this.init();
      }
      
      protected function init() : void
      {
         PositionUtils.setPos(this,"experience.ResultSealPos");
         if(this._result == WIN)
         {
            this._bitmap = this.createEnglishSeal("asset.experience.rightViewWin","Victory",26,0x76511A,0xE8C663);
            this._starMc = ComponentFactory.Instance.creat("experience.WinStar");
            this._effectMc = ComponentFactory.Instance.creat("experience.WinEffectLight");
            addChild(this._starMc);
            addChildAt(this._effectMc,0);
         }
         else
         {
            this._bitmap = this.createEnglishSeal("asset.experience.rightViewLose","Defeat",26,0x253E59,0x8EBAD6);
         }
         addChild(this._bitmap);
         if(this._luckyExp)
         {
            this._luckyShapes.push(this.createEnglishSeal("asset.expView.LuckyExp","2x XP",18,0x253E59,0x8EBAD6));
         }
         if(this._luckyOffer)
         {
            this._luckyShapes.push(this.createEnglishSeal("asset.expView.LuckyOffer","2x Merit",16,0x253E59,0x8EBAD6));
         }
         var _loc1_:Point = ComponentFactory.Instance.creat("experience.ResultSealLuckyLeft");
         var _loc2_:int = 0;
         while(_loc2_ < this._luckyShapes.length)
         {
            this._luckyShapes[_loc2_].x = _loc1_.x + _loc2_ * 124;
            addChild(this._luckyShapes[_loc2_]);
            _loc2_++;
         }
      }
      
      private function createEnglishSeal(resource:String, label:String, size:int, fill:uint, border:uint) : Sprite
      {
         var asset:Bitmap = ComponentFactory.Instance.creatBitmap(resource);
         var seal:Sprite = new Sprite();
         seal.mouseEnabled = false;
         seal.mouseChildren = false;
         seal.x = asset.x;
         seal.y = asset.y;
         seal.graphics.lineStyle(2,border);
         seal.graphics.beginFill(fill);
         seal.graphics.drawRoundRect(0,0,asset.width,asset.height,16,16);
         seal.graphics.endFill();
         var field:TextField = new TextField();
         var format:TextFormat = new TextFormat("_sans",size,0xFFF2D0,true);
         format.align = "center";
         field.defaultTextFormat = format;
         field.selectable = false;
         field.mouseEnabled = false;
         field.y = Math.max(0,(asset.height - size * 1.4) / 2);
         field.width = asset.width;
         field.height = asset.height;
         field.text = label;
         seal.addChild(field);
         return seal;
      }

      public function dispose() : void
      {
         if(this._starMc && this._starMc.parent)
         {
            this._starMc.parent.removeChild(this._starMc);
         }
         if(this._effectMc && this._effectMc.parent)
         {
            this._effectMc.parent.removeChild(this._effectMc);
         }
         this._starMc = null;
         this._effectMc = null;
         if(this._bitmap)
         {
            ObjectUtils.disposeObject(this._bitmap);
            this._bitmap = null;
         }
         if(parent)
         {
            parent.removeChild(this);
         }
         var _loc1_:DisplayObject = this._luckyShapes.shift();
         while(_loc1_ != null)
         {
            ObjectUtils.disposeObject(_loc1_);
            _loc1_ = this._luckyShapes.shift();
         }
      }
   }
}
