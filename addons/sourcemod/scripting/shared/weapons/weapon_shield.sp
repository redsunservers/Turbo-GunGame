#pragma semicolon 1
#pragma newdecls required

public Action Shield_OnPlayerRunCmd(int client, int &buttons, int &impulse, float vel[3], float angles[3], int &weapon, int &subtype, int &cmdnum, int &tickcount, int &seed, int mouse[2])
{
	//checking if client is using m1
	if (buttons & IN_ATTACK)
	{
		//check if we have charge lol
		float chargeMeter = GetEntPropFloat(client, Prop_Send, "m_flChargeMeter");
		if (chargeMeter >= 100.0 && !TF2_IsPlayerInCondition(client, TFCond_Charging))
		{
			//press m2
			buttons |= IN_ATTACK2;
			
			//cancel m1
			buttons &= ~IN_ATTACK; 
			
			return Plugin_Changed;
		}
	}

	return Plugin_Continue;
}