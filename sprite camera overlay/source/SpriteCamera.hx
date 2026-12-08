class SpriteCamera extends FlxSprite {
    public var cameraToCopy:FlxCamera;
    public var updateDraw:Bool = true;

    var initialized:Bool = false;

    override public function new (copyCam:FlxCamera, justOneFrame:Bool = false){
        super();
        this.cameraToCopy = copyCam;

        this.updateDraw = !justOneFrame;

        this.makeGraphic(cameraToCopy.width * 2, cameraToCopy.height * 2, cameraToCopy.bgColor);
    }

    override public function update(elapsed:Float){
        super.update();

        if (updateDraw){
            refreshFrame();
        }
        else 
        {
            if (FlxG.keys.justPressed.F){
                refreshFrame();
            }
        }
    }


    public function refreshFrame(){
        //this.graphic.refresh(); FIND A WAY TO CLEAR THE GRAPHIC BEFORE DRAWING!
        this.pixels.disposeImage();
        this.pixels.draw(this.cameraToCopy._scrollRect);
    }
}