class PB_Nailgun : PB_WeaponBase
{
    default
    {
        //$Title Nailgun
        //$Category Project Brutality - Weapons
	    //$Sprite NLMGF0
        weapon.slotnumber 5;
        weapon.ammotype1 "PB_HighCalMag";
        weapon.ammogive1 30;
        Weapon.ammotype2 "PB_NailgunAmmo";
        Inventory.AltHUDIcon "NLMGF0";
        PB_WeaponBase.OffsetRecoilX 3.2;
	    PB_WeaponBase.OffsetRecoilY 1.5;
	    PB_WeaponBase.MaxOverheat 600;
	    PB_WeaponBase.OverheatCoolingRate 2;
        FloatBobStrength 0.5;
        Scale 0.46;
        Inventory.PickupSound "CBOXPKUP";
        Inventory.PickupMessage "$PB_NAILGUN_PICKUP";
        Obituary "%o became a leaking piece of meat by %k's perforator nailgun";
	    AttackSound "none";
	    Tag "$PB_NAILGUN_TAG";
        +FLOORCLIP
	    +DONTGIB
	    +WEAPON.NOAUTOAIM
	    +WEAPON.NOAUTOFIRE
    }

	bool javelinMode;
	int fireSequence;
	const COOLING_OVERLAY = 3;
	const SELECT_OVERLAY  = 999;

