Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009303;
	b=ZotuchoHSzxPl9bsz0pKYCku+BsaZdbidMPdsnWzcuj+VdLyazF0UqM2qr7YE2if527r
	 iAymzQNNhMuXc3K8EC/56PvuT7AxJdIVaahdEG/Ij9fRnLuYzdDfmxCei2zZ/3E13wYQw
	 ryWG4d5fLYhomrSiiwDhCDSBF/Ql+VJBE66Paynf0brd7AF5VvWagRB7QsjU6RlMr0auv
	 KjUcc3XHRq8pTS/YnzjyxmsHMSTeHTjnZC75xPN+YMoZ3glz5bZCVBqqQuvKfUY/0w3U5
	 x17bhd02pAMFrOrPs6T92omJdIDdS4Ywi85bnnRFIt6YUnVu16cbr/iV6C9Ku3jwF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UdaDcu2/IOxWPprek2Dv4Tb3RTagxDOO6qXygWOP8ok=;
	b=07IjR14LIJwRbptUwnRTHUY26tRZBfldsV9nedNHnAJGs+Qz/pQi3tPwIJRKoH107YpA
	 4ImikxNcIA4jtYWLXCH8MRopQXXeBoAiHwIVUqbo9kuKEN1g7v06pvrXmdy4KXwHLG606
	 YB9iSzxalvmE62rhqM85MVD5iuoCPYqVcqjQNW9WRx+ld4zsWXweVPYkYRhzbOkfEeXcT
	 pZ76LMGeOoN0PFvJZevbpIBEtGrlsV3OZmiTiW1cREwzz0rw+Bi24Vw4pxwcc3RTglcLv
	 iD1vHFbwKkcTPXIhVaaJv+nkLzZLGkoyiQvEeUUvT4ccFrc9Az0Q4ElRpPxPkRUgLhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dr0NscoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659F0606A330
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 17:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dr0NscoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E256E1F01562;
	Fri, 11 Dec 2026 17:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009303;
	bh=UdaDcu2/IOxWPprek2Dv4Tb3RTagxDOO6qXygWOP8ok=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Dr0NscoKCxkHxTc+vqB8UrKYB543qELUW91p0RcLNm2fnMFi4RYeaKRrRcmgNs++j
	 PmKDQWNZSvWRxJjKAOqw1TP5nY9Ug+6pxE1McKywfshaZVTeDspNta+CQbnf9M9k3W
	 Qj2lMtZueVfPjQMMZzcRsRF8EfaqEDrXZkw9xJ3JW3pFuy42tfmjq6M5J+2CzRhlvH
	 odSlwgVjmIIlZhXi+O+De9RnrxhA7roNEU0zPAKdqiKamPF5SPV673yGfnhJzQeLGF
	 cG+a3ApNLu0W4p25eKas9oy/pI78bB5I4q/WPOj3mvY2+4sTHJFWW58AhnH2PneiHg
	 f3ZFIV+WBA7hg==
Message-ID: <sashiko-outbox-264086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] PCI: apple: Remove MSI parent IRQ domain on probe
 failure or removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261211162734.32596-11-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-11-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 17:15:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI: apple: module unload removes active MSI domain without
  remove callback
- [Medium] PCI: apple: irq_domain_remove() runs on rmmod before PCI bus
  teardown
--

commit 5c64a3a04f746e1e0bcc4f40a3ff2264d6da1ef2
Author: Lee Jones <lee@kernel.org>

PCI: apple: Remove MSI parent IRQ domain on probe failure or removal

This commit saves the struct irq_domain returned by
msi_create_parent_irq_domain() in apple_msi_init() and registers a
devm_add_action_or_reset() callback to remove it during devres teardown.

> diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller=
/pcie-apple.c
> index bb6f1e58d68fe..043e5b03cbefa 100644
> --- a/drivers/pci/controller/pcie-apple.c
> +++ b/drivers/pci/controller/pcie-apple.c
> @@ -678,8 +678,14 @@ static const struct msi_parent_ops apple_msi_parent_=
ops =3D {
>  	.init_dev_msi_info	=3D msi_lib_init_dev_msi_info,
>  };
> =20
> +static void apple_msi_domain_remove(void *data)
> +{
> +	irq_domain_remove(data);
> +}

[Severity: Medium]
Can apple_msi_domain_remove() run on module unload while child PCI devices
still hold active MSI mappings?

CONFIG_PCIE_APPLE is tristate and apple_pcie_driver has no .remove callback
(suppress_bind_attrs only hides sysfs unbind, not rmmod).  On rmmod,
__device_release_driver() invokes devres_release_all() without stopping or
removing the PCI root bus first.

Because info.size is set before pcie->nvecs is read, active MSI mappings
live in domain->revmap_tree.  irq_domain_remove() then hits
WARN_ON(!radix_tree_empty(&domain->revmap_tree)) and frees the irq_domain
while child MSI domains and IRQ descriptors still reference it.

[ ... ]

> @@ -713,11 +719,14 @@ static int apple_msi_init(struct apple_pcie *pcie)
>  		return -ENXIO;
>  	}
> =20
> -	if (!msi_create_parent_irq_domain(&info, &apple_msi_parent_ops)) {
> +	domain =3D msi_create_parent_irq_domain(&info, &apple_msi_parent_ops);
> +	if (!domain) {
>  		dev_err(pcie->dev, "failed to create IRQ domain\n");
>  		return -ENOMEM;
>  	}
> -	return 0;
> +
> +	return devm_add_action_or_reset(pcie->dev, apple_msi_domain_remove,
> +					domain);

[Severity: High]
Does registering apple_msi_domain_remove() with devm_add_action_or_reset()
cause a use-after-free of struct irq_domain on rmmod pcie-apple?

Without a .remove callback on apple_pcie_driver, unloading the module runs
devres_release_all() while the PCI root bus is live.  Calling
irq_domain_remove() with active MSI mappings hits WARN_ON() on revmap_tree
and frees the irq_domain under live child domains and irq_data entries.

Either apple_pcie_driver needs a .remove callback to tear down the PCI root
bus via pci_host_common_remove() before devres runs, or the driver should
not be removable as a module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162734.3259=
6-1-lee@kernel.org?part=3D10
