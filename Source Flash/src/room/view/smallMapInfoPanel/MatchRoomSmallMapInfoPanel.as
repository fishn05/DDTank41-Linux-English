package room.view.smallMapInfoPanel
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.controls.SimpleBitmapButton;
   import com.pickgliss.ui.image.ScaleFrameImage;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.manager.LanguageMgr;
   import ddt.manager.SoundManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;
   import room.events.RoomPlayerEvent;
   import room.model.RoomInfo;
   import room.view.chooseMap.MatchRoomSetView;
   
   public class MatchRoomSmallMapInfoPanel extends BaseSmallMapInfoPanel
   {
       
      
      private var _teamPic:Bitmap;
      
      private var _btn:SimpleBitmapButton;
      
      protected var _timeType:ScaleFrameImage;

      private var _englishTimeCaption:Sprite;

      private var _englishTimeText:TextField;
      
      public function MatchRoomSmallMapInfoPanel()
      {
         super();
      }
      
      private function removeEvents() : void
      {
         _info.selfRoomPlayer.removeEventListener(RoomPlayerEvent.IS_HOST_CHANGE,this.__update);
         removeEventListener(MouseEvent.CLICK,this.__onClick);
      }
      
      override protected function initView() : void
      {
         super.initView();
         this._teamPic = ComponentFactory.Instance.creatBitmap("asset.room.view.smallMapInfoPanel.roomSmallMapInfoPanelTeamIconAsset");
         addChild(this._teamPic);
         this._timeType = ComponentFactory.Instance.creatComponentByStylename("asset.room.view.smallMapInfoPanel.secondsAsset");
         addChild(this._timeType);
         this._englishTimeCaption = new Sprite();
         this._englishTimeCaption.mouseEnabled = false;
         this._englishTimeCaption.mouseChildren = false;
         this._englishTimeCaption.x = this._timeType.x;
         this._englishTimeCaption.y = this._timeType.y;
         this._englishTimeCaption.graphics.lineStyle(1,0xD6A655);
         this._englishTimeCaption.graphics.beginFill(0x593513);
         this._englishTimeCaption.graphics.drawRoundRect(0,0,80,23,4,4);
         this._englishTimeCaption.graphics.endFill();
         this._englishTimeText = new TextField();
         var format:TextFormat = new TextFormat("_sans",12,0xFFF2D0,true);
         format.align = "center";
         this._englishTimeText.defaultTextFormat = format;
         this._englishTimeText.selectable = false;
         this._englishTimeText.mouseEnabled = false;
         this._englishTimeText.width = 80;
         this._englishTimeText.height = 23;
         this._englishTimeCaption.addChild(this._englishTimeText);
         addChild(this._englishTimeCaption);
         this.updateEnglishTurnTime(1);
         this._btn = ComponentFactory.Instance.creatComponentByStylename("asset.room.view.smallMapInfoPanel.roomSmallMapInfoPanelButtton");
         this._btn.tipData = LanguageMgr.GetTranslation("tank.room.RoomIIMapSet.room2");
         addChild(this._btn);
      }
      
      protected function updateEnglishTurnTime(frame:int) : void
      {
         this._timeType.setFrame(frame);
         this._timeType.visible = false;
         var seconds:Array = [5,7,10,15];
         this._englishTimeCaption.visible = frame >= 1 && frame <= seconds.length;
         this._englishTimeText.text = this._englishTimeCaption.visible ? seconds[frame - 1] + " sec" : "";
      }

      override public function set info(param1:RoomInfo) : void
      {
         super.info = param1;
         if(_info)
         {
            _info.selfRoomPlayer.addEventListener(RoomPlayerEvent.IS_HOST_CHANGE,this.__update);
         }
         if(_info && _info.selfRoomPlayer.isHost)
         {
            this._btn.visible = buttonMode = true;
            addEventListener(MouseEvent.CLICK,this.__onClick);
         }
         else
         {
            this._btn.visible = buttonMode = false;
            removeEventListener(MouseEvent.CLICK,this.__onClick);
         }
      }
      
      private function __update(param1:RoomPlayerEvent) : void
      {
         if(_info.selfRoomPlayer.isHost)
         {
            this._btn.visible = buttonMode = true;
            addEventListener(MouseEvent.CLICK,this.__onClick);
         }
         else
         {
            this._btn.visible = buttonMode = false;
            removeEventListener(MouseEvent.CLICK,this.__onClick);
         }
      }
      
      public function set _actionStatus(param1:Boolean) : void
      {
         if(param1)
         {
            buttonMode = true;
            addEventListener(MouseEvent.CLICK,this.__onClick);
         }
         else
         {
            buttonMode = false;
            removeEventListener(MouseEvent.CLICK,this.__onClick);
         }
      }
      
      protected function __onClick(param1:MouseEvent) : void
      {
         SoundManager.instance.play("008");
         var _loc2_:MatchRoomSetView = new MatchRoomSetView();
         _loc2_.showMatchRoomSetView();
      }
      
      override public function dispose() : void
      {
         this.removeEvents();
         ObjectUtils.disposeObject(this._englishTimeCaption);
         this._englishTimeCaption = null;
         this._englishTimeText = null;
         this._timeType.dispose();
         this._timeType = null;
         removeChild(this._teamPic);
         this._teamPic.bitmapData.dispose();
         this._teamPic = null;
         this._btn.dispose();
         this._btn = null;
         super.dispose();
      }
      
      override protected function updateView() : void
      {
         super.updateView();
         this.updateEnglishTurnTime(!!Boolean(_info) ? int(int(_info.timeType)) : int(int(1)));
      }
   }
}
