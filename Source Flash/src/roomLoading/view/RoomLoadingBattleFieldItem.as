package roomLoading.view
{
   import com.pickgliss.events.UIModuleEvent;
   import com.pickgliss.loader.BaseLoader;
   import com.pickgliss.loader.DisplayLoader;
   import com.pickgliss.loader.LoaderEvent;
   import com.pickgliss.loader.LoaderManager;
   import com.pickgliss.loader.UIModuleLoader;
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.data.UIModuleTypes;
   import ddt.manager.PathManager;
   import ddt.manager.MapManager;
   import ddt.manager.LanguageMgr;
   import ddt.utils.PositionUtils;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.GameManager;
   import room.RoomManager;
   import room.model.RoomInfo;
   
   public class RoomLoadingBattleFieldItem extends Sprite implements Disposeable
   {
       
      
      private var _mapId:int;
      
      private var _bg:Bitmap;
      
      private var _mapLoader:DisplayLoader;
      
      private var _fieldBg:Bitmap;
      
      
      private var _map:Bitmap;
      
      private var _fieldName:Sprite;
      
      public function RoomLoadingBattleFieldItem(param1:int = -1)
      {
         var mapId:int = param1;
         super();
         if(RoomManager.Instance.current.mapId > 0)
         {
            mapId = RoomManager.Instance.current.mapId;
         }
         this._mapId = mapId;
         try
         {
            this.init();
            return;
         }
         catch(error:Error)
         {
            UIModuleLoader.Instance.addEventListener(UIModuleEvent.UI_MODULE_COMPLETE,__onScaleBitmapLoaded);
            UIModuleLoader.Instance.addUIModuleImp(UIModuleTypes.CORE_SCALE_BITMAP);
            return;
         }
      }
      
      private function __onScaleBitmapLoaded(param1:UIModuleEvent) : void
      {
         if(param1.module == UIModuleTypes.CORE_SCALE_BITMAP)
         {
            UIModuleLoader.Instance.removeEventListener(UIModuleEvent.UI_MODULE_COMPLETE,this.__onScaleBitmapLoaded);
            this.init();
         }
      }
      
      private function init() : void
      {
         this._bg = ComponentFactory.Instance.creatBitmap("asset.roomLoading.BattleFieldBg");
         this._fieldBg = ComponentFactory.Instance.creatBitmap("asset.roomLoading.FieldNameBg");
         addChild(this._bg);
         this._mapLoader = LoaderManager.Instance.creatLoader(this.solveMapPath(1),BaseLoader.BITMAP_LOADER);
         this._mapLoader.addEventListener(LoaderEvent.COMPLETE,this.__onLoadComplete);
         LoaderManager.Instance.startLoad(this._mapLoader);
         var nameId:int = GameManager.Instance.Current && GameManager.Instance.Current.gameMode == 8 ? 1133 : this._mapId;
         var name:String = MapManager.getMapName(nameId);
         if(!name || name.length == 0)
         {
            name = LanguageMgr.GetTranslation("tank.manager.MapManager.random");
         }
         this._fieldName = this.createEnglishCaption(name,10,111,this._fieldBg.width - 10,36,12);
         var nameField:TextField = this._fieldName.getChildAt(0) as TextField;
         nameField.multiline = true;
         nameField.wordWrap = true;
         addChild(this._fieldBg);
         addChild(this._fieldName);
         addChild(this.createEnglishCaption("Battlefield",5,0,145,25,14));
      }
      
      private function __onLoadComplete(param1:LoaderEvent) : void
      {
         if(param1.currentTarget.isSuccess)
         {
            if(param1.currentTarget == this._mapLoader)
            {
               this._map = PositionUtils.setPos(Bitmap(this._mapLoader.content),"roomLoading.BattleFieldItemMapPos");
               this._map = Bitmap(this._mapLoader.content);
            }
         }
         if(this._map)
         {
            addChild(this._map);
         }
         addChild(this._fieldBg);
         if(this._fieldName)
         {
            addChild(this._fieldName);
         }
      }
      
      private function solveMapPath(param1:int) : String
      {
         var _loc2_:String = "samll_map";
         if(param1 == 2)
         {
            _loc2_ = "icon";
         }
         var _loc3_:String = PathManager.SITE_MAIN + "image/map/";
         if(GameManager.Instance.Current && GameManager.Instance.Current.gameMode == 8)
         {
            return _loc3_ + ("1133/" + _loc2_ + ".png");
         }
         if(RoomManager.Instance.current.type == RoomInfo.LANBYRINTH_ROOM && param1 != 2)
         {
            return _loc3_ + "214/samll_map.png";
         }
         return _loc3_ + (this._mapId.toString() + "/" + _loc2_ + ".png");
      }
      
      private function createEnglishCaption(label:String, left:Number, top:Number, captionWidth:Number, captionHeight:Number, size:int) : Sprite
      {
         var caption:Sprite = new Sprite();
         caption.mouseEnabled = false;
         caption.mouseChildren = false;
         caption.x = left;
         caption.y = top;
         caption.graphics.lineStyle(1,0xD6A655);
         caption.graphics.beginFill(0x593513);
         caption.graphics.drawRoundRect(0,0,captionWidth,captionHeight,4,4);
         caption.graphics.endFill();
         var field:TextField = new TextField();
         var format:TextFormat = new TextFormat("_sans",size,0xFFF2D0,true);
         format.align = "center";
         field.defaultTextFormat = format;
         field.selectable = false;
         field.mouseEnabled = false;
         field.width = captionWidth;
         field.height = captionHeight;
         field.text = label;
         caption.addChild(field);
         return caption;
      }

      public function dispose() : void
      {
         ObjectUtils.disposeAllChildren(this);
         this._mapLoader.removeEventListener(LoaderEvent.COMPLETE,this.__onLoadComplete);
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}
