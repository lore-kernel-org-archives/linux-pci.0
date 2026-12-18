Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627960;
	b=hVtrvb5QU39RytU7y8akUh9I8xwNi3dU6occqKSBsgtVDTwmArHHK2e9j8yueUPyhLx+
	 he+6mgqn4vG/2kCHK3HDGJNZ0dGLeUgYjh2BJ34y2A2Sht+FhIel4gZZRG+4lRC1aHy3Z
	 36e/HXRCub29/FRCMa9M+Vxnlsp+clXffkpXbo8kjJh4O4l5LSxwZdm7fO5U3CGGDiukc
	 ruOs6BHTXA8m2tPkkv17SnQBOGe765opsBjgUD7hrNQiZwp9YMINlGeVhPH+CUQiCZe5G
	 uEpd3wKv+tX5qLS4m7vEe5yJ2qQEjLKpgtHohECBqsGnubc03FFL7OPgGboWMuPuNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N4cqeqTtgq0XrPzJbvgGV6FMB6tnD33G94n41ROLEoU=;
	b=rHOSHIJ5VqvMJII7tkX4RrI3qEda1neUZB3vuV2VKKuieEUAU50zP1D/Z961c4WiJEaB
	 1V6HkFn2b7gRy847diaw5k96X1eURNeKAdejmIBE7T6bLadfzutdJOcZP9A5WLqD666FD
	 D0TaEoPvPguHunF9Ax/Q1vXhBhoJO5vqGQn7XfGs+278IQDpY6mEh7PPUMTndBXl123hB
	 JXl8quLO9S4JYA1u+d7t9UqDp2c4ivsDs+5SaNUkjbhWHGoiSUargnvQoE+1qBD7QYq3e
	 QNWIb9qX9q6qtwXHAn/f8J8wrS74hRxJweijTZCTSmYOXfQHWs+iGS6KJ7oGdaskEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vw0L78sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B6606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 21:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vw0L78sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10F31F000D9;
	Fri, 18 Dec 2026 21:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627959;
	bh=N4cqeqTtgq0XrPzJbvgGV6FMB6tnD33G94n41ROLEoU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vw0L78sgi+SbMz7mDOFRLvWKzA2BzFKXsuvQrg3QLUz5T7zuqai7lPBT2GPCZzaNm
	 1YjANU7/4lgFFYlw38Wla3iakR2Osm6LmQBKDf0kTg8DS8ohjhSdLHEJ7JcDxvhxjd
	 YM0xwLek1iDpK2EeLVCCcv/PMMLWmLJyGa5i4RpR6k52mDh9kSa5uxua+KxcCp18Kf
	 McyVvCrJ2iUsXYOPdPz9uAFBpYj/2G8rkQ5fZxeBf1pjUp2APrdd1uykTSj9eUtnSJ
	 RGTjus8idy0M582C8zdJgCTF4DjmKIm2wyyrqwyHZDT39SRchYocAZkt/TVdc2W6iP
	 BXaiWifXI6ztQ==
Message-ID: <sashiko-outbox-278673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] PCI/AER: Expose AER configuration registers
 through sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218204840.2828292-2-rathodpriyank@google.com>
References: <20261218204840.2828292-1-rathodpriyank@google.com>
 <20261218204840.2828292-2-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 21:05:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/AER: race in aer_pm_runtime_get_active() misclassifies
  RPM_RESUMING
--

commit 2c83c1b59175593e2e6ab14650e23fdc7685e50f
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/AER: Expose AER configuration registers through sysfs

This commit adds CAP_SYS_ADMIN sysfs attributes under
/sys/bus/pci/devices/<dev>/aer/ to read and write per-device AER
configuration registers (masks, severity, ECRC controls, and Root Error
Command) while keeping saved capability state and IRQ handling in sync.

> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
> index 1973b6eba6b38..17adfba91f108 100644
> --- a/drivers/pci/pcie/aer.c
> +++ b/drivers/pci/pcie/aer.c

[ ... ]

> @@ -781,11 +1220,567 @@ const struct attribute_group aer_stats_attr_group=
 =3D {

[ ... ]

> +static int aer_pm_runtime_get_active(struct pci_dev *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret !=3D -EACCES)
> +		return ret;
> +
> +	ret =3D pm_runtime_get_active(dev, RPM_TRANSPARENT);
> +	if (ret)
> +		return ret;
> +
> +	pm_runtime_barrier(dev);
> +	ret =3D pm_runtime_resume(dev);
> +	if (ret >=3D 0)
> +		return 0;
> +	if (ret !=3D -EACCES) {
> +		pm_runtime_put(dev);
> +		return ret;
> +	}
> +
> +	if (pm_runtime_status_suspended(dev)) {
> +		pm_runtime_put(dev);
> +		return -EACCES;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can aer_pm_runtime_get_active() return 0 while dev is still in RPM_RESUMING?

After pm_runtime_resume() drops dev->power.lock and returns -EACCES,
pm_runtime_status_suspended(dev) reads dev->power.runtime_status unlocked
and only checks for equality with RPM_SUSPENDED.  If a device starts out
runtime-suspended with runtime PM disabled (for example, an AMD GPU display
audio function suspended by amdgpu_device_suspend_display_audio()), another
CPU can re-enable and start resuming it in this window:

CPU0                                CPU1
aer_config_rmw_dword()
  aer_pm_runtime_get_active()
    pm_runtime_resume_and_get()
      -> -EACCES
    pm_runtime_get_active(...)
    pm_runtime_resume() -> -EACCES
                                    amdgpu_device_resume_display_audio()
                                      pm_runtime_enable()
                                      pm_runtime_resume()
                                        runtime_status =3D RPM_RESUMING
                                        pci_pm_runtime_resume()
    pm_runtime_status_suspended()
      -> false (RPM_RESUMING)  <-- misclassified as active
  aer_config_rmw_reg_locked()         pci_power_up() / pci_restore_state()

Because pci_pm_runtime_resume() does not hold pci_cfg_access_lock(),
aer_config_rmw_dword() can read and write AER config registers mid-power-up
or perform an RMW against post-reset defaults before pci_restore_aer_state()
runs, overwriting aer_save_state with clobbered bits.

Checking dev->power.disable_depth and dev->power.runtime_status =3D=3D
RPM_ACTIVE under dev->power.lock (and retrying pm_runtime_resume() if
runtime PM was concurrently enabled) would avoid treating RPM_RESUMING as
active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218204840.2828=
292-1-rathodpriyank@google.com?part=3D1
