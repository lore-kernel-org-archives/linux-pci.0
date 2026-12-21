Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847939;
	b=0jQCrA+6c7baCkO8WZSaRGMchXHmv8ZmuIc3O4midmHd0DP2R76p8LQs36VsZdAqZ80T
	 YXQQ28on0dDHdoh6EKmpL1GSHcJsy2nuQAPJFqUGt2gqUNOzXWk/zEtjr4nxRVA8PsTCZ
	 AQqai/J0/J2dm+/3mbd15186fqIPOUB8uoIesA4ouilPZ41aQ9AJxHSuDyi0M5KX/1RxH
	 cH7rpcJAe1kzT8lN5KY1qnjnp/74QLAjB/gY7V1OBXi14gP2EBhBWJCo6urXj6xb61yFf
	 UYV1KjzKXGMN4GAWJBdFxzsfGRIetTuZ5U3zEH2xH2/JfLg1kAFWv/62k03dXtjZOWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=llc7fNuCKUM5Fs0kh5ZsaISYAyk7Kg+V/jK6TMpwwEU=;
	b=tRWcC7yBmLpSq3EvbpXTobfOqBPe1tpO8O3s1lWi3PzDvQQ4Ly+91gwOw7nrkLQUvIz6
	 y/zmtTvQ5bWbUTeAxVNtyqGR1Af6X9j16OsX7+wphS4MFVxJcuBMuWSbmP0RK1rRKa5W2
	 q0ATrPnWjP4UlK/IoESZuYNnmpdLnd3DuLymtmihwm/UlrrlKZJy9zvUurS/+FJS88LuN
	 Cu8GjwCCjzZotChLsJxT5ygrhDwN0dQqPDsKhusKFrBJzLLuBm13ZJAubRFCx6l/1Jhq/
	 pPM5IGMcv0aQNsomOH3nbe5BBF88gsu40iRWPG47oaMvXj9QND1wW+qMv87VUy+dmHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlhNcfiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022F6606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlhNcfiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7425B1F000D9;
	Mon, 21 Dec 2026 10:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847938;
	bh=llc7fNuCKUM5Fs0kh5ZsaISYAyk7Kg+V/jK6TMpwwEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlhNcfiGgIvXKigOOVGpukTzI7a6p8Uh8GtLjG5k4slnjfLjKELB6i1pBpVuyJwcq
	 6JbdFCL24uqk1mEQZ1gGBTiMyykw3y/Xm1H0CBOkZGzLDkMliafQjomHXV5lBwlqX7
	 5D3bOioLAZyS4k6diYOZQ+oZOfXiO/aPm4c7y0qgd63NptAtyn0uAkqFvwS81sbZwS
	 mrDz9Y1SOurHJx15u1Q3lx6HbjWLfcRh7o6RW7QC+GZU1YreNiofiQaMQYuEvxMjuT
	 nkqdrDgRsCzGuEsJAvDHupTDN+wPfz6gqR2f3rTMQlP+CDFqwnUE2DBFRN2bcI8MQR
	 9f+PTqPFWbv/g==
Message-ID: <sashiko-outbox-281431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/portdrv: Don't clear bus mastering on ports
 without services
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lokanadha M R" <lokanadha.r@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
References: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 10:12:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/portdrv: PCI_COMMAND and pci_dev bitfield race with
  pci_enable_bridge()
- [Low] PCI/portdrv: pci_set_master() still called on no-IRQ hotplug
  ports
--

commit bfe0f1c9b28f8a8421901cbd48451d06743a2e11
Author: Lokanadha M R <lokanadha.r@oss.qualcomm.com>

PCI/portdrv: Don't clear bus mastering on ports without services

This commit moves pci_set_master() after pcie_init_service_irqs() and drops
pci_clear_master() from the no-services path in pcie_port_device_register(),
so probing a port without services does not disable bus mastering for
downstream devices.

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index f1beb440a3dce..0bf80f26c1455 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -338,7 +338,6 @@ static int pcie_port_device_register(struct pci_dev *=
dev)
>  	if (!capabilities)
>  		return 0;
> =20
> -	pci_set_master(dev);
>  	/*
>  	 * Initialize service irqs. Don't use service devices that
>  	 * require interrupts if there is no way to generate them.

[Severity: Medium]
Can removing pci_set_master() before pcie_init_service_irqs() race with a
concurrent pci_enable_bridge() on PCI_COMMAND and struct pci_dev flags?

Previously, dev->is_busmaster was already 1 during pcie_init_service_irqs(),
so a concurrent downstream pci_enable_device() -> pci_enable_bridge()
returned immediately.  Now pci_is_enabled(dev) is true while
dev->is_busmaster is 0 throughout IRQ vector setup, and pci_enable_bridge()
takes no lock on the bridge (and PCI devices do not set need_parent_lock),
so it can call __pci_set_master() while pcie_init_service_irqs() runs
pci_intx():

CPU0                               CPU1
pcie_port_device_register()
  pcie_init_service_irqs()
    pci_alloc_irq_vectors()
      ...
        pci_intx()
          read PCI_COMMAND (BM=3D0)
                                   pci_enable_bridge()
                                     __pci_set_master()
                                       read PCI_COMMAND
                                       write PCI_COMMAND (BM=3D1)
                                       dev->is_busmaster =3D 1
          write PCI_COMMAND (BM=3D0) <-- clobbers PCI_COMMAND_MASTER

If pcie_init_service_irqs() then fails and jumps to out, pci_set_master()
never runs, leaving PCI_COMMAND_MASTER clear in hardware while
dev->is_busmaster stays 1 and blocks future pci_enable_bridge() calls from
re-enabling it.

There is also a data race on the 32-bit bitfield word in struct pci_dev
shared by is_busmaster, msi_enabled, and msix_enabled: concurrent writes
from __pci_set_master() and MSI/MSI-X setup or teardown can lose updates to
msi_enabled or msix_enabled, causing pci_irq_vector() to return the wrong
IRQ or -EINVAL and pci_free_irq_vectors() to skip teardown and leak IRQ
descriptors and dev->msix_base.

> @@ -353,6 +352,8 @@ static int pcie_port_device_register(struct pci_dev *=
dev)
>  			goto out;
>  	}
> =20
> +	pci_set_master(dev);

[Severity: Low]
Should pci_set_master() be skipped when pcie_init_service_irqs() fails on a
hotplug-capable port?

When pcie_init_service_irqs() returns an error and PCIE_PORT_SERVICE_HP is
set, execution falls through to pci_set_master(dev) despite the commit
message stating Bus Master is set only after pcie_init_service_irqs()
succeeds.  With pciehp_poll_mode disabled (the default), pciehp_request_irq=
()
fails request_threaded_irq(-1, ...) and leaves no service driver bound while
Bus Master was still enabled, and polling mode does not need Bus Master
either.

Moving pci_set_master(dev) into an else branch of if (status) would match
the stated intent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-portdrv-ke=
ep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com?part=3D1
