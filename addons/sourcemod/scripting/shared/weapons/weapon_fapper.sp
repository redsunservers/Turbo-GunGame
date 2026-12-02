#pragma semicolon 1
#pragma newdecls required

int ButtonPressed[MAXPLAYERS + 1];

static char g_FapSound[][] = {
	"player/footsteps/mud1.wav",
	"player/footsteps/mud2.wav",
	"player/footsteps/mud3.wav",
	"player/footsteps/mud4.wav",
};

public void FapperMapStart()
{
	PrecacheSoundArray(g_FapSound);
}

public Action Fap_OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3], int &weapon, int &subtype, int &cmdnum, int &tickcount, int &seed, int mouse[2])
{
	if ((buttons & IN_ATTACK) && !(ButtonPressed[client] & IN_ATTACK))
	{
		Fap(client);
	}

	ButtonPressed[client] = buttons;

	return Plugin_Continue;
}

public void Fap(int client)
{
	FakeClientCommand(client, "pda_click");
	EmitSoundToAll(g_FapSound[GetRandomInt(0, sizeof(g_FapSound) - 1)], client, SNDCHAN_STATIC, 100, _, 1.0, 100);
	static float startPosition[3];
	WorldSpaceCenter(client, startPosition);
	startPosition[2] -= 20.0;
	TF2_Explode(client, startPosition, 25.0, 150.0, "", "common/null.wav");
}