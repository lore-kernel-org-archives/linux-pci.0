Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928248;
	b=FV/U0JDlEqrv2LetLHH8BuHdK42XDBnuy1oQRn4I/H5Co2u0yHGVyLjsffiANvKqwP6C
	 hzJcitE5vmTc8fL+eXmO+u59DBhXyDQ3mhoIWs52b1Sp4oHKjalBiZ2h4EqEHuOhimVa0
	 tT7H6p5euH2ltMHNMdJ7Pci/e4EfaauWbK/Aosy1yXUlrf94UNTDoQ5KyV1Qiqp1UcR+Z
	 9l9v0EJlw+PEKQTVk1Di8cvGK4X22fM+1MjH9E7kq7H79Zlx99CBlDYn8vjJ6BGr0dWPe
	 TkQuXZpUxPP1aX4BMNqoRp1DRSQGflf+Q+RTn0Ys7U9EXiksdsIR2uqfBw/Sm/GNqhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MU6+yTOC17LmKj8ZSkchgurmGnEkL0qWqtt8our6+cw=;
	b=syAilz90TW8RRUok0/2wIK/BwWOQ+Iq/DI7lW++qTgpYMIb1TemAiRCGu6037DYmgoS8
	 jvO+BaK0Dsh62ZrD0EuiLfKcDThT2w2CclGUhP0zmjoMIExH360mC3Htkj+qiUv/vkIgi
	 wI7MDTXFrzEqkJ54x9+MfZbny2dR2DS9Fh4c4GUi0aEE7aeWpUaIYSwPmjhiT8jR/LRau
	 FMfJKU7O08v7X2nQ+FcsyY8K3zaQrVOsLyoYcWqJHkpi/3W3CV6bkePah/6M8C7A5JoU4
	 ZCYfl5i6aqQysTUrrWM3O7hRhAPfkE4iIXo62zedc+CTraxAAJm9MQtxcw+8082+M6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWr3zGy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69717606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWr3zGy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A66D1F000D9;
	Tue, 22 Dec 2026 08:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928248;
	bh=MU6+yTOC17LmKj8ZSkchgurmGnEkL0qWqtt8our6+cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iWr3zGy4V5sbRm2XkLw4yUZp0Ht5+soVGy9I9qs0sSOMlOljcBCP6/syZhZN4XTcv
	 xI3M2IfH+vTU9E66irdusNEBCmoUJc6WfTUHObD9DhdxGQygB2lUMIHIID8Xbf7Q2G
	 SbmUnHndIxqF0tIAP0JthkyzSxZfva5DSM/8t8tBH3FAgRfJIPJdjM6TXxxdSB5Gk6
	 c2/KLm+8EMEIS6BSPNUWSraI9kGRzqy1hEQM5m9W7CAIKCtMvI77n2tT61GKZF142/
	 uojm/kNE7dGtEqXOOsw608ZkSyt1s5dswZ1GIr/ZrIyOd+I8GXvypPLygh54egqALf
	 KzOIFBc4Alepg==
Message-ID: <sashiko-outbox-283993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] PCI: Honor hardware MRRS limits during
 performance tuning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kai-Heng Feng" <kaihengf@nvidia.com>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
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
Date: Tue, 22 Dec 2026 08:30:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: host-bridge-wide mrrs_limit in
  pci_xeon_x2_bifurc_quirk() clamps wider ports
--

commit d3d95ebfad0f9d2a47d84683038e6b242a1a8a25
Author: Kai-Heng Feng <kaihengf@nvidia.com>

PCI: Honor hardware MRRS limits during performance tuning

This commit records hardware MRRS limits on struct pci_host_bridge for
Keystone, AM654 PG1, R-Car Gen4, and Xeon x2 controllers, and adds a
BCM5719 A0 revision check, so pcie_write_mrrs() and pcie_set_readrq()
honor them under pci=3Dpcie_bus_perf.

> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index 795d81c7a4de4..ba0b1accf3035 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c
> @@ -321,6 +321,7 @@ static void pci_xeon_x2_bifurc_quirk(struct pci_dev *=
pdev)
>  		return;
> =20
>  	bridge->no_ext_tags =3D 1;
> +	bridge->mrrs_limit =3D 128;
>  	bridge->enable_device =3D limit_mrrs_to_128;
>  	pci_info(pdev, "Disabling Extended Tags and limiting MRRS to 128B (perf=
ormance reasons due to x2 PCIe link)\n");
>  }

[Severity: Medium]
Can setting bridge->mrrs_limit =3D 128 on the shared host bridge clamp MRRS
for sibling x4 and x8 Root Ports on asymmetrically bifurcated Xeon 6
stacks?

On a stack mixing an x2 Root Port with wider ports (such as x8+x4+x2+x2),
all Root Ports share one host bridge.  Under pci=3Dpcie_bus_perf, enforcing
host->mrrs_limit in pcie_mrrs_hw_limit() clamps pcie_set_readrq(), so
drivers on sibling x4/x8 ports can no longer raise MRRS above 128 bytes.

Combined with bridge->no_ext_tags =3D 1 (32 tags max), this caps in-flight
DMA read data at 4 KiB per endpoint and throttles throughput on those wider
ports.  Scoping the Xeon x2 limit to the affected Root Port hierarchy would
avoid clamping sibling ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222081254.3558=
2-1-kaihengf@nvidia.com?part=3D1
