package room.view.bigMapInfoPanel
{
   import com.pickgliss.ui.ComponentFactory;
   import com.pickgliss.ui.core.Disposeable;
   import com.pickgliss.ui.image.ScaleFrameImage;
   import com.pickgliss.ui.text.FilterFrameText;
   import com.pickgliss.utils.ObjectUtils;
   import ddt.events.RoomEvent;
   import ddt.manager.SocketManager;
   import ddt.manager.SoundManager;
   import ddt.view.MainToolBar;
   import ddt.view.SelectStateButton;
   import eliteGame.EliteGameController;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import room.model.RoomInfo;
   
   public class MatchRoomBigMapInfoPanel extends Sprite implements Disposeable
   {
       
      
      private var _bg:Bitmap;
      
      private var _info:RoomInfo;
      
      private var _guildModeBtn:SelectStateButton;
      
      private var _freeModeBtn:SelectStateButton;
      
      private var _gameModeIcon:ScaleFrameImage;
      
      private var _matchingPic:Sprite;
      
      private var _timeTxt:FilterFrameText;
      
      private var _timer:Timer;
      
      private var _eliteGame:Sprite;
      
      private var _eliteGameTimer:Timer;
      
      private var _eliteTime:int;

      private var _englishGameModeCaption:Sprite;

      private var _englishGameModeText:TextField;
      
      public function MatchRoomBigMapInfoPanel()
      {
         super();
         this.initView();
         this._freeModeBtn.addEventListener(MouseEvent.CLICK,this.__freeClickHandler);
         this._guildModeBtn.addEventListener(MouseEvent.CLICK,this.__guildClickHandler);
      }
      
      protected function initView() : void
      {
         this._bg = ComponentFactory.Instance.creatBitmap("asset.room.view.bigMapInfoPanel.mathRoomBigMapInfoPanelBgAsset");
         addChild(this._bg);
         this._freeModeBtn = ComponentFactory.Instance.creatCustomObject("asset.room.view.bigMapInfoPanel.freeModeButton");
         this._freeModeBtn.backGround = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.freeModeBtnAsset","Freestyle","No restrictions.\nMaps are chosen automatically.\nOpponents are matched by level.",13,11,false);
         this._freeModeBtn.overBackGround = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.freeModeBtnOverAsset","Freestyle","No restrictions.\nMaps are chosen automatically.\nOpponents are matched by level.",13,11,true);
         addChild(this._freeModeBtn);
         this._guildModeBtn = ComponentFactory.Instance.creatCustomObject("asset.room.view.bigMapInfoPanel.guildModeButton");
         this._guildModeBtn.backGround = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.guildModeBtnAsset","Guild","At least 2 players.\nAll players must belong to the same guild.",13,11,false);
         this._guildModeBtn.overBackGround = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.guildModeBtnOverAsset","Guild","At least 2 players.\nAll players must belong to the same guild.",13,11,true);
         addChild(this._guildModeBtn);
         this._eliteGame = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.eliteGameBtnAsset","Chicken Championship","Enter during the event. Level 30 required.\nWin to earn points; losses cost points.\nThe top 16 advance to the knockout stage.\nFinalists receive rewards.",13,10,false);
         addChild(this._eliteGame);
         this._eliteGame.visible = false;
         this._freeModeBtn.selected = this._freeModeBtn.enable = this._guildModeBtn.selected = this._guildModeBtn.enable = false;
         this._freeModeBtn.gray = this._freeModeBtn.gray = true;
         this._gameModeIcon = ComponentFactory.Instance.creatComponentByStylename("asset.room.view.bigMapInfoPanel.gameModeIcon");
         this.setEnglishGameMode(1);
         addChild(this._gameModeIcon);
         this._gameModeIcon.visible = false;
         this._englishGameModeCaption = this.createCaption(100,25,"Freestyle",12);
         this._englishGameModeCaption.x = this._gameModeIcon.x - 10;
         this._englishGameModeCaption.y = this._gameModeIcon.y + Math.max(0,this._gameModeIcon.height - 18);
         this._englishGameModeText = this._englishGameModeCaption.getChildAt(0) as TextField;
         this._englishGameModeCaption.visible = false;
         addChild(this._englishGameModeCaption);
         this._matchingPic = this.createEnglishPanel("asset.room.view.bigMapInfoPanel.matchingTxtAsset","Searching...","",16,11,false);
         this._matchingPic.x = Math.max(this._matchingPic.x,this._englishGameModeCaption.x + this._englishGameModeCaption.width + 6);
         this._matchingPic.visible = false;
         addChild(this._matchingPic);
         this._timeTxt = ComponentFactory.Instance.creatComponentByStylename("room.timeTxt");
         addChild(this._timeTxt);
         this._timer = new Timer(1000);
         this._timer.addEventListener(TimerEvent.TIMER,this.__timer);
      }
      
      private function createCaption(captionWidth:Number, captionHeight:Number, label:String, size:int) : Sprite
      {
         var caption:Sprite = new Sprite();
         caption.mouseEnabled = false;
         caption.mouseChildren = false;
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
         field.y = Math.max(0,(captionHeight - size * 1.4) / 2);
         field.text = label;
         caption.addChild(field);
         return caption;
      }

      private function createEnglishPanel(resource:String, title:String, description:String, titleSize:int, bodySize:int, highlighted:Boolean) : Sprite
      {
         // The old assets contain text panels; retain their dimensions and configured positions.
         var asset:Bitmap = ComponentFactory.Instance.creatBitmap(resource);
         var panel:Sprite = this.createCaption(asset.width,asset.height,title,titleSize);
         panel.x = asset.x;
         panel.y = asset.y;
         panel.graphics.clear();
         panel.graphics.lineStyle(highlighted ? 2 : 1,highlighted ? 0xFFF2D0 : 0xD6A655);
         panel.graphics.beginFill(highlighted ? 0x815020 : 0x593513);
         panel.graphics.drawRoundRect(0,0,asset.width,asset.height,4,4);
         panel.graphics.endFill();
         if(description.length > 0)
         {
            var heading:TextField = panel.getChildAt(0) as TextField;
            heading.y = 2;
            heading.height = 22;
            var body:TextField = new TextField();
            body.defaultTextFormat = new TextFormat("_sans",bodySize,0xFFF2D0);
            body.selectable = false;
            body.mouseEnabled = false;
            body.multiline = true;
            body.wordWrap = true;
            body.x = 5;
            body.y = 24;
            body.width = asset.width - 10;
            body.height = asset.height - 26;
            body.text = description;
            panel.addChild(body);
         }
         return panel;
      }

      private function setEnglishGameMode(frame:int) : void
      {
         this._gameModeIcon.setFrame(frame);
         if(this._englishGameModeText)
         {
            this._englishGameModeText.text = frame == 1 ? "Freestyle" : (frame == 2 ? "Guild" : "Event");
         }
      }

      public function set info(param1:RoomInfo) : void
      {
         if(this._info)
         {
            this._info.removeEventListener(RoomEvent.GAME_MODE_CHANGE,this.__update);
            this._info.removeEventListener(RoomEvent.STARTED_CHANGED,this.__startedHandler);
            this._info.removeEventListener(RoomEvent.PLAYER_STATE_CHANGED,this.__update);
            this._info.removeEventListener(RoomEvent.ADD_PLAYER,this.__update);
            this._info.removeEventListener(RoomEvent.REMOVE_PLAYER,this.__update);
            this._info.removeEventListener(RoomEvent.ROOMPLACE_CHANGED,this.__update);
            this._info = null;
         }
         this._info = param1;
         if(this._info)
         {
            this._info.addEventListener(RoomEvent.GAME_MODE_CHANGE,this.__update);
            this._info.addEventListener(RoomEvent.STARTED_CHANGED,this.__startedHandler);
            this._info.addEventListener(RoomEvent.PLAYER_STATE_CHANGED,this.__update);
            this._info.addEventListener(RoomEvent.ADD_PLAYER,this.__update);
            this._info.addEventListener(RoomEvent.REMOVE_PLAYER,this.__update);
            this._info.addEventListener(RoomEvent.ROOMPLACE_CHANGED,this.__update);
            if(this._info.type == RoomInfo.RANK_ROOM)
            {
               this._eliteTime = EliteGameController.Instance.leftTime;
               this._timeTxt.text = this._eliteTime < 10 ? "0" + this._eliteTime : this._eliteTime.toString();
               this._eliteGameTimer = new Timer(1000);
               this._eliteGameTimer.addEventListener(TimerEvent.TIMER,this.__eliteGameTimerHandler);
               this._eliteGameTimer.start();
            }
         }
         this.updateView();
         this.updateBtns();
      }
      
      private function __eliteGameTimerHandler(param1:TimerEvent) : void
      {
         --this._eliteTime;
         this._eliteTime = this._eliteTime < 0 ? int(int(0)) : int(int(this._eliteTime));
         this._timeTxt.text = this._eliteTime < 10 ? "0" + this._eliteTime : this._eliteTime + "";
      }
      
      private function __update(param1:RoomEvent) : void
      {
         this.updateView();
         this.updateBtns();
      }
      
      private function __startedHandler(param1:RoomEvent) : void
      {
         if(this._info.started)
         {
            if(!this._timer.running)
            {
               if(this._eliteGameTimer)
               {
                  this._eliteGameTimer.removeEventListener(TimerEvent.TIMER,this.__eliteGameTimerHandler);
                  this._eliteGameTimer = null;
               }
               this._timeTxt.text = "00";
               this._timer.start();
            }
         }
         else
         {
            this._timer.stop();
            this._timer.reset();
            if(this._info.gameMode == RoomInfo.BOTH_MODE && this._info.selfRoomPlayer.isHost)
            {
               SocketManager.Instance.out.sendGameStyle(RoomInfo.GUILD_MODE);
            }
         }
         this.updateView();
         this.updateBtns();
      }
      
      private function __timer(param1:TimerEvent) : void
      {
         var _loc2_:uint = this._timer.currentCount / 60;
         var _loc3_:uint = this._timer.currentCount % 60;
         this._timeTxt.text = _loc3_ > 9 ? _loc3_.toString() : "0" + _loc3_;
         if(this._timer.currentCount == 20)
         {
            if(!this._info.selfRoomPlayer.isHost && !this._info.selfRoomPlayer.isViewer)
            {
               MainToolBar.Instance.setReturnEnable(true);
               dispatchEvent(new RoomEvent(RoomEvent.TWEENTY_SEC));
            }
         }
      }
      
      private function updateView() : void
      {
         if(this._freeModeBtn && this._gameModeIcon && this._matchingPic)
         {
            if(this._info)
            {
               if(this._info.type == RoomInfo.RANK_ROOM)
               {
                  this._gameModeIcon.visible = this._matchingPic.visible = this._timeTxt.visible = true;
                  this._matchingPic.visible = this._info.started;
                  this._eliteGame.visible = this._freeModeBtn.visible = this._guildModeBtn.visible = false;
                  this.setEnglishGameMode(3);
               }
               else if(this._info.type == RoomInfo.SCORE_ROOM)
               {
                  this._gameModeIcon.visible = this._matchingPic.visible = this._timeTxt.visible = this._info.started;
                  this._eliteGame.visible = !this._info.started;
                  this._freeModeBtn.visible = this._guildModeBtn.visible = false;
                  this.setEnglishGameMode(3);
               }
               else
               {
                  this._eliteGame.visible = false;
                  this._freeModeBtn.visible = this._guildModeBtn.visible = !this._info.started;
                  this._gameModeIcon.visible = this._matchingPic.visible = this._timeTxt.visible = this._info.started;
                  if(this._info.gameMode != RoomInfo.BOTH_MODE)
                  {
                     this.setEnglishGameMode(this._info.gameMode + 1);
                  }
                  if(this._info.gameMode == RoomInfo.LEAGE_ROOM)
                  {
                     this.setEnglishGameMode(1);
                  }
                  if(this._info.gameMode == RoomInfo.GUILD_LEAGE_MODE)
                  {
                     this.setEnglishGameMode(2);
                  }
               }
            }
            else
            {
               this._eliteGame.visible = this._freeModeBtn.visible = this._guildModeBtn.visible = this._gameModeIcon.visible = this._matchingPic.visible = this._timeTxt.visible = false;
            }
         }
         this._englishGameModeCaption.visible = this._gameModeIcon.visible;
      }
      
      private function updateBtns() : void
      {
         var _loc1_:Boolean = false;
         _loc1_ = this._info.canPlayGuidMode();
         if(this._freeModeBtn && this._gameModeIcon)
         {
            this._guildModeBtn.selected = this._info && this._info.gameMode == RoomInfo.GUILD_MODE || this._info && this._info.gameMode == RoomInfo.GUILD_LEAGE_MODE;
            this._freeModeBtn.selected = this._info && this._info.gameMode == RoomInfo.FREE_MODE || this._info && this._info.gameMode == RoomInfo.LEAGE_ROOM;
            this._freeModeBtn.enable = this._freeModeBtn.buttonMode = this._info && this._info.selfRoomPlayer.isHost;
            this._guildModeBtn.enable = this._guildModeBtn.buttonMode = this._info && this._info.selfRoomPlayer.isHost && _loc1_;
            this._freeModeBtn.gray = false;
            this._freeModeBtn.buttonMode = this._info && _loc1_ && this._info.selfRoomPlayer.isHost;
            this._guildModeBtn.gray = !(this._info && _loc1_);
         }
      }
      
      private function __freeClickHandler(param1:MouseEvent) : void
      {
         if(this._info && this._info.canPlayGuidMode())
         {
            SoundManager.instance.play("008");
         }
         SocketManager.Instance.out.sendGameStyle(RoomInfo.FREE_MODE);
      }
      
      private function __guildClickHandler(param1:MouseEvent) : void
      {
         SoundManager.instance.play("008");
         SocketManager.Instance.out.sendGameStyle(RoomInfo.GUILD_MODE);
      }
      
      private function removeEvents() : void
      {
         if(this._info)
         {
            this._info.removeEventListener(RoomEvent.GAME_MODE_CHANGE,this.__update);
            this._info.removeEventListener(RoomEvent.STARTED_CHANGED,this.__startedHandler);
            this._info.removeEventListener(RoomEvent.PLAYER_STATE_CHANGED,this.__update);
            this._info.removeEventListener(RoomEvent.ADD_PLAYER,this.__update);
            this._info.removeEventListener(RoomEvent.REMOVE_PLAYER,this.__update);
         }
         if(this._eliteGameTimer)
         {
            this._eliteGameTimer.removeEventListener(TimerEvent.TIMER,this.__eliteGameTimerHandler);
            this._eliteGameTimer.stop();
         }
         this._timer.removeEventListener(TimerEvent.TIMER,this.__timer);
         this._freeModeBtn.removeEventListener(MouseEvent.CLICK,this.__freeClickHandler);
         this._guildModeBtn.removeEventListener(MouseEvent.CLICK,this.__guildClickHandler);
      }
      
      public function dispose() : void
      {
         this.removeEvents();
         ObjectUtils.disposeObject(this._englishGameModeCaption);
         this._englishGameModeCaption = null;
         this._englishGameModeText = null;
         ObjectUtils.disposeObject(this._eliteGame);
         this._eliteGame = null;
         ObjectUtils.disposeObject(this._bg);
         this._bg = null;
         ObjectUtils.disposeObject(this._guildModeBtn);
         this._guildModeBtn = null;
         ObjectUtils.disposeObject(this._freeModeBtn);
         this._freeModeBtn = null;
         ObjectUtils.disposeObject(this._gameModeIcon);
         this._gameModeIcon = null;
         ObjectUtils.disposeObject(this._matchingPic);
         this._matchingPic = null;
         ObjectUtils.disposeObject(this._timeTxt);
         this._timeTxt = null;
         this._timer.stop();
         this._timer = null;
         this._eliteGameTimer = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}
