Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530203;
	b=feKSmJTaoe+FOsbjcm8tiFzFWCvHo1wTjVxQVzC2pEWtEsEUr14PDmo26OuFRR41vpG3
	 JCwpB1F69EbiZo958X4RPggBrEphYTbsE7FgF60oA6eX0zi3/eLHYatS1scfsG2fd2alE
	 Sbs1q3FTz80PtGoI/ifVDr9qrjgvjAs5XIuMb26jRb/cdqAklypzY5MybKyL/SUNivra1
	 DhO8Geoa92YFEFxqzUus9mDqtS9Jh9MWf4gBXLcBtYuW2fDvpmDfFegV4gHNtoE+VCght
	 m+vyXyEyuq1QOmvs7APioQgbmb8DchzRRYgIdH1dOuOB+F8Hh7J8AWWsLcvYP8tIASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1iM23QuZzLKTVmV621DjLfd94bysWE5wjcvvoAK4aNE=;
	b=iWw+CPldtCr1G0nBJ8MI2ZXJxeDnYLAFLaLWkKu1L9kYYCZOX73r3XaSODoRGtkOAy6Y
	 ZPOaykUcI3kCfr45uMEsV1BZMJxEwCZti5krSiKRfhu057ayzSRTApa75WwTSblyc6fPX
	 VrXIQhWPf5Phdl2AGhcmLrsWk9F+LyPPZUt7gT63Nw0abaSpaRjfBALajzfdgev7cjubM
	 XiqWDJrRjJurjuNJbnXMA1F/fRLCAAFwRYHrAi3H4jeZWuuYiBCf44AOknNUePV1VkM1x
	 J/+VwQrNRHk6SPRYj22hChYbFTgmnbDvDdAq0v9quyd15Rlhh94XlJ4ALI8bQQkWQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+FPCAhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168F0606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 07:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+FPCAhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E231F000D9;
	Tue, 29 Dec 2026 07:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530202;
	bh=1iM23QuZzLKTVmV621DjLfd94bysWE5wjcvvoAK4aNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+FPCAhLOp39hD92MGqSwHyH2TDpTcmiWIiLBTeLBizyjMqqkA/ohTx0Ld4j+7WPL
	 ntd4VqlT/VT9eu+CutMFcAVE75uBK+IsrLXfBnsID47a0xrB23vOsNGV88WvpYI/Pb
	 N8wvmwQN6Rh0iKTdD5sETwIIXf1bNwDBD6EMY9SegSCSzocr9xfdNpGufwgkBzwUmj
	 mvq7zslZ4Qcu2Ug28dzHyuP4Jf6aoflBPd5UhHA1GLL2exYDqpcJDzSUFb/Hie48Vv
	 zszx52SSkggE+az0Rk/Wjwb+Eg9bNuqrbPW7gLRuQzTjo7wvM+svdOOiFFlO+fJLnc
	 nZt0RqkDWmd7w==
Message-ID: <sashiko-outbox-291258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] PCI/PM: Keep hotplug ports out of D3 if they
 can't signal PME from D3hot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aviv Bakal" <avivb@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229072854.2096869-2-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261229072854.2096869-1-avivb@amazon.com>
 <20261229072854.2096869-2-avivb@amazon.com>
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
Date: Tue, 29 Dec 2026 07:43:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/PM: PME-from-D3hot check bypassed by
  platform_pci_bridge_d3()
--

commit 594e3bcdcf7cff8e0ff67bc29acfb41d86623bad
Author: Aviv Bakal <avivb@amazon.com>

PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from D3hot

This commit prevents native PCIe hotplug ports that cannot signal PME
from D3hot from entering D3, and moves the bridge_d3 initialization in
pci_pm_init() after dev->pme_support is populated.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..495f84673d116 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -3077,6 +3077,14 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
>  		if (platform_pci_bridge_d3(bridge))
>  			return true;
> =20
> +		/*
> +		 * pciehp masks the hotplug interrupt on runtime suspend and
> +		 * relies on PME to resume the port on a slot event. A port
> +		 * that cannot signal PME from D3hot is not resumed.
> +		 */
> +		if (bridge->is_pciehp && !pci_pme_capable(bridge, PCI_D3hot))
> +			return false;
> +
>  		/*
>  		 * Hotplug ports handled natively by the OS on x86 platforms
>  		 * were not validated by vendors for runtime D3 at least until

[Severity: Medium]
Can platform_pci_bridge_d3() bypass this PME check for ACPI-whitelisted
native hotplug ports?

acpi_pci_bridge_d3() returns true without checking pci_pme_capable() for
hotplug ports below a Root Port with HotPlugSupportInD3 set, as well as
for ACPI power-manageable bridges.

When such a port lacks PME from D3hot and runtime-suspends to D3hot,
pciehp_runtime_suspend() masks hotplug interrupts while
pci_finish_runtime_suspend() disables wakeups because pci_dev_run_wake()
returns false.  Slot events then fail to resume the port.

On CONFIG_X86, the new check is also shadowed by the
IS_ENABLED(CONFIG_X86) && bridge->is_pciehp return below it, so it has no
effect on x86.

Moving or integrating this check with platform_pci_bridge_d3() would need
to preserve ACPI bridges that wake from D3cold and account for
amd_rp_pme_suspend() mutating pme_support on x86 AMD Root Ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229072854.2096=
869-1-avivb@amazon.com?part=3D1
