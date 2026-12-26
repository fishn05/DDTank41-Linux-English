package game.view.experience
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.manager.EnthrallManager;
   import ddt.manager.SoundManager;
   import ddt.manager.TimeManager;
   import ddt.utils.PositionUtils;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.GameManager;
   import room.model.RoomInfo;
   
   public class ExpTotalItem extends Sprite implements Disposeable
   {
       
      
      public var value:Number;
      
      private var _expTxt:Bitmap;
      
      private var _exploitTxt:Bitmap;
      
      private var _expNumTxt:ExpTotalNums;
      
      private var _exploitNumTxt:ExpTotalNums;
      
      private var _bg:Bitmap;
      
      private var _bitmap:Bitmap;
      
      private var _speed:Number;

      private var _englishCaptions:Array;
      
      private var _enthrallBit:Bitmap;
      
      public function ExpTotalItem()
      {
         super();
         this.init();
      }
      
      protected function init() : void
      {
         this._speed = 0.05;
         this._bg = ComponentFactory.Instance.creatBitmap("asset.experience.rightViewTotalBg");
         this._bitmap = ComponentFactory.Instance.creatBitmap("asset.experience.rightViewTotalTxt");
         this._enthrallBit = ComponentFactory.Instance.creatBitmap("asset.core.EnthrallIcon");
         this._expTxt = ComponentFactory.Instance.creatBitmap("asset.experience.TotalExpTxt");
         if(GameManager.Instance.Current.roomType != RoomInfo.MATCH_ROOM && GameManager.Instance.Current.roomType != RoomInfo.CHALLENGE_ROOM)
         {
            this._expTxt.y += 17;
         }
         else
         {
            this._exploitTxt = ComponentFactory.Instance.creatBitmap("asset.experience.TotalExploitTxt");
         }
         PositionUtils.setPos(this,"experience.RightViewTotalPos");
         addChild(this._bg);
         addChild(this._bitmap);
         addChild(this._expTxt);
         if(this._exploitTxt)
         {
            addChild(this._exploitTxt);
         }
         this._englishCaptions = [];
         this.addEnglishTotal(this._bitmap,"Total",20);
         this.addEnglishTotal(this._expTxt,"XP",18);
         if(this._exploitTxt)
         {
            this.addEnglishTotal(this._exploitTxt,"Merit",18);
         }
      }

      private function addEnglishTotal(asset:Bitmap, label:String, size:int) : void
      {
         var caption:Sprite = new Sprite();
         caption.mouseEnabled = false;
         caption.mouseChildren = false;
         caption.x = asset.x;
         caption.y = asset.y;
         caption.graphics.lineStyle(1,0xD6A655);
         caption.graphics.beginFill(0x593513);
         caption.graphics.drawRoundRect(0,0,asset.width,asset.height,4,4);
         caption.graphics.endFill();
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
         caption.addChild(field);
         addChild(caption);
         this._englishCaptions.push(caption);
      }
      
      private function addExploitTxt() : void
      {
         this._exploitNumTxt = new ExpTotalNums(ExpTotalNums.EXPLOIT);
         PositionUtils.setPos(this._exploitNumTxt,"experience.TotalItemNumTxtPos");
         this._exploitNumTxt.maxValue = 10000;
         this._exploitNumTxt.y += 34;
         addChild(this._exploitNumTxt);
      }
      
      protected function addTxt() : void
      {
         this._expNumTxt = new ExpTotalNums(ExpTotalNums.EXPERIENCE);
         PositionUtils.setPos(this._expNumTxt,"experience.TotalItemNumTxtPos");
         this._expNumTxt.maxValue = 10000;
         if(GameManager.Instance.Current.roomType != RoomInfo.MATCH_ROOM && GameManager.Instance.Current.roomType != RoomInfo.CHALLENGE_ROOM)
         {
            this._expNumTxt.y += 17;
         }
         addChild(this._expNumTxt);
         if(EnthrallManager.getInstance().isEnthrall && TimeManager.Instance.totalGameTime >= EnthrallManager.STATE_3)
         {
            addChild(this._enthrallBit);
         }
      }
      
      public function playGreenLight() : void
      {
         if(this._exploitNumTxt != null)
         {
            this._exploitNumTxt.playLight();
            SoundManager.instance.play("146");
         }
      }
      
      public function playRedLight() : void
      {
         if(this._expNumTxt != null)
         {
            this._expNumTxt.playLight();
            SoundManager.instance.play("146");
         }
      }
      
      public function updateTotalExp(param1:Number) : void
      {
         if(this._expNumTxt == null)
         {
            this.addTxt();
         }
         this._expNumTxt.setValue(param1);
      }
      
      public function updateTotalExploit(param1:Number) : void
      {
         if(GameManager.Instance.Current.roomType != RoomInfo.MATCH_ROOM && GameManager.Instance.Current.roomType != RoomInfo.CHALLENGE_ROOM)
         {
            return;
         }
         if(!this._exploitNumTxt)
         {
            this.addExploitTxt();
         }
         this._exploitNumTxt.setValue(param1);
      }
      
      public function dispose() : void
      {
         for each(var caption:Sprite in this._englishCaptions)
         {
            ObjectUtils.disposeObject(caption);
         }
         this._englishCaptions = null;
         if(this._expTxt)
         {
            ObjectUtils.disposeObject(this._expTxt);
            this._expTxt = null;
         }
         if(this._exploitTxt)
         {
            ObjectUtils.disposeObject(this._exploitTxt);
            this._exploitTxt = null;
         }
         if(this._bg)
         {
            ObjectUtils.disposeObject(this._bg);
            this._bg = null;
         }
         if(this._bitmap)
         {
            ObjectUtils.disposeObject(this._bitmap);
            this._bitmap = null;
         }
         if(this._expNumTxt)
         {
            this._expNumTxt.dispose();
            this._expNumTxt = null;
         }
         if(this._exploitNumTxt)
         {
            this._exploitNumTxt.dispose();
            this._exploitNumTxt = null;
         }
         if(this._enthrallBit)
         {
            ObjectUtils.disposeObject(this._enthrallBit);
         }
         this._enthrallBit = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}
