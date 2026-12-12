Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083856;
	b=ZiaOpoCEfnX8zNMxKTdE4me1dG7idCwl7DE1DMR7QXlybD43yNJqffvKftZBS8ncCkrs
	 aEbX4iLHX4xcUGn4Za/Lt9XXUsZLjtkZYgnyFeMUX6bj/ENTQfdn1tQHh39dEkSASk2F2
	 /6EG/tt7nRxdTTg5pySSlWAETVvhWWADVhdLegC4hMxuPInNxvLpxcmMRePtcFde667w1
	 UCb9DmVuhQVhjK8XtlWkneZOY0ktEkD/e7HFzxShhDa+3hPaWrvG9eZmiDK7iUo71ibrZ
	 xWYvQi4D67T6P1Tnd2XXUoMwENbkXSmh1ajxl2aysLlQvYlfX7TcStvzkqkc9c1vJIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JIzl5q7dJ3bVThMffI8BLRQF6EmVLczg7/V5DGSbebc=;
	b=cLRsbKDdB9CocgJuM/vxQtuRR5hKlx7u0Kw2WAghNc/VVZ2TE+tcKQJwFEIAghh16fap
	 oLW4iab8T7eLtDpbTtxGsxTQ928dWUVohf/EnqeOzkN697B+AYIctfHgKCztsfpUM8jip
	 60JCt2zhtMfB1sAyMROy0xsVBRKHezRbMiLywYfLbONr0wCTLLBwnY7oqpUHqBF0z8Q6F
	 0yuNo+vsUyGPMHGOdrHbyViRi3j6KuLeIm8V+W4GX1J3gfhRItlpn6Fmx1vLaRUsx2gx4
	 8ShTKh8A6xNp19mMn4Hs4RV6iYltZKuRkfi9dEt9n01ucOlmghB4LlOWLaUS5DX8ywQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDawEZIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A92606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 13:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDawEZIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673A61F00936;
	Sat, 12 Dec 2026 13:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083855;
	bh=JIzl5q7dJ3bVThMffI8BLRQF6EmVLczg7/V5DGSbebc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VDawEZIRezb0kYUxdy7gHwyliHkRH9Zr2TZ1PobSW8V2g0T2cLEZTGmawERDianrj
	 3ktk1fBovjYuHeDkMiH2LKLidS/Y6zTcGW7E1hlbRR+C7kfrZVFgTwzJQ7bkXbyyg5
	 Lbnv70RNj0N8Tgnt+usQ0iDSma0e+/JVxtQ5iEpNSU0KsTWec6KdIxqyoIjfS+aV1r
	 SEsgEV8ty7M/lJ6mbczNhdwD0Bn+qP2HqHyGsgf2bJiQwC8n0CpujL8pHw5m2qryJ1
	 wsOvS5QfLbiBqEc47IKy2WDpCpn31Nzx9G8YjuGnBPO5z4NwBDIRjSAvFxW8bJAOVG
	 4zoIKpJVXaTwA==
Message-ID: <sashiko-outbox-265615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] PCI/portdrv: Add per-device flag to disable
 native PCIe port services
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212-b4-sg2042-port-services-v2-1-1743d0a56c9a@iscas.ac.cn>
References: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
 <20261212-b4-sg2042-port-services-v2-1-1743d0a56c9a@iscas.ac.cn>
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
Date: Sat, 12 Dec 2026 13:57:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/portdrv: -ENODEV in pcie_portdrv_probe() breaks PM,
  recovery, and RCEC
- [Medium] PCI/portdrv: per-device flag desyncs host native_* and drops
  portdrv PM
--

commit d5fb7beb3d3471e4dac30f67fea545fe1ec9cb40
Author: Han Gao <gaohan@iscas.ac.cn>

PCI/portdrv: Add per-device flag to disable native PCIe port services

This commit adds PCI_DEV_FLAGS_NO_PORT_SERVICES and returns -ENODEV from
pcie_portdrv_probe() when it is set, preventing portdrv from binding to the
port or allocating an interrupt vector for port services.

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index 32fc623dd4108..a9eb711614cff 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -688,6 +688,9 @@ static int pcie_portdrv_probe(struct pci_dev *dev,
>  	int type =3D pci_pcie_type(dev);
>  	int status;
> =20
> +	if (dev->dev_flags & PCI_DEV_FLAGS_NO_PORT_SERVICES)
> +		return -ENODEV;
> +
>  	if (!pci_is_pcie(dev) ||
>  	    ((type !=3D PCI_EXP_TYPE_ROOT_PORT) &&
>  	     (type !=3D PCI_EXP_TYPE_UPSTREAM) &&

[Severity: Medium]
Does returning -ENODEV here break bridge power management, AER/DPC recovery,
and RCEC linking by leaving the port unbound?

Leaving dev->driver NULL skips runtime PM setup and causes
pci_pm_suspend_noirq() to exit early, bypassing pci_prepare_to_sleep() and
upward skip_bus_pm propagation.  Commit 834171efeeff ("PCI/portdrv: Allow
probing even without child services") kept portdrv bound to avoid this.

Unbound switch ports also have no pcie_portdrv_err_handler, so
report_slot_reset() skips them after pci_bus_error_reset()
(PCI_RESET_NO_RESTORE), leaving bridge config space and ACS unrestored.  If
set on an RCEC, skipping pcie_link_rcec() leaves RCiEPs with dev->rcec NULL.

Returning 0 from get_port_device_capability() instead exits
pcie_port_device_register() before pcie_init_service_irqs() and
pcie_device_init(), allocating zero vectors while keeping portdrv bound.

> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index 4c1b1e557a607..922b5f9cc55ca 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -266,6 +266,8 @@ enum pci_dev_flags {
>  	 * integrated with the downstream devices and doesn't use real PCI.
>  	 */
>  	PCI_DEV_FLAGS_PCI_BRIDGE_NO_ALIAS =3D (__force pci_dev_flags_t) (1 << 1=
4),
> +	/* portdrv does not bind to this port */
> +	PCI_DEV_FLAGS_NO_PORT_SERVICES =3D (__force pci_dev_flags_t) (1 << 15),
>  };
> =20
>  enum pci_irq_reroute_variant {

[Severity: Medium]
Should this be a struct pci_host_bridge native_* bitfield rather than a
per-device pci_dev_flags_t bit?

When PCI_DEV_FLAGS_NO_PORT_SERVICES is used, host->native_aer and the other
native_* flags stay 1, so pci_aer_init() still sees pcie_aer_is_native() as
true and enables AER reporting and ANFE with no AER handler bound.  Other
callers such as pciehp_is_native() remain out of sync as well.

This also consumes bit 15, the last bit of unsigned short pci_dev_flags_t,
and forces host bridge drivers like pcie-sg2042 to add a global PCI-to-PCI
bridge quirk instead of configuring the pci_host_bridge they allocate.

Adding a native_bwctrl bit to struct pci_host_bridge and checking it in
get_port_device_capability() would let host drivers clear native_* directly,
keeping native_* queries consistent and binding portdrv with zero vectors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-sg2042-=
port-services-v2-0-1743d0a56c9a@iscas.ac.cn?part=3D1
