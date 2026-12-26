package room.view.smallMapInfoPanel
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.controls.SimpleBitmapButton;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.manager.LanguageMgr;
   import ddt.manager.MapManager;
   import ddt.manager.SoundManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;
   import room.events.RoomPlayerEvent;
   import room.model.RoomInfo;
   import room.view.chooseMap.ChallengeChooseMapView;
   
   public class ChallengeRoomSmallMapInfoPanel extends MatchRoomSmallMapInfoPanel implements Disposeable
   {
       
      
      private var _btn:SimpleBitmapButton;
      
      private var _roomType:Bitmap;
      
      private var _mapChooser:ChallengeChooseMapView;
      
      private var _englishMapTitle:TextField;
      
      private var _titleIconContainer:Sprite;
      
      public function ChallengeRoomSmallMapInfoPanel()
      {
         super();
      }
      
      override public function dispose() : void
      {
         ObjectUtils.disposeAllChildren(this._titleIconContainer);
         this._englishMapTitle = null;
         _info.selfRoomPlayer.removeEventListener(RoomPlayerEvent.IS_HOST_CHANGE,this.__update);
         removeChild(this._roomType);
         removeChild(this._btn);
         this._btn.dispose();
         this._btn = null;
         this._roomType = null;
         if(this._mapChooser)
         {
            this._mapChooser.dispose();
            this._mapChooser = null;
         }
         super.dispose();
         if(parent)
         {
            parent.removeChild(this);
         }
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
            buttonMode = true;
            addEventListener(MouseEvent.CLICK,this.__onClick);
         }
         else
         {
            buttonMode = true;
            removeEventListener(MouseEvent.CLICK,this.__onClick);
         }
         this.__update();
      }
      
      public function shine() : void
      {
      }
      
      public function stopShine() : void
      {
      }
      
      override protected function initView() : void
      {
         super.initView();
         this._mapChooser = new ChallengeChooseMapView();
         this._btn = ComponentFactory.Instance.creatComponentByStylename("asset.room.view.smallMapInfoPanel.roomSmallMapInfoPanelButtton");
         this._roomType = ComponentFactory.Instance.creatBitmap("asset.room.view.smallMapInfoPanel.roomSmallMapInfoPanelTeamIconAsset");
         this._titleIconContainer = ComponentFactory.Instance.creatCustomObject("room.ChallengeMapSetPanelTitleSprite");
         updateEnglishTurnTime(2);
         this._btn.tipData = LanguageMgr.GetTranslation("tank.room.RoomIIMapSet.room2");
         addChild(this._roomType);
         addChild(this._btn);
         addChild(this._titleIconContainer);
         this._titleIconContainer.mouseEnabled = false;
         this._titleIconContainer.mouseChildren = false;
         this._titleIconContainer.graphics.lineStyle(1,0xD6A655);
         this._titleIconContainer.graphics.beginFill(0x593513);
         this._titleIconContainer.graphics.drawRoundRect(0,0,145,40,4,4);
         this._titleIconContainer.graphics.endFill();
         this._englishMapTitle = new TextField();
         var format:TextFormat = new TextFormat("_sans",11,0xFFF2D0,true);
         format.align = "center";
         this._englishMapTitle.defaultTextFormat = format;
         this._englishMapTitle.selectable = false;
         this._englishMapTitle.mouseEnabled = false;
         this._englishMapTitle.multiline = true;
         this._englishMapTitle.wordWrap = true;
         this._englishMapTitle.width = 145;
         this._englishMapTitle.height = 40;
         this._titleIconContainer.addChild(this._englishMapTitle);
         this._titleIconContainer.visible = false;
         buttonMode = true;
      }
      
      override protected function __onClick(param1:MouseEvent) : void
      {
         SoundManager.instance.play("045");
         this._mapChooser.show();
      }
      
      private function __update(param1:RoomPlayerEvent = null) : void
      {
         if(_info.selfRoomPlayer.isHost)
         {
            buttonMode = this._btn.visible = true;
            addEventListener(MouseEvent.CLICK,this.__onClick);
         }
         else
         {
            buttonMode = this._btn.visible = false;
            removeEventListener(MouseEvent.CLICK,this.__onClick);
         }
      }
      
      override protected function updateView() : void
      {
         super.updateView();
         this._titleIconContainer.visible = _info && _info.mapId != 0;
         var name:String = _info ? MapManager.getMapName(_info.mapId) : "";
         this._englishMapTitle.text = name && name.length > 0 ? name : LanguageMgr.GetTranslation("tank.manager.MapManager.random");
      }
   }
}
