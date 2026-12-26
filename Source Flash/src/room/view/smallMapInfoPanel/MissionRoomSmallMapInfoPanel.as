package room.view.smallMapInfoPanel
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.image.ScaleFrameImage;
   import com.pickgliss.ui.text.FilterFrameText;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.manager.MapManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class MissionRoomSmallMapInfoPanel extends BaseSmallMapInfoPanel
   {
       
      
      protected var _modeTitle:Bitmap;
      
      protected var _mode:Bitmap;
      
      protected var _diffTitle:Bitmap;
      
      protected var _diff:ScaleFrameImage;
      
      protected var _levelRangeTitle:Bitmap;
      
      protected var _levelRange:FilterFrameText;
      
      private var _englishDetails:Sprite;

      private var _englishDifficulty:TextField;

      private var _englishTitle:TextField;
      
      protected var _titleContainer:Sprite;
      
      public function MissionRoomSmallMapInfoPanel()
      {
         super();
      }
      
      override protected function initView() : void
      {
         super.initView();
         this._diffTitle = ComponentFactory.Instance.creatBitmap("asset.room.levelAsset");
         addChild(this._diffTitle);
         this._modeTitle = ComponentFactory.Instance.creatBitmap("asset.room.modeAsset");
         addChild(this._modeTitle);
         this._levelRangeTitle = ComponentFactory.Instance.creatBitmap("asset.room.levelRangeAsset");
         addChild(this._levelRangeTitle);
         this._mode = ComponentFactory.Instance.creatBitmap("asset.room.dungeonTxtAsset");
         addChild(this._mode);
         this._diff = ComponentFactory.Instance.creatComponentByStylename("asset.room.diffAsset");
         addChild(this._diff);
         this._levelRange = ComponentFactory.Instance.creatComponentByStylename("assest.room.levelRangeTxt");
         addChild(this._levelRange);
         this._titleContainer = ComponentFactory.Instance.creatCustomObject("asset.room.smallMapTitleContainer");
         addChild(this._titleContainer);
         this._englishDetails = new Sprite();
         this._englishDetails.mouseEnabled = false;
         this._englishDetails.mouseChildren = false;
         addChild(this._englishDetails);
         this.addEnglishDetail(this._englishDetails,"Mode",15,64,42,21,11);
         this.addEnglishDetail(this._englishDetails,"Dungeon",58,64,105,21,12);
         this.addEnglishDetail(this._englishDetails,"Difficulty",15,86,63,21,11);
         this._englishDifficulty = this.addEnglishDetail(this._englishDetails,"",79,85,99,22,12);
         this.addEnglishDetail(this._englishDetails,"Level",162,24,40,21,11);
         this._englishTitle = this.addEnglishDetail(this._titleContainer,"",0,0,145,40,11);
         this._englishTitle.multiline = true;
         this._englishTitle.wordWrap = true;
      }

      private function addEnglishDetail(target:Sprite, label:String, left:Number, top:Number, captionWidth:Number, captionHeight:Number, size:int) : TextField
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
         target.addChild(caption);
         return field;
      }
      
      override protected function updateView() : void
      {
         super.updateView();
         var shown:Boolean = _info && _info.mapId != 0 && _info.mapId != 10000;
         this._englishDetails.visible = this._levelRange.visible = this._titleContainer.visible = shown;
         this._modeTitle.visible = this._diffTitle.visible = this._levelRangeTitle.visible = this._mode.visible = this._diff.visible = false;
         this.solveLeveRange();
         var difficulties:Array = ["Easy","Normal","Hard","Heroic"];
         this._englishDifficulty.text = _info && _info.hardLevel >= 0 && _info.hardLevel < difficulties.length ? difficulties[_info.hardLevel] : "";
         this._englishTitle.text = shown ? MapManager.getMapName(_info.mapId) : "";
      }

      private function solveLeveRange() : void
      {
         var _loc2_:Array = null;
         if(_info == null || _info.mapId == 0 || _info.mapId == 10000)
         {
            return;
         }
         var _loc1_:String = MapManager.getDungeonInfo(_info.mapId).AdviceTips;
         if(_loc1_)
         {
            _loc2_ = _loc1_.split("|");
            this._levelRange.text = "";
            if(_info.hardLevel >= _loc2_.length)
            {
               return;
            }
            this._levelRange.text = _loc2_[_info.hardLevel];
         }
      }
      
      override public function dispose() : void
      {
         ObjectUtils.disposeObject(this._englishDetails);
         this._englishDetails = null;
         this._englishDifficulty = null;
         this._englishTitle = null;
         removeChild(this._modeTitle);
         this._modeTitle.bitmapData.dispose();
         this._modeTitle = null;
         if(this._mode)
         {
            if(this._mode.parent)
            {
               this._mode.parent.removeChild(this._mode);
            }
            this._mode.bitmapData.dispose();
            this._mode = null;
         }
         removeChild(this._diffTitle);
         this._diffTitle.bitmapData.dispose();
         this._diffTitle = null;
         this._diff.dispose();
         this._diff = null;
         removeChild(this._levelRangeTitle);
         this._levelRangeTitle.bitmapData.dispose();
         this._levelRangeTitle = null;
         this._levelRange.dispose();
         this._levelRange = null;
         ObjectUtils.disposeAllChildren(this._titleContainer);
         removeChild(this._titleContainer);
         this._titleContainer = null;
         super.dispose();
      }
   }
}
