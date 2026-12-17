Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469485;
	b=qwo3MadS14DStvsJoR/81ltd4nNT1Ff8ppPha/+PwcRTXZOviSS+y8vGFqv6txCae/Dh
	 MNY1c/f0oFwQjUnuE9iv+cEvgalCJJ7/Roqk4Mcis19q802hBOsAWFaPMyUmlahEcYVLC
	 m6HsjwhNuYuS+jmw2vVtNc0BVZtOi4s1TlrMsr/QkpiKUIsyGcgtErCrPjn/YphoAtbMW
	 3/BBDOEwSBLW5EOqubKTcO6iYFuyu3/gD79E8iVF3wXCMxymrA+nZJGypkt90SsfEEHx7
	 w+AZq2KJchypDdGPds0Z4w/673cOEspgXw6WvRHB9yszewWdJWyfqfkw4kwF95DNsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LEBOCpzP9D4YaHpKH+5+stIttrw2YpIIPsk/sYgDjD8=;
	b=TsxayDwNupSjtALxJ6n4Rs9x5Mf7wubi++TJSfphMh29IxhTIys/z9KNjVCFZ3mo7Cd/
	 O20XCHIb7VBnIRKc1wfWxJ8sbv8G3xod+f4aN+OUHmJoxdaxOcCqV8ro76g37FhcCL/er
	 qaI8hB+o8jqJAND74JmVrX4C4vXtWXawSOAuJCglefUCGyxmzuci7Cy/BLCC59uzoGWyc
	 LubdgEmmfIBvpQKDnYhrfuwUpfb7s7WTjEWcfYEDwKQTNCmX85Z7IbNg8wcbsH3dyrx/y
	 BOSrhAZCQ6ZecPdvojjOnFk0Kjw2jSXRkcmt4HLzSQLirMamSHVj7xhwg95Tllrbenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gA3NUZ/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB74606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 01:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA3NUZ/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650861F00936;
	Thu, 17 Dec 2026 01:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469484;
	bh=LEBOCpzP9D4YaHpKH+5+stIttrw2YpIIPsk/sYgDjD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gA3NUZ/VO+h2ZqYiF1phGupo3NzSyDM53EVwN1Y9Jlu4RxDABir0dulOwFGp+lj+4
	 OUH2EKSx9jbf85omBR0SChL5TG4uy+4vka9N5uoW3morenDw/askDC0MFlaNfab/BW
	 zaB0cDhJBWoeJmj0MrtrsjRDY/Tamg5L3EXfKhU6LzfGN3DrSuCHEvv2aCO9c0ZatV
	 m5vVuseA69d6REvznK9Ylss+LodftflzsRZRfl8NUfYPTnJd5w6SjBNWpFSEL/mlH3
	 0LdxC1HxvPAhmKgAkl+Eu5h5Ms1fUrhKezj8qgw4ccaGn0A8JHVAa0Fl5GpIvu1yZ1
	 2epNky+/FU6tw==
Message-ID: <sashiko-outbox-274299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/portdrv: Restore Bus Master on slot reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217005104.1826390-2-rathodpriyank@google.com>
References: <20261217005104.1826390-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 01:04:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/portdrv: pcie_portdrv_slot_reset() races with
  pci_enable_bridge()
--

commit 54216f46251d24aca885f18f29f032fae7645bde
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/portdrv: Restore Bus Master on slot reset

This commit re-enables Bus Master via pci_set_master() after
pci_restore_state() in pcie_portdrv_slot_reset() when dev->is_busmaster is
set.

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index f1beb440a3dce..5a82f959bd06d 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -756,6 +756,9 @@ static pci_ers_result_t pcie_portdrv_slot_reset(struc=
t pci_dev *dev)
>  	device_for_each_child(&dev->dev, &off, pcie_port_device_iter);
> =20
>  	pci_restore_state(dev);
> +	if (dev->is_busmaster)
> +		pci_set_master(dev);

[Severity: Medium]
Can this check of dev->is_busmaster race with a concurrent
pci_enable_bridge() call on the same port?

report_slot_reset() holds pci_bus_sem and device_lock(&dev->dev) on the
bridge, whereas a subordinate enable path such as vfio_pci_open_device() ->
vfio_pci_core_enable() -> pci_enable_device() -> pci_enable_bridge(dev)
calls pci_set_master(dev) without taking either lock:

CPU0                                CPU1
                                    vfio_pci_core_enable()
                                      ...
                                      pci_enable_bridge(dev)
                                        __pci_set_master(dev, true)
                                          pci_write_config_word(...)
pcie_portdrv_slot_reset(dev)
  pci_restore_state(dev)
  if (dev->is_busmaster)  <-- reads 0, skips pci_set_master()
                                          dev->is_busmaster =3D true

Here pci_restore_state() clears PCI_COMMAND_MASTER before CPU1 sets
dev->is_busmaster, so pcie_portdrv_slot_reset() skips pci_set_master().
Hardware Bus Master then stays clear while dev->is_busmaster is 1, so
later pci_enable_bridge() calls skip it, leaving DMA and MSI blocked.

is_busmaster and state_saved also share the same 32-bit bitfield word in
struct pci_dev.  pci_restore_state() clearing dev->state_saved concurrently
with __pci_set_master() setting dev->is_busmaster is a non-atomic data race
that can overwrite is_busmaster back to 0 before the check runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217005104.1826=
390-2-rathodpriyank@google.com?part=3D1
