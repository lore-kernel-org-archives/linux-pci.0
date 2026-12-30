Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629491;
	b=n60fuXq+8Fa//79afpwp3MKCUESxXgVeFm59ZkL5+BmVNd3Rr243Eous9Egmm4zdRluF
	 QyjJES5cknH0rMUV0649rbvefhvpsq+qVZqqSgWgZa3aY5Wsj8yv3G+SUWGlyF9E6s8t9
	 b1o/3gZQiTfO/oNbUJRccvshZBM5xpdsY5m30yQIuhmdC1fsFisk4a26HjF0/+VS4diZ1
	 CbvyqeX+CtQnoweDo78xrIt5GX2263XVg3Cyu2+DuE6E2qh3Z3mVqj7jzqbrGu6rH+6hq
	 QkoaQepvKNGfqoTZI5KWF43TFH4j+NCaAvZuwef+HSgAD17vS8PQQFl/L3qsjANmaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNB4sE+pLDynVwiO+o0CpN7nh5gRYoyKfHIyAIgswZ0=;
	b=RdtdNP8CXe67IY/9tJjt3QVTQPVN2TMZE3vpR6c+CswKrw1tHaTG9CWYAi+aKKZjzjY9
	 xU2NRFgzlXYuYoPJLxotjNsFC07cNRe02RZ7LHkIYPrxvavJ4/VF12GtIr0I84Dt4wNjv
	 FQbTzDvoqvYRQolVmzIdj5IeB/TSsCTcMXU9Q1oDKhyOAj/02k3QGx4kvbHhdEZuJiAIW
	 HqJNEtmBDFvLYyktYkwNIOyDKBA7tEqgubGhNedRUUholy1G+62x632+FY98m0XRiskAB
	 d7nhpbONyRwvqCcBPAW3wWICKB88xpOw6jP+icC3Gfqx54bgp0kqgopBC7D1G3ejK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xzf2tRoT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515B0606A31F;
	Wed, 30 Dec 2026 11:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xzf2tRoT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4791F000D9;
	Wed, 30 Dec 2026 11:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629490;
	bh=iNB4sE+pLDynVwiO+o0CpN7nh5gRYoyKfHIyAIgswZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xzf2tRoT5UIyyIkEXg4DhNBAIG05RygVdwSSjvAHVvTo6MvrB9vGi3XcvAHxLJ0Hv
	 pTZiMemU2AEUiYC4yXWlDZcHaM5UfnFExRFqOerEmH0A0ZjuWTIL38VKS5PHV9jX7J
	 k7LduXgqRj9U8Z9SQfIjeF9krdAMOVHzrxEC3I+SmLSAJ5z9NRN2ZVIiD+70glX8CI
	 2kRAvJ786kTgrYrkTpYUrZcumn6dD7vN2wcN+N9DIOmz0EidaNBr3K9TtsycILwceo
	 IH84o6wmL5r99aq5PikhjSGOfqcGEKtotW5QpeY7nOuxMKtD6Dr9ddq0ipf4M7/1gx
	 EyByDzU6DrHkw==
Message-ID: <sashiko-outbox-292749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] PCI: ecam: Allow reusing PCI domains for Phytium
 host bridges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cui Chao" <cuichao1753@phytium.com.cn>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <6baf20d11c3d2bd92bc41ad5504290997f814949.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
 <6baf20d11c3d2bd92bc41ad5504290997f814949.1798627369.git.cuichao1753@phytium.com.cn>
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
Date: Wed, 30 Dec 2026 11:18:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: ecam: setting bridge->domain_nr causes unbalanced
  ida_free()
- [Medium] PCI: ecam: setting bridge->domain_nr bypasses DT domain
  reservation
- [Medium] PCI: ecam: missing bus-range validation for shared PCI
  domains
- [Low] PCI: ecam: bridge->domain_nr set when
  CONFIG_PCI_DOMAINS_GENERIC=3Dn
--

commit 6866862e7ba45a8422b004abcc19f8b1a1aa46ef
Author: Cui Chao <cuichao1753@phytium.com.cn>

PCI: ecam: Allow reusing PCI domains for Phytium host bridges

