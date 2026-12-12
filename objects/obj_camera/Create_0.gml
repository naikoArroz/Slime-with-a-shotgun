target = obj_player

// Define o tamanho da câmera (resolução interna do jogo)
cam_width = 300;
cam_height = 300;

// Cria a câmera
camera = camera_create_view(0, 0, cam_width, cam_height, 0, noone, -1, -1, -1, -1);

// Atribui essa câmera à Viewport 0
view_enabled = true;
view_visible[0] = true;
view_set_camera(0, camera);

depth = -99995

if instance_exists(obj_player){
	shoots = obj_player.shoots
	maxforce = obj_player.maxforce
	force = obj_player.force
}
target_x = 0
target_y = 0

smooth_x = 0
smooth_y = 0

xshake = 0
yshake = 0
xshakedir = 0
yshakedir = 0
xshakedirspd = 20
yshakedirspd = 20
xshakeamount = 0
yshakeamount = 0
xshakeamountspd = 0.25
yshakeamountspd = 0.25