	action void PB_NailgunFire(int tic)
	{
		double recoilX = -0.52;
		double recoilY = -0.12;
		double zoomA = 0.995;
		double zoomB = 1.0;
		bool hotHotHot = PB_GetOverheat() > 225;
		bool veryHot = PB_GetOverheat() > 300;

		switch(tic)
		{
			case 0:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N2");
					PB_FireBullets("PB_MGNailHot", 0, 0, 2, -2,);
				}
				else
				{
					PB_FireBullets("PB_MGNail", 0, 0, 2, -2,);
				}
				A_AlertMonsters();
				PB_GunSmokeBasic(-2, 0, 0);
				setFireSequence(1);
				PB_ModifyOverheat(5);
				PB_LowAmmoSoundWarning("nailgun");
				A_GunFlash();
				A_ZoomFactor(zoomA);
				PB_WeaponRecoil(recoilX, recoilY);
				break;
			case 1:
				A_ZoomFactor(zoomB);
				setNailgunHeatSprite("N9N2");
				A_GunFlash();
				break;
			case 2:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N2");
					PB_FireBullets("PB_MGNailHot", 0, 0, -2, -2,);
				}
				else
				{
					PB_FireBullets("PB_MGNail", 0, 0, -2, -2,);
				}
				A_AlertMonsters();
				PB_GunSmokeBasic(-2, 0, 0);
				if(getFireSequence() == 2)
				{
					setFireSequence(1);
				}
				else
				{
					setFireSequence(2);
				}
				PB_ModifyOverheat(5);
				PB_LowAmmoSoundWarning("nailgun");
				PB_TakeAmmo("PB_NailgunAmmo",1,0);
				A_GunFlash();
				A_ZoomFactor(zoomA);
				PB_WeaponRecoil(recoilX, recoilY);
				break;
			case 3:
				A_ZoomFactor(zoomB);
				setNailgunHeatSprite("N9N2");
				A_GunFlash();
				break;
			case 4:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
					PB_FireBullets("PB_MGNailHot", 0, 0, 2, -2);
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
					PB_FireBullets("PB_MGNailHot", 0, 0, 2, -2);
				}
				else
				{
					PB_FireBullets("PB_MGNail", 0, 0, 2, -2);
				}
				A_AlertMonsters();
				PB_GunSmokeBasic(-2, 0, 0);
				setFireSequence(2);
				PB_ModifyOverheat(5);
				PB_LowAmmoSoundWarning("nailgun");
				A_GunFlash();
				A_ZoomFactor(zoomA);
				PB_WeaponRecoil(recoilX, recoilY);
				break;
			case 5:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
					PB_FireBullets("PB_MGNailHot", 0, 0, -2, -2);
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
					PB_FireBullets("PB_MGNailHot", 0, 0, -2, -2);
				}
				A_GunFlash();
				break;
			case 6:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
				}
				A_GunFlash();
				break;
			case 7:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
					PB_FireBullets("PB_MGNailHot", 0, 0, 2, -2);
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
					PB_FireBullets("PB_MGNailHot", 0, 0, 2, -2);
				}
				else
				{
					PB_FireBullets("PB_MGNail", 0, 0, 2, -2);
				}
				A_AlertMonsters();
				PB_GunSmokeBasic(-2, 0, 0);
				if(getFireSequence() == 2)
				{
					setFireSequence(1);
				}
				else
				{
					setFireSequence(2);
				}
				PB_ModifyOverheat(5);
				PB_LowAmmoSoundWarning("nailgun");
				PB_TakeAmmo("PB_NailgunAmmo",1,0,-1);
				A_GunFlash();
				A_ZoomFactor(zoomA);
				PB_WeaponRecoil(recoilX, recoilY);
				break;
			case 8:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
				}
				A_GunFlash();
				break;
			case 9:
				if(hotHotHot)
				{
					setNailgunHeatSprite("N9N1");
				}
				else if(veryHot)
				{
					setNailgunHeatSprite("N9N0");
				}
				A_GunFlash();
				break;
		}
	}

	action void PB_NailgunAltFire() {
		bool overheated = PB_GetOverheat() >= 225;
		for(int i = -10; i <= 10; i++) {
			A_FireProjectile(overheated ? "PB_MGNailHot" : "PB_MGNail",i);
		}
	}

	action void setNailgunSprite(name javelin = "", name unloaded ="", name empty = "", name unloadedJavelin ="", name emptyChamberJavelin = "", name emptyJavelin = "")
	{
		bool javelin = getJavelinMode();
		bool unloaded = PB_GetMagUnloaded();
		bool empty = PB_GetChamberEmpty();
		if(javelin)
		{
			if(unloaded)
				A_SetWeaponSprite(unloadedJavelin);
			else if(empty)
				A_SetWeaponSprite(emptyChamberJavelin);
			else if(unloaded && empty)
				A_SetWeaponSprite(emptyJavelin);
			else
				A_SetWeaponSprite(javelin);
		}
		else
		{
			if(unloaded)
				A_SetWeaponSprite(unloaded);
			else if(empty)
				A_SetWeaponSprite(empty);
		}
	}

	action void setNailgunHeatSprite(name heat = "", name heatEmpty = "")
	{
		bool empty = PB_GetChamberEmpty();
		if(empty)
			A_SetWeaponSprite(heatEmpty);
		else
			A_SetWeaponSprite(heat);
	}

	action bool getJavelinMode()
	{
		return invoker.javelinMode;
	}

	action void setJavelinMode(boot set)
	{
		invoker.javelinMode = set;
	}

	action int getFireSequence()
	{
		return invoker.fireSequence;
	}

	action void setFireSequence(int set)
	{
		invoker.fireSequence = set;
	}

	action state Nailgun_WeaponSpecial()
	{
		A_SetInventory("GoWeaponSpecialAbility", 0);
		PB_SetReloading(true);
		HandleNailgunCrosshair();

		//Time to go to Javelin
		if(getJavelinMode())
		{
			A_Print("$PB_NAILGUN_JAVELIN");
			A_SetCrosshair(-1);
			A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			return ResolveState("JavelinSwitchAnimation");
		}
		//Go back! Go back! Go back!
		else
		{
			A_Print("$PB_NAILGUN_NAIL");
			A_SetCrosshair(-1);
			A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			return ResolveState("NailSwitchAnimation");
		}
	}
	action void HandleNailgunCrosshair()
	{
		if(getJavelinMode()) {
			PB_HandleCrosshair(45);
		}
		else {
			PB_HandleCrosshair(76);
		}
	}

    states
    {
        Spawn:
            VNGN F 0 NoDelay;
			NLMG F 10 A_PbvpFramework("VNGN");
			"####" "#" 0 A_PbvpInterpolate();
			LOOP;

        WeaponRespect:
            TNT1 A 0 {
				A_SetCrosshair(-1);
				A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			}
			N0N0 ABCDEFGHIJ 1 A_DoPBWeaponAction();
			N0N0 KLMNOPQRSTU 1 {
				A_Setroll(roll-0.5, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect1", CHAN_AUTO)
			N0N0 VWXYZ 1 {
				A_Setroll(roll+0.5, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N1 ABCDEF 1 {
				A_Setroll(roll+0.5, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N1 GHIJKLMNOP 1 A_DoPBWeaponAction();//QRSTUVWXYZ 1 A_DoPBWeaponAction
			//
			N0N2 H 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("IronSights", CHAN_AUTO);
			N0N2 IJKLMNO 1 {
				A_Setroll(roll+0.4, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N2 PQ 1 {
				A_Setroll(roll-0.4, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			N0N2 RSTUV 1 {
				A_Setroll(roll-0.4, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N2 WX 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			N0N2 YZ 1 A_DoPBWeaponAction();
			N0N3 ABCDE 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			N0N3 FGHIJKLMNOPQ 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			N0N3 RSTUVWXYZ 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/modeswitch", CHAN_AUTO);
			N0N4 ABCDEFGH 1 {
				A_Setroll(roll-0.4, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N4 IJKLMNOPQR 1 {
				A_Setroll(roll+0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N0N4 STUVWX 1 {
				A_Setroll(roll+0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N4 YZ 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
			N0N5 ABCDE 1 {
				A_Setroll(roll+0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			TNT1 A 0 A_PlaySound("weapons/nailgun/inspect4");
			N0N5 FGHIJKLMNO 1 {
				A_Setroll(roll+0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N5 PQ 1 {
				A_Setroll(roll-0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N5 RS 1 {
				A_Setroll(roll-0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO);
			N0N5 TUVWXYZ 1 {
				A_Setroll(roll-0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N6 AB 1 {
				A_Setroll(roll-0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			
			N0N6 CD 1 A_DoPBWeaponAction();
			N0N6 EFGHIJ 1 {
				A_Setroll(roll-0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			N0N6 KLMNOPQRSTUV 1 {
				A_Setroll(roll+0.2, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
			}
			
			N0N6 WXYZ 1 {
				A_Setroll(roll-0.3, SPF_INTERPOLATE);
				return A_DoPBWeaponAction();
				}
			N0N7 AB 1 A_DoPBWeaponAction();
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				PB_Setroll(0);
				}
			N0N7 CDEFGH 1 A_DoPBWeaponAction();
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect7", CHAN_AUTO);
			N0N7 IJKLMNOPQRST 1 A_DoPBWeaponAction();
			Goto Ready3;

		Deselect:
			TNT1 A 0 {
				A_WeaponOffset(0,32);
				PB_SetRoll(0);
			}
			TNT1 A 0 A_StopSound(6);
			TNT1 A 0 A_StopSound(4);
			TNT1 A 0 SetPlayerProperty(0,0,0);
			TNT1 A 0 A_PlaySound("weapons/changing", 1);
			N1N0 CEFG 1 setNailgunSprite("J0N0", "N1N2", "N1N1", "J0N3", "J0N1", "J0N2");
			TNT1 A 0 A_ClearOverlays(COOLING_OVERLAY);
			TNT1 AAAAAAAAAAAAAAAAAA 0 A_Lower();
			Wait;
		
		Select:
			TNT1 A 0 {
				A_WeaponOffset(0,32);
				PB_SetRoll(0);
				HandleNailgunCrosshair();
				PB_WeaponRaise("weapons/nailgun/up");
				A_Overlay(COOLING_OVERLAY,"Cooling2", true);
			}
		SelectAnimation:
			J0N0 ABCD 0; //Initialize Frames into virtual memory
			J0N1 ABCD 0;
			J0N2 ABCD 0;
			J0N3 ABCD 0;
			N1N1 ABCD 0;
			N1N2 ABCD 0;
			N1N0 ABCD 1 setNailgunSprite("J0N0", "N1N2", "N1N1", "J0N3", "J0N1", "J0N2");
			Goto Ready3;
		
		Ready3:
			TNT1 A 0 {
				HandleNailgunCrosshair();
				PB_SetRoll(0);
				}
		ReadyToFire:
			TNT1 A 0 A_Overlay(COOLING_OVERLAY,"Cooling",true);
			N1N0 D 1 {
				setNailgunSprite("J0N0", "N1N2", "N1N1", "J0N3", "J0N1", "J0N2");
				A_Overlay(SELECT_OVERLAY,"HeatOverlayIdle");
				return A_DoPBWeaponAction(WRF_ALLOWRELOAD);
			}
			Loop;
		
		Cooling:
			TNT1 A 24;
		Cooling2:
			TNT1 A 2 PB_ModifyOverheat(-5);
			Wait;

		HeatOverlayIdle:
			N8N1 ABCDEFGHI 0;
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 500, "Glow0");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 450, "Glow1");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 300, "Glow3");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 225, "Glow4");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 150, "Glow5");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 100, "Glow6");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 50, "Glow7");
			TNT1 A 0 A_JumpIf(PB_GetOverheat() >= 25, "Glow8");
			TNT1 A 1;
			Stop;
			
			Glow0: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow0Empty");
				N8N0 A 1 {
					PB_GunSmoke_Basic(-2,0,0);
					PB_GunSmoke_Basic(2,0,0);
				}
				Stop;
			Glow0Empty:
				N8N1 A 1 {
					PB_GunSmoke_Basic(2,0,0);
					PB_GunSmoke_Basic(-2,0,0);
				}
				Stop;
				
			Glow1: 
			TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow1Empty");
				N8N0 B 1 {
					PB_GunSmoke_Basic(2,0,0);
					PB_GunSmoke_Basic(-2,0,0);
				}
				Stop;
			Glow1Empty
				N8N1 B 1 {
					PB_GunSmoke_Basic(2,0,0);
					PB_GunSmoke_Basic(-2,0,0);
				}
				Stop;
			
			Glow2:
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow2Empty");
				N8N0 C 1 {
					PB_GunSmoke_Basic(2,0,0);
					PB_GunSmoke_Basic(-2,0,0);
				}
				Stop;
			Glow2Empty
				N8N1 C 1 {
					PB_GunSmoke_Basic(2,0,0);
					PB_GunSmoke_Basic(-2,0,0);
				}
				Stop;
			
			Glow3: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow3Empty");
				N8N0 D 1;
				Stop;
			Glow3Empty:
				N8N1 D 1;
				Stop;
			
			Glow4: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow4Empty");
				N8N0 E 1;
				Stop;
			Glow4Empty:
				N8N1 E 1;
				Stop;
			
			Glow5: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow5Empty");
				N8N0 F 1;
				Stop;
			Glow5Empty:
				N8N1 F 1;
				Stop;
			
			Glow6: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow6Empty");
				N8N0 G 1;
				Stop;
			Glow6Empty:
				N8N1 G 1;
				Stop;
			
			Glow7: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow7Empty");
				N8N0 H 1;
				Stop;
			Glow7Empty:
				N8N1 H 1;
				Stop;
			
			Glow8: 
				TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(), "Glow8Empty");
				N8N0 I 1; 
				Stop;
			Glow8Empty:
				N8N1 I 1;
				Stop;

		Fire:
			TNT1 A 0 {
				A_WeaponOffset(0,32);
				PB_SetRoll(0);
				HandleNailgunCrosshair();
				A_ClearOverlays(COOLING_OVERLAY);
			}
			N9N0 ABCDEF 0;
			N9N1 ABCDEF 0;
			N9N2 ABCDEFGHIJKL 0;
			TNT1 A 0 PB_JumpIfNoAmmo();
			TNT1 A 0 A_JumpIfInventory(getJavelinMode(), "FireJavelin");
			TNT1 A 0 A_StartSound("weapons/nailgun/fireloop", CHAN_WEAPON);
		RightSingleFire:
			N2N0 A 1 PB_NailgunFire(0);
			N2N0 B 1 PB_NailgunFire(1);
		LeftSingleFire:
			N2N0 G 1 PB_NailgunFire(2);
			N2N0 H 1 PB_NailgunFire(3);
			TNT1 A 0 A_JumpIf(PressingFire, "Hold");
			TNT1 A 0 A_StartSound("weapons/nailgun/fireStop",CHAN_WEAPON);
			N2N0 IJKL 1 setNailgunHeatSprite("N9N2");
			TNT1 A 0 PB_Refire();
			TNT1 A 0 A_JumpIf(PressingAltfire, "Altfire");
			Goto Ready3;
		
		Hold:
			N9N0 ABCDEF 0;
			N9N1 ABCDEF 0;
			N9N2 ABCDEFGHIJKL 0;
			TNT1 A 0 {
				A_WeaponOffset(0,32);
				HandleNailgunCrosshair();
			}
			TNT1 A 0 PB_JumpIfNoAmmo();
			TNT1 A 0 A_JumpIfInventory(getJavelinMode(), "FireJavelin");
			TNT1 A 0 A_StartSound("weapons/nailgun/fireloop", CHAN_WEAPON);
		RightHoldFire:
			TNT1 A 0 PB_FireOffset(0, 0, 0);
			N2N0 A 1 PB_NailgunFire(4);
			N2N0 B 1 PB_NailgunFire(5);
			N2N0 C 1 PB_NailgunFire(6);
		LeftHoldFire:
			N2N0 D 1 PB_NailgunFire(7);
			N2N0 E 1 PB_NailgunFire(8);
			N2N0 F 1 PB_NailgunFire(9);
			TNT1 A 0 A_JumpIf(PressingFire, "Hold");
			TNT1 A 0 A_StartSound("weapons/nailgun/fireStop",CHAN_WEAPON);
			N2N0 IJKL 1 setNailgunHeatSprite("N9N2");
			TNT1 A 0 PB_Refire();
			TNT1 A 0 A_JumpIf(PressingAltfire, "Altfire");
			Goto Ready3;
		AltFire:
			TNT1 A 0 {
				A_WeaponOffset(0,32);
				PB_SetRoll(0);
				HandleNailgunCrosshair();
			}
			N9N3 ABCDEFGHIJKLMNOPQRSTUVWXYZ 0;
			TNT1 A 0 A_JumpIf(getJavelinMode(), "AltFireJavelin");
			TNT1 A 0 PB_JumpIfNoAmmo("Reload", 20);
			TNT1 A 0 A_StartSound("weapons/nailgun/altcharge", CHAN_AUTO);
			N5N0 ABCD 1 setNailgunHeatSprite("N9N3");
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N5N0 EFGHIJKLMNOPQRSTU 1 {
				setNailgunHeatSprite("N9N3")
				A_GunFlash2();
			}
		HoldAltFire:
			N5N0 V 1 {
				setNailgunHeatSprite("N9N3")
				A_GunFlash2();
			}
			TNT1 A 0 PB_ReFire("HoldAltfire")
			TNT1 A 0 A_FireBullets(0, 0, 1, 25, "shotpuff", 0, 250)
			N5N0 W 1 {
				PB_NailgunAltFire();
				A_AlertMonsters();
				A_ClearOverlays(3,3);
				setNailgunHeatSprite("N9N3")
				PB_ModifyOverheat(150);
				PB_GunSmoke_Basic(2,0,0);
				PB_GunSmoke_Basic(-2,0,0);
				A_FireCustomMissile("Alerter", 0, 0, 0, 0);
				PB_TakeAmmo("PB_NailgunAmmo",20,0);
				A_ZoomFactor(0.98);
				A_StartSound("weapons/nailgun/altfire", CHAN_AUTO);
				A_GunFlash();
				PB_WeaponRecoil(-1.5,+0.5);
			}
			N5N0 X 1 { 
				setNailgunHeatSprite("N9N3")
				A_ZoomFactor(0.99);
				PB_WeaponRecoil(-1.5,+0.5);
			}
			N5N0 Y 1 { 
				setNailgunHeatSprite("N9N3")
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-1.5,+0.5);
			}
			N5N0 Y 1 { A_WeaponOffset(0, 33);
				setNailgunHeatSprite("N9N3")
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-1.5,+0.5);
			}
			TNT1 A 0 A_Overlay(3,"Cooling",true);
			TNT1 A 0 A_WeaponOffset(0, 32);
			N8N0 A 0 A_JumpIfInventory("PB_NailgunAmmo",1,2);
			N1N1 D 0;
			"----" AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA 1 {
				A_DoPBWeaponAction(WRF_ALLOWRELOAD | WRF_NOFIRE);
				PB_GunSmoke_Basic(2,0,0);
				PB_GunSmoke_Basic(-2,0,0);
			}
			TNT1 A 0 A_JumpIf(PressingAltfire, "Altfire");
			TNT1 A 0 A_JumpIf(PressingFire, "Fire");
			Goto Ready3;
		FireJavelin:
			J1N1 A 0;
			J1N0 A 1 {
				A_FireCustomMissile("PB_JavelinProjectile", 0, 0, 0, 0, 0, 0);
				A_AlertMonsters();
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				A_FireCustomMissile("Alerter", 0, 0, 0, 0);
				PB_TakeAmmo("PB_NailgunAmmo",1);
				PB_SetChamberEmpty(true);
				A_ZoomFactor(0.985);
				A_StartSound("weapons/nailgun/javelinfire", CHAN_AUTO);
				A_GunFlash;
				PB_WeaponRecoil(-2.5,+0.2);
				setNailgunSprite("J1N1");
			}
			TNT1 A 0 A_JumpIf(PB_GetMagUnloaded(),"FireJavelinUnloaded");
			J1N0 B 1 {
				A_ZoomFactor(0.99);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J1N0 C 1 { 
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J1N0 DEF 1 ;
			TNT1 A 0 A_JumpIfInventory("PB_NailgunAmmo",1,1);
			Goto Ready3;
			TNT1 A 0 PB_SetReloading(true);
			J1N0 GHIJKLMN 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			J1N0 OP 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			J1N0 QRSTUVWXYZ 1;
			J2N0 ABC 1;
			TNT1 A 0 PB_SetChamberEmpty(false);
			J2N0 DEFGH 1;
			J0N0 DDDDDDDDDDDDDD 1 A_DoPBWeaponAction(WRF_ALLOWRELOAD | WRF_NOFIRE);
			TNT1 A 0 A_JumpIf(PressingFire, "Fire");
			TNT1 A 0 A_JumpIf(PressingAltfire, "Altfire");
			Goto Ready3;
		FireJavelinUnloaded:
			J1N1 B 1 {
				A_ZoomFactor(0.99);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J1N1 C 1 { 
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J1N1 DEFGHIJKLMNOPQRS 1;
			Goto Ready3;
		AltFireJavelin:
			TNT1 A 0 PB_JumpIfNoAmmo();
			TNT1 A 0 A_JumpIf(PB_GetMagUnloaded(),"AltfireJavelinUnloaded")
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/javelincharge", CHAN_WEAPON);
				A_ClearOverlays(3, 3);
			}
			J3N0 ABCDEFABCDEFGHIJKLMKLMNOPNOPQRST 1 {
				A_GunFlash2();
				PB_ModifyOverheat(15);
			}
			TNT1 A 0 {
				A_GunFlash2();
				PB_ModifyOverheat(20);
			}
		AltJavelinHold:
			J3N0 U 1
			TNT1 A 0 A_JumpIf(PressingAltFire, "AltJavelinHold")
			J3N0 V 1 {
				A_FireCustomMissile("PB_JavelinProjectile_Hot", 0, 0, 0, 0, 0, 0);
				A_AlertMonsters();
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				A_FireCustomMissile("Alerter", 0, 0, 0, 0);
				PB_TakeAmmo("PB_NailgunAmmo",1);
				PB_SetChamberEmpty(true);
				A_ZoomFactor(0.985);
				A_StartSound("weapons/nailgun/javelinfire", CHAN_WEAPON);
				PB_SetOverheat(0);
				A_GunFlash();
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N0 W 1 { 
				A_ZoomFactor(0.99);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N0 X 1 { 
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N0 YZ 1;
			TNT1 A 0 A_JumpIfInventory("PB_NailgunAmmo",1,1);
			Goto Ready3;
			TNT1 A 0 PB_SetReloading(true);
			J3N1 ABCDEFGH 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			J3N1 IJ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			J3N1 KLMNOPQRSTUVWX 1;
			TNT1 A 0 PB_SetChamberEmpty(false);
			J3N1 YZ 1;
			J3N2 ABCDEF 1;
			TNT1 A 0 A_JumpIf(PressingAltfire, "Altfire");
			TNT1 A 0 A_JumpIf(PressingFire, "Fire");
			Goto Ready3;
		AltfireJavelinUnloaded:
			TNT1 A 0 A_StartSound("weapons/nailgun/javelincharge", CHAN_WEAPON);
			J3N3 ABCDEFABCDEFGHIJKLMKLMNOPNOPQRSTU 1;
			J3N3 V 1 {
				A_FireCustomMissile("PB_JavelinProjectile_Hot", 0, 0, 0, 0, 0, 0);
				A_AlertMonsters();
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				PB_GunSmoke_Basic(0,0,0);
				A_FireCustomMissile("Alerter", 0, 0, 0, 0);
				PB_TakeAmmo("PB_NailgunAmmo",1);
				A_ZoomFactor(0.985);
				A_StartSound("weapons/nailgun/javelinfire", CHAN_WEAPON);
				A_GunFlash();
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N3 W 1 { 
				A_ZoomFactor(0.99);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N3 X 1 { 
				A_ZoomFactor(1.0);
				PB_WeaponRecoil(-2.5,+0.2);
			}
			J3N3 YZ 1;
			J3N4 ABC 1;
			J1N1 IJKLMNOPQRS 1 ;
			Goto Ready3;
		Reload:
			TNT1 A 0 A_JumpIfInventory(getJavelinMode(), "ReloadJavelin");
			TNT1 A 0 A_StopSound(CHAN_WEAPON);
			TNT1 A 0 PB_CheckReload("ReloadUnloaded","","","Ready3","Ready3",120,1);
			TNT1 A 0 A_Overlay(COOLING_LAYER,"Cooling",true)
			TNT1 A 0 A_StartSound("8HAINAMO", CHAN_AUTO);
			N0NA A 0;
			N0NB A 0;
			N0NC A 0;
			N0ND A 0;
			N3N0 ABCDEFG 1 {
				A_SetRoll(roll-0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			N3N0 HI 1 setNailgunSprite("N0NA");
			N3N0 KLMNOPQ 1 {
				A_SetRoll(roll-0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N3N0 RSTUVWXY 1 {
				A_SetRoll(roll+0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			N3N0 Z 1 setNailgunSprite("N0NA");
			N3N1 ABCDE 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
				if(PB_GetMagEmpty()) {PB_SpawnCasing("EmptyNailgunDrum", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));}
				PB_SetMagUnloaded(true);
				PB_SetChamberEmpty(true);
			}
			N3N1 FG 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			N3N1 H 1 setNailgunSprite("N0NB");
			N3N1 IJKLMNOPQRST 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO)
			N3N1 UVWX 1 {
				A_SetRoll(roll-0.4);
				setNailgunSprite("N0NB");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO)
			N3N1 YZ 1 {
				A_SetRoll(roll-0.4);
				setNailgunSprite("N0NB");
			}
			N3N2 ABCDEFGHIJKLMN 1 {
				A_SetRoll(roll-0.3, SPF_INTERPOLATE);
				setNailgunSprite("N0NC");
			}
			N3N2 OPQRSTUVWXYZ 1 {
				A_SetRoll(roll+0.3, SPF_INTERPOLATE);
				setNailgunSprite("N0NC");
			}
			N3N3 ABCDEC 1 {
				A_SetRoll(roll-0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0ND");
			}
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",120,1);
				PB_SetChamberEmpty(false);
				PB_SetMagUnloaded(false);
				PB_SetMagEmpty(false);
			}
			N3N3 GHIJKL 1 {
				A_SetRoll(roll+0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0ND");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect7", CHAN_AUTO);
			N3N3 MNOPQRSTU 1 setNailgunSprite("N0ND");
			TNT1 A 0 PB_SetReloading(false);
			Goto Ready3;
		ReloadUnloaded:
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect1", CHAN_AUTO);
			N3N8 ABCDEFGHI 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			N3N8 JKLMN 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO);
			N3N8 OPQRSTUVWXYZ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
			N3N9 ABCDE 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect1", CHAN_AUTO);
			N3N9 FGHIJKLMNOPQRST 1 ;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",120,1);
				PB_SetChamberEmpty(false);
				PB_SetMagUnloaded(false);
				PB_SetMagEmpty(false);
			}
			N3N9 UVWXYZ 1 ;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect7", CHAN_AUTO);
			N9N4 ABCDEFGHIJKL 1;
			TNT1 A 0 PB_SetReloading(false);
			Goto Ready3;
			
		ReloadJavelin:
			TNT1 A 0 PB_CheckReload("ReloadUnloadedJavelin","","LoadChamberJavelin","Ready3","Ready3",6,20);
			TNT1 A 0 A_JumpIf(PB_GetChamberEmpty() && CountInv("PB_NailgunAmmo") > 0,"LoadChamberJavelin"); // why isnt this working right
			TNT1 A 0 A_StartSound("8HAINAMO", CHAN_AUTO);
			J4N4 A 0;
			J4N5 A 0;
			J4N6 A 0;
			J4N7 A 0;
			J4N0 ABCDEFG 1 {
				A_SetRoll(roll-0.2, SPF_INTERPOLATE);
				setNailgunSprite("J4N4");
			}
			J4N0 HI 1 setNailgunSprite("J4N4");
			J4N0 JKLMNOPQ 1 {
				A_SetRoll(roll-0.1, SPF_INTERPOLATE);
				setNailgunSprite("J4N4");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			J4N0 RSTUVWXY 1 {
				A_SetRoll(roll+0.1, SPF_INTERPOLATE);
				setNailgunSprite("J4N4");
			}
			J4N0 Z 1 setNailgunSprite("J4N4");
			J4N1 AB 1 setNailgunSprite("J4N5");
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
				if(PB_GetMagEmpty())
				{
					PB_SpawnCasing("EmptyNailgunDrum_Javelin", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));
				}
				PB_SetMagUnloaded(true);
			}
			J4N1 CDE 1 setNailgunSprite("J4N5");
			J4N1 FG 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("J4N5");
			}
			J4N1 H 1 {
				setNailgunSprite("J4N5");
			}
			J4N1 IJKLMNOP 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("J4N5");
			}
		ContinueReloadJavelin:
			J4N1 QRST 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("J4N5");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			J4N1 UVWX 1 {
				A_SetRoll(roll-0.4, SPF_INTERPOLATE);
				setNailgunSprite("J4N5");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect5", CHAN_AUTO);
			J4N1 YZ 1 {
				A_SetRoll(roll-0.4, SPF_INTERPOLATE);
				setNailgunSprite("J4N5");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO);
			J4N2 ABCDEFGHIJKLMN 1 {
				A_SetRoll(roll-0.3, SPF_INTERPOLATE);
				setNailgunSprite("J4N6");
			}
			J4N2 OPQRSTUVWXYZ 1 {
				A_SetRoll(roll+0.3, SPF_INTERPOLATE);
				setNailgunSprite("J4N6");
			}
			J4N3 ABCDEF 1 {
				A_SetRoll(roll-0.1, SPF_INTERPOLATE);
				setNailgunSprite("J4N6");
			}
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				if(PB_GetChamberEmpty()) {
					PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",5,20);
				}
				else {
					PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",6,20);
				}
				PB_SetMagUnloaded(false);
				PB_SetMagEmpty(false);
			}
			J4N3 GHIJK 1 setNailgunSprite("J4N7");
			TNT1 A 0 A_JumpIf(PB_GetChamberEmpty(),"LoadChamberJavelin")
			TNT1 A 0 PB_SetReloading(false)
			Goto Ready3
		LoadChamberJavelin:
			J4N7 LMNOPQRS 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			J4N7 TUVW 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			J4N7 XYZ 1;
			J4N8 ABCDEFGH 1;
			TNT1 A 0 PB_SetChamberEmpty(false);
			J4N8 IJKLM 1;
			TNT1 A 0 PB_SetReloading(false);
			Goto Ready3;
		ReloadUnloadedJavelin:
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect1", CHAN_AUTO);
			J6N0 A 0;
			J6N1 ABCDEFG 1 setNailgunSprite("J6N0");
			Goto ContinueReloadJavelin;
		Unload:
			TNT1 A 0 A_JumpIfInventory(getJavelinMode(), "UnloadJavelin");
			N3N0 ABCDEFG 1 {
				A_SetRoll(roll-0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			N3N0 HI 1 setNailgunSprite("N0NA");
			N3N0 KLMNOPQ 1 {
				A_SetRoll(roll-0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N3N0 RSTUVWXY 1 {
				A_SetRoll(roll+0.1, SPF_INTERPOLATE);
				setNailgunSprite("N0NA");
			}
			N3N0 Z 1 setNailgunSprite("N0NA");
			N3N1 ABCDE 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
				if(PB_GetMagEmpty())
				{
					PB_SpawnCasing("EmptyNailgunDrum", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));
				}
				PB_UnloadMag("PB_NailgunAmmo","PB_HighCalMag",1,1,0,0,"PB_HighCalBox");
				PB_SetMagUnloaded(true);
				PB_SetChamberEmpty(true);
			}
			N3N1 FG 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			N3N1 H 1 setNailgunSprite("N0NB");
			N3N1 IJ 1 {
				A_SetRoll(roll+0.2, SPF_INTERPOLATE);
				setNailgunSprite("N0NB");
			}
			N3N8 HGFEDCBA 1;
			TNT1 A 0 PB_SetReloading(false);
			Goto Ready3;
			
		UnloadJavelin:
			TNT1 A 0 PB_JumpIfNoAmmo("JavelinReadyUnloaded", 6);
			TNT1 A 0 A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			J3N6 ABCDEFG 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			J3N6 HIJKLMNO 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			J3N6 PQRSTUV 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			J3N6 WXYZ 1;
			J3N7 ABCDEFGHI 1; 
			TNT1 A 0 A_StartSound("weapons/nailgun/up", CHAN_AUTO);
			J3N7 JKLMNOPQRSTUVWXY 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			J3N7 Z 1;
			J3N8 ABCDEFGHIJ 1;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect5", CHAN_AUTO);
				if(PB_GetMagEmpty()) 
				{
					PB_SpawnCasing("EmptyNailgunDrum", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));
				}
				PB_UnloadMag("PB_NailgunAmmo","PB_HighCalMag",20,1,0,0,"PB_HighCalBox");
				PB_SetMagUnloaded(true);
				PB_SetChamberEmpty(true);
			}
			J3N8 KLMNOPQRSTUVWXYZ 1;
			J3N9 ABCDE 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			J3N9 FGHIJ 1;
			TNT1 A 0 PB_SetReloading(false);
			Goto Ready3;
		JavelinSwitchAnimation:
			N6N0 ABCD 1; 
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO);
			N6N0 EFGHIJKLMNOPQ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N6N0 RSTUVWXYZ 1;
			N6N1 ABCDEF 1;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
				if(PB_GetMagEmpty()) {PB_SpawnCasing("EmptyNailgunDrum", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));}
				PB_SetMagUnloaded(true);
				PB_SetChamberEmpty(true);
			}
			N6N1 GHIJ 1;
			N6N1 KL 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/modeswitch", CHAN_AUTO);
			N6N1 MNOPQRSTUVWXYZ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			N6N2 ABCDEFGHIJKLMNOPQRSTU 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			N6N2 VWXYZ 1;
			N6N3 ABCDEFG 1;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				setJavelinMode(true);
				PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",100,1);
				PB_UnloadMag("PB_NailgunAmmo","PB_HighCalMag",1,1,0,min(100, CountInv("PB_NailgunAmmo") - CountInv("PB_NailgunAmmo") % 20));
				A_SetInventory("PB_NailgunAmmo",CountInv("PB_NailgunAmmo") / 20);
				SetAmmoCapacity("PB_NailgunAmmo",6);
				PB_SetMagUnloaded(false);
				PB_SetMagEmpty(false);
			}
			N6N3 HIJKLMNOPQRST 1 ;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			N6N3 UVV 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			N6N3 WXYZ 1;
			N6N4 ABCDEFGH 1;
			TNT1 A 0 PB_SetChamberEmpty(false);
			N6N4 IJKLM 1;
			TNT1 A 0 PB_SetReloading(true);
			TNT1 A 0 HandleNailgunCrosshair();
			Goto Ready3;

		NailSwitchAnimation:
			N7N0 ABCDEFG 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect2", CHAN_AUTO);
			N7N0 HIJKLM 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/loadjavelin", CHAN_AUTO);
			N7N0 NOPQRST 1;
			TMT1 A 0 PB_SetChamberEmpty(true);
			N7N0 UVWXYZ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect3", CHAN_AUTO);
			N7N1 ABCDEFGH 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/modeswitch", CHAN_AUTO);
			N7N1 IJKLMNOPQRSTUVWXYZ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
			N7N2 ABCDEFGHI 1;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect8", CHAN_AUTO);
				if(PB_GetMagEmpty()) {PB_SpawnCasing("EmptyNailgunDrum_Javelin", 12, 2.5, 10.25,frandom(2,5),frandom(1,3),frandom(2,4));}
				PB_SetMagUnloaded(true);
			}
			N7N2 JKLMNO 1;
			N7N2 PQRSTUVWXYZ 1;
			TNT1 A 0 A_StartSound("weapons/nailgun/inspect6", CHAN_AUTO);
			N7N3 ABCDEFGHIJKLMNOPQRSTUVWXYZ 1;
			N7N4 ABCDEFGHIJK 1;
			TNT1 A 0 {
				A_StartSound("weapons/nailgun/inspect4", CHAN_AUTO);
				setJavelinMode(false);
				SetAmmoCapacity("PB_NailgunAmmo",120);
				A_SetInventory("PB_NailgunAmmo",CountInv("PB_NailgunAmmo") * 20);
				PB_AmmoIntoMag("PB_NailgunAmmo","PB_HighCalMag",120,1);
				PB_SetChamberEmpty(false);
				PB_SetMagUnloaded(false);
				PB_SetMagEmpty(false);
			}
			N7N4 LMNOPQRSTUVWXYZ 1;
			N7N5 AB 1;
			TNT1 A 0 HandleNailgunCrosshair();
			Goto Ready3;

		FlashPunching:
			TNT1 A 0 A_Overlay(COOLING_LAYER,"Cooling",true);
			TNT1 A 0 A_JumpIf(getJavelinMode(), "FlashPunchingJavelin");
			N4N0 ABCDEFGHIJKLMN 1;
			N1N0 D 1;
			Goto Ready3;

		FlashPunchingJavelin:
			J5N0 ABCDEFGHIJKLMN 1;
			J0N0 D 1;
			Goto Ready3;

		FlashKicking:
			TNT1 A 0 A_JumpIf(getJavelinMode(), "FlashKickingJavelin");
			N4N0 ABCDEFGHIJKLMN 1;
			N1N0 D 1;
			Goto Ready3;
			
		FlashKickingJavelin:
			J5N0 ABCDEFGHIJKLMN 1;
			J0N0 D 1;
			Goto Ready3;
		
		FlashAirKicking:
			TNT1 A 0 A_JumpIf(getJavelinMode(), "FlashKickingJavelin");
			N4N0 ABCDEFGHIJKLMN 1;
			N1N0 DDD 1;
			Goto Ready3;
			
		FlashAirKickingJavelin:
			J5N0 ABCDEFGHIJKLMN 1;
			J0N0 DDD 1;
			Goto Ready3
			
		FlashSlideKicking:
			TNT1 A 0 A_JumpIf(getJavelinMode(), "FlashSlideKickingJavelin");
			N4N1 ABCDEFGHIJKLMMMNOPQRSTUVWX 1;
			Goto Ready3;
		FlashSlideKickingJavelin:
			J5N1 ABCDEFGHIJKLMMMNOPQRSTUVWX 1;
			Goto Ready3;
		
		FlashSlideKickingStop:
			TNT1 A 0 A_JumpIf(getJavelinMode(), "FlashSlideKickingStopJavelin");
			N4N1 RSTUVWX 1; 
			Goto Ready3;
		FlashSlideKickingStopJavelin:
			J5N1 RSTUVWX 1;
			Goto Ready3;
    }
}

class PB_NailgunAmmo : PB_WeaponAmmo
{
	default
	{
		Inventory.MaxAmount 120;
		Ammo.BackpackMaxAmount 120;
		+INVENTORY.IGNORESKILL;
	}
}