This commit adds pci_domain_reuse_ecam_bus_ops for the phytium,ps-pcie-ecam
compatible so multiple DT host bridges can share a linux,pci-domain value by
assigning bridge->domain_nr directly in the ECAM init callback.

> diff --git a/drivers/pci/ecam.c b/drivers/pci/ecam.c
> index a9b3bce2492f0..bca3ded8e8a47 100644
> --- a/drivers/pci/ecam.c
> +++ b/drivers/pci/ecam.c

[ ... ]

> @@ -221,6 +223,36 @@ const struct pci_ecam_ops pci_generic_cam_ops =3D {
>  };
>  EXPORT_SYMBOL_GPL(pci_generic_cam_ops);
> =20
> +static int pci_domain_reuse_ecam_init(struct pci_config_window *cfg)
> +{
> +	struct pci_host_bridge *bridge;
> +	int domain;
> +
> +	bridge =3D platform_get_drvdata(to_platform_device(cfg->parent));
> +	if (!bridge)
> +		return -ENODEV;
> +
> +	domain =3D of_get_pci_domain_nr(cfg->parent->of_node);
> +	if (domain < 0)
> +		return domain;
> +
> +	bridge->domain_nr =3D domain;

[Severity: High]
Does setting bridge->domain_nr here cause an unbalanced ida_free() when the
host bridge is released?

drivers/pci/probe.c:pci_release_host_bridge_dev() {
	...
	/* Host bridges only have domain_nr set in the emulation case */
	if (bridge->domain_nr !=3D PCI_DOMAIN_NR_NOT_SET)
		pci_bus_release_emul_domain_nr(bridge->domain_nr);
	...
}

When a phytium,ps-pcie-ecam host bridge is unbound, removed, or fails probe
after pci_domain_reuse_ecam_init(), pci_release_host_bridge_dev() frees
bridge->domain_nr from pci_domain_nr_dynamic_ida.  If
of_pci_reserve_static_domain_nr() never ran, that ID is not allocated and
ida_free() triggers WARN(1); if it did run, releasing one bridge clears the
static reservation while sibling bridges still use that domain.

[Severity: Medium]
Can bypassing of_pci_bus_find_domain_nr() leave Phytium's static DT domains
unreserved and allow domain collisions?

Because bridge->domain_nr is no longer PCI_DOMAIN_NR_NOT_SET,
pci_register_host_bridge() skips pci_bus_find_domain_nr() ->
of_pci_bus_find_domain_nr(), which is the only caller of
of_pci_reserve_static_domain_nr().

On a system where only phytium,ps-pcie-ecam bridges have probed, an emulated
bridge calling pci_bus_find_emul_domain_nr() (such as hv_pci_probe()) can be
assigned the same domain number.  Skipping pci_domain_nr_static_ida also
allows a non-Phytium DT host bridge to claim the same linux,pci-domain.

[Severity: Medium]
Should pci_domain_reuse_ecam_init() reject missing or overlapping bus-range
windows before allowing domain reuse?

If a phytium,ps-pcie-ecam DT node omits bus-range,
devm_of_pci_get_host_bridge_resources() defaults bridge->windows to
[bus 00-ff], and pci_ecam_create() only truncates cfg->busr without updating
bridge->windows.

pci_register_host_bridge() only checks for an existing root bus at the
starting bus number via pci_find_bus() and discards the return value of
pci_bus_insert_busn_res().  Partially overlapping bridges in the same domain
therefore still register with bus->busn_res.parent left NULL, breaking glob=
al
(domain, bus) uniqueness.

[Severity: Low]
Is setting bridge->domain_nr safe when CONFIG_PCI_DOMAINS_GENERIC is
disabled?

CONFIG_PCI_HOST_GENERIC only depends on OF, and pci_register_host_bridge()
only uses bridge->domain_nr under CONFIG_PCI_DOMAINS_GENERIC.  When
CONFIG_PCI_DOMAINS=3Dy without CONFIG_PCI_DOMAINS_GENERIC, the assignment is
ignored during registration but still freed on teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798627369.gi=
t.cuichao1753@phytium.com.cn?part=3D3
