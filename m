Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762315;
	b=ZCACm5m8hdX30wRXkxXIOnlslzxfcMKPObeiFkyVaUZBTSewmeXOo0ZO5SQLiwd0i5Sm
	 Suu+Y4K9gXYei4rF9JKeLR8QgRK64DK/weWstpHkMHk8YIWiF1sTS7Z2IkwfXukgMdTiw
	 56kA4moEXcOay/QWMxhTcj56CMTaSRDI8RyGFNZmiEPHVng8RHOFnhhszPGEA20xL1eim
	 Y2Yms1Vz7hXshUDBZ8JJmx6VBU4fb4OA/cGVopme4XWnOFWkWzVaGPsCY4b7LJDYSbKkq
	 Ph9dZfroGqlmXmAPtUEVS5MG0OlzHWrsW8x2qDXMRQXiy209/vLbOqVIg8F0NEDL0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aOUSxwk34Y+6vxehcnFK0WPubJ0TLFvHtGRg2pHJEPE=;
	b=NXrNeLKtJhl1W/O2MBbRKM0xHcbv+Lq18vHgBel7DsqJ67B4V2Ih7cnn8y0dnfu1b2HU
	 RQ8JvR5hCb6VsENM4VCNPhriKIzK0CQ0tsCCGBWietCeglLVQWCvNkTgfZzVtqdsAsHUr
	 rUiW37YqT1FBX9yUglUDmC8KvdhFXLo7qgGBuqC9fM0dPa51uKYsJbY8uqbJ3imRsekeO
	 B0Vadg6vzcU5QRQ5LRGDOJMGQ9juI9A4rQc+3Dk77evOm1PS9exclUVNjPEyRYG3y1gEf
	 drz9J5RBAteU6oaMq+Ky4tA/ACpiBeQnglcRR71t6w0XJhb4fEvVT2QupLoouP27Mxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rvop5B2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EFC606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 20:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rvop5B2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E1F1F0092B;
	Tue,  8 Dec 2026 20:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762315;
	bh=aOUSxwk34Y+6vxehcnFK0WPubJ0TLFvHtGRg2pHJEPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rvop5B2u9mWlIMMNaYe7Uc0iGCyhtC4k0eUnJXZX1m9nJ9GunlfYijM+Ki/AB30Nw
	 aL/02AhgUlO7x1fQksBJ19UUBCFzuQ51+/sl/8eFX5zOkZsBqpa6sxBkaVw2uxI7Kg
	 KFj3zwSHvxoQKTI71Ua+RUwcD2cc7VPvVoOSUs9jsDAFvP187eET6sP+/imB5hlHhu
	 DBuEcgHIHx0XiCAH6EL+8ddl/cs4GUc/q5fsARL2eUI2NJePWeJAeVRUc49pUEjG6e
	 E3Emvr3Ay4m8qMBuhmb1RO5aWNENBCMrY2eDM0/xdrjcUTA4fLpd4ukQUY8wUTkX1A
	 ptOQE5s7rpcCg==
Message-ID: <sashiko-outbox-257430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] PCI: rzg3s-host: Fix NVMe resume errors after
 s2idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261208201605.4099948-8-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
 <20261208201605.4099948-8-claudiu.beznea@kernel.org>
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
Date: Tue, 08 Dec 2026 20:38:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI: rzg3s-host: s2idle awake path triggers MSTOP in
  rzg2l_cpg_resume()
- [Medium] PCI: rzg3s-host: s2idle awake path runs before
  host->suspended check
--

commit e11a4960c20e494518bbb2ee368245ad46f4f592
Author: Ovidiu Panait <ovidiu.panait.rb@renesas.com>

PCI: rzg3s-host: Fix NVMe resume errors after s2idle

This commit skips powering down and reinitializing the RZ/G3S PCIe host
controller during s2idle when pci_host_common_d3cold_possible() reports
that D3cold is not possible, and calls device_set_awake_path() so the PM
domain keeps the controller clocks enabled.

> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/contr=
oller/pcie-rzg3s-host.c
> index 97bd9f0128dfc..887bfeb54e836 100644
> --- a/drivers/pci/controller/pcie-rzg3s-host.c
> +++ b/drivers/pci/controller/pcie-rzg3s-host.c

[ ... ]

> @@ -1947,11 +1948,19 @@ static int rzg3s_pcie_probe(struct platform_devic=
e *pdev)
>  static int rzg3s_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct rzg3s_pcie_host *host =3D dev_get_drvdata(dev);
> +	struct pci_host_bridge *bridge =3D pci_host_bridge_from_priv(host);
>  	const struct rzg3s_pcie_soc_data *data =3D host->data;
>  	struct rzg3s_pcie_port *port =3D &host->port;
>  	struct rzg3s_sysc *sysc =3D host->sysc;
> +	bool pme_capable;
>  	int ret;
> =20
> +	if (pm_suspend_target_state =3D=3D PM_SUSPEND_TO_IDLE &&
> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable)) {
> +		device_set_awake_path(dev);
> +		return 0;
> +	}

[Severity: High]
Does keeping the controller awake across s2idle regress resume on RZ/G3S
and RZ/G3L?

On RZ/G3S and RZ/G3L (rzg2l-cpg.c), pci_aclk and the disabled no_pm clock
pci_clkl1pm share MSTOP(BUS_PERI_COM, BIT(10)), and the power domain sets
GENPD_FLAG_ACTIVE_WAKEUP.  With device_set_awake_path(dev) set, genpd
leaves pci_aclk enabled across s2idle and skips pm_clk_resume() on resume.

On s2idle resume, rzg2l_cpg_resume() -> rzg2l_mod_clock_init_mstop_helper()
calls rzg2l_mod_clock_module_set_state(clk, true) for the disabled
pci_clkl1pm, decrementing the shared mstop->usecnt and asserting MSTOP
once it reaches zero (first resume on RZ/G3S, second on RZ/G3L).

Because rzg3s_pcie_resume_noirq() also returns early when !host->suspended,
MSTOP stays asserted and downstream PCIe drivers resume against a stopped
controller.  A separate CPG clock driver fix was mentioned on the mailing
list, but it is not in this tree, so this patch breaks those platforms.

> +
>  	if (host->suspended)
>  		return 0;

[Severity: Medium]
Should the host->suspended check come before the s2idle check?

If a prior rzg3s_pcie_resume_noirq() failed, genpd_finish_resume() leaves
the PM domain clocks enabled while the error path asserts resets and keeps
host->suspended set.  Inaccessible downstream devices move to PCI_D3cold
in pci_power_up(), making pci_host_common_d3cold_possible() return false.

On the next s2idle, rzg3s_pcie_suspend_noirq() sets awake_path before
checking host->suspended, so genpd_finish_suspend() keeps the clocks
running for an already-suspended controller.  Checking host->suspended
first avoids walking the bus and lets genpd gate the clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201605.4099=
948-1-claudiu.beznea@kernel.org?part=3D7
