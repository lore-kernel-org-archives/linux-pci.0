Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038921;
	b=gGjUYBrCRkadUsTpJp087O9zDI3icADd90ycYjeVy0MYpW/1Dh/QQpv1E9qVn0uDbhpe
	 fy0lvhpXge4nJif7rO7YgNWzvBW6Jqa7YkSgZ3s/MX4ow07f1/lcdWfRuysvGpKAs5kJ/
	 1vxKV3FL2gEsDLL0dqOIHbH4VfNyR6CartNWOA9iLCDVxorxjGMk1L3zVCrqsoD5hJr/s
	 rxxFAbrA9S7MhaFYQElGQJ6xNdYnB56q2jEp4wnKMxeEYd0XO18igm8AMY8dPHUx3n94e
	 grOF7YzOkbuA6YLWKHWs2R9o8oDg1VbCDMdDzKyjmjGZX+9P8L8ZVgI3Brs+cjzpClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cgvvzcE02H5dk3Ve53TreEsYbOWLu81dwQ7vQk0bmso=;
	b=u1mfpK4CdXlFBR5wmBmBw9Q+X5KaLPcEW1/RgdpAEIM9e5ScvYhYVOgaDXUKRRzOsGBS
	 JQuL51O7fQrNKOqOzBGejl+mTVCtiL+N8x3rYbv/y1RayeFlJtrNcdMhqtcggFhgpqSew
	 23V3a8kdq4sdoFa3eH+5T/uQWehtTQCSNkXGazwkDhGdCsrQjlda9bqRDonKkPV5uWXVq
	 XDZ1ToAu4KkZRA1zHjkCRxSYlfxE1XRKif6zxPj2pNEiziLoJR6Aq/OuNxfDy0UgGH/Ra
	 GTskCIs5SkheBO4xOPCYeVzQvbhB7DRt1ym24LHlDjDs9Ul+qvhpoSPMnwzAZnWV9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwmG8gWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19670606A31F
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 15:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwmG8gWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD741F000D9;
	Wed, 23 Dec 2026 15:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038920;
	bh=cgvvzcE02H5dk3Ve53TreEsYbOWLu81dwQ7vQk0bmso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JwmG8gWDMypM46fByU64knXitQZg2+iCE5YROjdU+CyDKTJpxX40TYnrSjjrlE24q
	 2ji6XU/ErRNvKJVYfgSeD3v9hrIYEcUJvVUT4ni/c/mSLixjpSlVfk5DCuQdnDGM+a
	 k2H/pNriKSvDU3/rC58Q+ToisrVSwHQ5n/fWiS6Th+3HKtPjogkJ9y7dGNCcLAr2u9
	 k5vGWo37UG1w/+Q+3sunRMlgpYkIQXpmW+K6mf66LU9atz8YMdWV9ynIoKftUwtDps
	 kIMvUUvdZrmMVDHbUMX+SGkjIgM0//JK0lB33/ZfR2r8B0iKSA2WyG15JD6hQ4P2qc
	 b/Gf49g/KMqkg==
Message-ID: <sashiko-outbox-286332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223150337.65562-3-sieberf@amazon.com>
References: <20261223150337.65562-1-sieberf@amazon.com>
 <20261223150337.65562-3-sieberf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 15:15:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pciehp: pciehp_disable_slot() sets ON_STATE on -ENODEV
  for empty slot
--

commit ad1432e3ecfb768e5282417b9c545a56c1ddba65
Author: Fernand Sieber <sieberf@amazon.com>

PCI: pciehp: Return -ENODEV if Power Controller Control can't be read

This commit makes pciehp_get_power_status() return -ENODEV when reading
Slot Control fails or returns all ones, propagates that error to sysfs
and the enable/disable paths, and leaves ctrl->state in ON_STATE when
pciehp_disable_slot() bails out with -ENODEV.

Link: https://lore.kernel.org/all/20261218170035.1261019-1-rathodpriyank@go=
ogle.com/

> diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pcie=
hp_ctrl.c
> index 7805f697a02ce..88e29e0bb0448 100644
> --- a/drivers/pci/hotplug/pciehp_ctrl.c
> +++ b/drivers/pci/hotplug/pciehp_ctrl.c

[ ... ]

> @@ -383,8 +389,9 @@ static int pciehp_disable_slot(struct controller *ctr=
l, bool safe_removal)
>  	ret =3D __pciehp_disable_slot(ctrl, safe_removal);
>  	pm_runtime_put(&ctrl->pcie->port->dev);
> =20
> +	/* Devices stay enumerated if Slot Control couldn't be read */
>  	mutex_lock(&ctrl->state_lock);
> -	ctrl->state =3D OFF_STATE;
> +	ctrl->state =3D ret =3D=3D -ENODEV ? ON_STATE : OFF_STATE;
>  	mutex_unlock(&ctrl->state_lock);
> =20
>  	return ret;

[Severity: Medium]
Can this leave an empty slot stuck in ON_STATE?

pciehp_sysfs_disable_slot() drops ctrl->state_lock before queueing
DISABLE_SLOT, and pciehp_handle_disable_request() moves ctrl->state to
POWEROFF_STATE and calls pciehp_disable_slot() even if the slot has
already transitioned to OFF_STATE or BLINKINGON_STATE:

CPU0                                CPU1
pciehp_sysfs_disable_slot()
  /* ctrl->state =3D=3D ON_STATE */
  mutex_unlock(&ctrl->state_lock)
                                    pciehp_handle_presence_or_link_change()
                                      pciehp_disable_slot()
                                        remove_board()
                                        ctrl->state =3D OFF_STATE
  pciehp_request(..., DISABLE_SLOT)
                                    pciehp_handle_disable_request()
                                      ctrl->state =3D POWEROFF_STATE
                                      pciehp_disable_slot()
                                        pciehp_get_power_status() -> -ENODEV
                                        ctrl->state =3D ON_STATE <-- empty =
slot

If the port later recovers, subsequent sysfs enable requests fail and
presence or link changes will not bring up a newly inserted device until
another disable succeeds.

Only restoring ON_STATE when the slot was previously in ON_STATE or
BLINKINGOFF_STATE would avoid leaving an empty slot in ON_STATE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150337.6556=
2-1-sieberf@amazon.com?part=3D2
