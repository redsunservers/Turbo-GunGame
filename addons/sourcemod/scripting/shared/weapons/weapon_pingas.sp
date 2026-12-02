#pragma semicolon 1
#pragma newdecls required

public void PingasMapStart()
{
	PrecacheSound("turbo_gungame/pingas.mp3");
}

public void Pingas(int client)
{
	RequestFrame(Frame_RemoveRocket, GetClientUserId(client));
	static float startPosition[3];
	WorldSpaceCenter(client, startPosition);
	f_PreventKillCredit[client] = GetGameTime() + 0.1;
	TF2_Explode(client, startPosition, 50.0, 200.0, "", "common/null.wav");
	TE_Particle("rd_robot_explosion", startPosition, NULL_VECTOR, NULL_VECTOR, _, _, _, _, _, _, _, _, _, _, 0.0);
	EmitSoundToAll("turbo_gungame/pingas.mp3", client, SNDCHAN_STATIC, 60, _, 1.0,_,_,startPosition);
	EmitSoundToAll("turbo_gungame/pingas.mp3", client, SNDCHAN_STATIC, 60, _, 1.0,_,_,startPosition);

	int currentHealth = GetClientHealth(client);
	int newHealth = currentHealth + 50;
	if(newHealth >= 200)
	{
		newHealth = 200;
	}
	SetEntityHealth(client, newHealth);
}

public void Frame_RemoveRocket(int userid)
{
	int client = GetClientOfUserId(userid);

	int entity = -1;
	while ((entity = FindEntityByClassname(entity, "tf_projectile_rocket")) != -1)
	{
		if (GetEntPropEnt(entity, Prop_Send, "m_hOwnerEntity") == client)
		{
			RemoveEntity(entity);
		}
	}
}