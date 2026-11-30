Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042201;
	b=beHpr9bGVhBg45b0eAOuiWU6x1sUTYGLV678caNHtpYEUYWcqNZTvmhKVae1TTIY6/Lu
	 gZl9BIdVf/FOgtd0IIvCuhi/QTKkLF8gUnxB6lMrQOTnipcdm4w3NJ6NTOy24ZXa+Ol2T
	 8zXMIGGqpalIeQSZ+O5pPQ+s+u2CXeucPY7FBlElRnXzZGVMPRv3Od0TkdeibRG7g+lFb
	 8v0nieqpJFniFPMq/PMuCnHjNOciCKfzSjzw/u5E05thqUfxhviGtd8l82PJopc4hPd4O
	 my06HQq4SLjx3ex/fxr+sl5bzfk6CMSEAwbzKxV7AtyqMhTs5l+y+UyIVI1DN1q0o1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XFjQc2sGupHePI3SbWU8ALImHVW5OcoImD6lPW4wQbM=;
	b=1cgta2FNVxIleJBpRRveHM3pP3TF1dVL04Zc6tqwQ9yNSmqWwlCK97THdT9UDqNe1RZE
	 4QZFHGNGqF8mgbf6q/QDgm6AteEOLJfTB8occSOhc8zPkBorn1h99a5YvS3oMKn7He7dD
	 2EY45GS2nhjz+FKRTQDchB/De01tNGTUp8R57ayhBfwgB+ZP3PA/ZjlvLNA2H5kYMmBxP
	 oNUNY2p7noL92d1i+MElX7YBR3minuy0xOLmQVlThXQk4Xd37x4LhEs8ADv5Pj9lniAjj
	 JXs/rLbo6EQEQlr7fbzF7rY6Y+Uz/LhFYVvphzp2EKlalT4UaBUue2f7qggdI/xfExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keawwjGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E8C606A31C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 12:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keawwjGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F871F00896;
	Mon, 30 Nov 2026 12:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042201;
	bh=XFjQc2sGupHePI3SbWU8ALImHVW5OcoImD6lPW4wQbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=keawwjGGQvR0pAXlz0iwFQ745u5JQkq5Mwe7+XZECr0dFPtukM9f9v6S8oFpIwAPU
	 /Vll6m7k66eQu3T8VDI+YnfcC5Ecy5QJvDY5EDDe6kVjSHm3jerunvjzB2AL07a9Nt
	 gBihKpC3Qx5jiQ3iqTzGkpPZRv94jLI6VQeZJArQCntKFP7G8JW1D1lXY5zSJI1cYl
	 Igmj0UJWLs6xC7t9NvGbk6RsiEHi93p+UjMOQxVi9mrvO4dUBGqMykfWrCbRNBNffM
	 VnzF1vXXeZcdGWSlAtUxDJONF3UDOcq0UQ3EeHhBCP+3GPDDqrwYZvMAGSdiRTlDT1
	 P5AXmheT0zFDg==
Message-ID: <sashiko-outbox-241071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] power: sequencing: pcie-m2: Create auxiliary
 device for the M.2 BT interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-pci-m2-bt-rework-v2-3-922fcad88987@oss.qualcomm.com>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
 <20261130-pci-m2-bt-rework-v2-3-922fcad88987@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:36:40 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] Bluetooth: hci_qca: NULL dereference in qca_dmp_hdr() for
  auxdev BT
- [High] Bluetooth: missing PM and coredump callbacks on M.2 BT aux
  drivers
--

commit 3ab5a82ac78c3700161daeb1af994b0a9fc5fbdf
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface

This commit replaces runtime OF node creation for PCIe M.2 Bluetooth
interfaces with an auxiliary device carrying the serdev transport and
power sequencing target.

> diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/se=
quencing/pwrseq-pcie-m2.c
> index 56c5d51293c10..3ff21fa33e3e5 100644
> --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
[ ... ]
> +static int pwrseq_pcie_m2_create_bt_aux(struct pwrseq_pcie_m2_ctx *ctx,
>  					struct pwrseq_pci_dev *pci_dev,
> -					struct device_node *parent,
>  					struct pci_dev *pdev)
>  {
>  	const struct pci_device_id *id;
>  	struct device *dev =3D ctx->dev;
> -	const char *compatible;
> -	struct device_node *np;
> +	struct pcie_m2_bt_auxdev *bt;
>  	int ret;
> =20
>  	id =3D pci_match_id(pwrseq_m2_pci_ids, pdev);
>  	if (WARN_ON_ONCE(!id)) /* Shouldn't happen */
>  		return -ENODEV;
> =20
> -	compatible =3D (const char *)id->driver_data;
> -
> -	pci_dev->ocs =3D kzalloc_obj(*pci_dev->ocs);
> -	if (!pci_dev->ocs)
> +	bt =3D kzalloc_obj(*bt);
> +	if (!bt)
>  		return -ENOMEM;
> =20
> -	of_changeset_init(pci_dev->ocs);
> +	ret =3D ida_alloc(&pwrseq_pcie_m2_bt_ida, GFP_KERNEL);
> +	if (ret < 0)
> +		goto err_free_bt;
> =20
> -	np =3D of_changeset_create_node(pci_dev->ocs, parent, "bluetooth");
> -	if (!np) {
> -		dev_err(dev, "Failed to create bluetooth node\n");
> -		ret =3D -ENODEV;
> -		goto err_destroy_changeset;
> -	}
> +	bt->serdev =3D pci_dev->serdev;
> +	bt->pwrseq_target =3D "uart";
> +	bt->adev.id =3D ret;
> +	bt->adev.name =3D (const char *)id->driver_data;
> +	bt->adev.dev.parent =3D dev;
> +	bt->adev.dev.release =3D pwrseq_pcie_m2_bt_release;
> =20
> -	ret =3D of_changeset_add_prop_string(pci_dev->ocs, np, "compatible", co=
mpatible);
> -	if (ret) {
> -		dev_err(dev, "Failed to add bluetooth compatible: %d\n", ret);
> -		goto err_destroy_changeset;
> -	}
> +	ret =3D auxiliary_device_init(&bt->adev);
> +	if (ret)
> +		goto err_free_ida;
> =20
> -	ret =3D of_changeset_apply(pci_dev->ocs);
> +	ret =3D auxiliary_device_add(&bt->adev);

[Severity: High]
Does moving driver binding from pci_dev->serdev->dev to bt->adev drop
the system PM and device coredump callbacks for Qualcomm and NXP M.2
Bluetooth controllers?

Previously, qca_serdev_driver (.pm =3D &qca_pm_ops, .coredump =3D
hciqca_coredump) or nxp_serdev_driver (.pm =3D &nxp_pm_ops, .coredump =3D
nxp_serdev_coredump) bound directly to pci_dev->serdev->dev.  With this
change, pci_dev->serdev->dev stays unbound and the device binds to
qca_bt_aux_driver or nxp_bt_aux_driver instead, neither of which sets
.driver.pm or .driver.coredump (and qca_suspend(), qca_resume(), and
hciqca_coredump() also expect a struct serdev_device).  As a regression,
system suspend/resume and sysfs coredump callbacks no longer run for
these controllers.

[ ... ]
> @@ -333,17 +351,17 @@ static int pwrseq_pcie_m2_create_serdev_one(struct =
pwrseq_pcie_m2_ctx *ctx,
>  		goto err_free_pci_dev;
>  	}
> =20
> -	ret =3D pwrseq_pcie_m2_create_bt_node(ctx, pci_dev, serdev_parent, pdev=
);
> -	if (ret)
> -		goto err_free_serdev;
> -
>  	ret =3D serdev_device_add(pci_dev->serdev);
>  	if (ret) {
>  		dev_err(dev, "Failed to add serdev for PCI device (%s): %d\n",
>  			pci_name(pdev), ret);
> -		goto err_free_dt_node;
> +		goto err_free_serdev;
>  	}
> =20
> +	ret =3D pwrseq_pcie_m2_create_bt_aux(ctx, pci_dev, pdev);

[Severity: High]
Can registering pci_dev->serdev without a bound serdev driver cause a
NULL pointer dereference in qca_dmp_hdr() during firmware crash dumps?

Without an OF node on pci_dev->serdev->dev, no serdev_device_driver binds
to it, leaving pci_dev->serdev->dev.driver NULL when qca_bt_aux_probe()
stores serdev in qcadev->serdev_hu.serdev.  When a controller memory dump
is collected, qca_dmp_hdr() dereferences hu->serdev->dev.driver:

drivers/bluetooth/hci_qca.c:qca_dmp_hdr() {
	...
	snprintf(buf, sizeof(buf), "Driver: %s\n",
		 hu->serdev ? hu->serdev->dev.driver->name : "hci_ldisc_qca");
	...
}

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-pci-m2-bt-=
rework-v2-0-922fcad88987@oss.qualcomm.com?part=3D3
