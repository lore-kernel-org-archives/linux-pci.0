Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324377;
	b=JlLyLAzdUuFJxCHyTFoYuzVIvuSNb5+Jtj+GHBVAQgdiNJAnltD3eI8vM3BSmLQZFvYN
	 wv8Jtg1MjA9FlIB4nfCGDmw7qCeqfouqU8zWLuLnfpvbTdkHcuQ1KeZR3TdgNLT0g7Jk9
	 OM5MyS725/PwleWdfuHl/GdzWUqmDU+WaC09m97vU5nntFaWEU3JSVy29Nh9Am8tX01Nl
	 oNUzfrmUb3+wtDoINvZ9mCK+TpRDpXju/BMK5wzLzRCProIeTesDR/mmJ/UiS+ck2HQd0
	 NtwHbBDKV/prbg1Ux4bwYMHH+Vi3+ooWiDOyHxYX//jcjiyDegSjCOrxgt77F+GF0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F/u2Q06FGakMDadKKVGXRvDbbX6ETEo+F05m1GyZhFo=;
	b=x8LroOMnK9DoKXqkiBDOiAHTN2zM563B74LTt16bXWHotYbLdPRn2C+2AdgnGdX2AOpZ
	 00awkfYl1O4QWB4vVAscsBGWeWYikWFOHvrBcags9B+Xw51eEVR8weUVEoqvBFVIvlSEJ
	 K403fO6gTDyH5PJ5OWeGyzMRm+RqUFwEfS8SdsBUSm/ugJC43U3dATqsnoIbrMdLPpRu8
	 Bul+PKSDIE6OGUorFZ42rE/1TpzNj51rocNpjzewFjpgmXgX7NmkVx5ouFsYgbbLXQrWp
	 QoEowwSvSe/Mxd6+RvkuRHDHJfUmUk2KjuBNP10xDy1gf2QXyZDwjOMlOlHdBQNf1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsssQIo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9407C606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQsssQIo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D661F01576;
	Tue, 15 Dec 2026 08:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324377;
	bh=F/u2Q06FGakMDadKKVGXRvDbbX6ETEo+F05m1GyZhFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SQsssQIofQcvgWUzCIZ+JYTVouKaH29b1OvnP9E60nNS4Gv1E7b9OJGSxja/1etZd
	 Ky2xkFqoGXAshyjHXToI7hxfGCt82zVxH2gc6qoFSTIyAUorNwU2cP4CN4e044Bw2J
	 rEQhsE6vLZDpZIYCbuWg5UNkHKqUBiOdPE/XOfL42KzD8j0PMHkebG7lP0+664dwZv
	 pfKxYxqdh0Eg3+bKGcyj7HUrF+vvZLRq7Kfil5Kq3WMqQFbKGFaEwPBZ566WDe4Uxn
	 6iEAqXCeS5KQy4hODtiMmrtnO8LzDAh4EUmV7lu/Wy8GOhxXyVV3aPYINfZ1b5UT5N
	 8DBij7a6jtmaQ==
Message-ID: <sashiko-outbox-270235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] power: sequencing: pcie-m2: Create auxiliary
 device for the M.2 BT interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261215-pci-m2-bt-rework-v3-3-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
 <20261215-pci-m2-bt-rework-v3-3-f4b4640f886c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 08:46:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] power: sequencing: pcie-m2: UAF of serdev->ctrl and serdev on
  UART removal
- [Medium] power: sequencing: pcie-m2: UAF race before get_device() on
  serdev add
- [Medium] power: sequencing: pcie-m2: missing device link breaks BT PM
  ordering
--

commit b383d129e0e9a8f7a61da51f6bc8d51987d9de4c
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface

This commit replaces the runtime devicetree changeset used to instantiate
M.2 Bluetooth devices with an auxiliary device parented to the pwrseq-pcie-=
m2
platform device, passing the allocated serdev through the auxiliary device
and holding a reference on serdev->dev.

> diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/se=
quencing/pwrseq-pcie-m2.c
> index 56c5d51293c10..43eab3582d535 100644
> --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c

[ ... ]

> @@ -210,82 +220,100 @@ static int pwrseq_pcie_m2_match(struct pwrseq_devi=
ce *pwrseq,

[ ... ]

> +static int pwrseq_pcie_m2_create_bt_aux(struct pwrseq_pcie_m2_ctx *ctx,
>  					struct pwrseq_pci_dev *pci_dev,
> -					struct device_node *parent,
>  					struct pci_dev *pdev)
>  {

[ ... ]

> +	bt->serdev =3D pci_dev->serdev;
> +	bt->pwrseq_target =3D "uart";
> +	bt->adev.id =3D ret;
> +	bt->adev.name =3D (const char *)id->driver_data;
> +	bt->adev.dev.parent =3D dev;
> +	bt->adev.dev.release =3D pwrseq_pcie_m2_bt_release;

[Severity: Medium]
Does parenting the auxiliary device to ctx->dev without a device link break
system suspend/resume ordering with the UART controller?

Previously, hci_qca and btnxpuart bound directly to serdev->dev, so the
parent-child hierarchy under the UART controller enforced PM ordering and
direct_complete propagation via dpm_wait_for_subordinate().

With async suspend/resume (such as on PCI-attached UARTs) or direct_complete
active, the UART controller can suspend before qca_suspend() or
nxp_serdev_suspend() finishes its in-band sleep handshake, or resume after
nxp_serdev_resume(), causing UART I/O failures.

Adding a device link from &bt->adev.dev to &bt->serdev->dev would preserve
the PM ordering.

[ ... ]

> @@ -333,17 +361,17 @@ static int pwrseq_pcie_m2_create_serdev_one(struct =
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
> +	if (ret)
> +		goto err_remove_serdev;

[Severity: Medium]
Can serdev_controller_remove() free pci_dev->serdev before
pwrseq_pcie_m2_create_bt_aux() takes its extra reference?

serdev_device_add() publishes pci_dev->serdev under &serdev_ctrl->dev with
refcount 1, and pwrseq_pcie_m2_create_bt_aux() then sleeps in kzalloc_obj()
and ida_alloc() before calling get_device(&bt->serdev->dev):

CPU0                                CPU1
pwrseq_pcie_m2_create_serdev_one()
  serdev_device_add(pci_dev->serdev)
                                    serdev_controller_remove(ctrl)
                                      serdev_remove_device()
                                        serdev_device_remove(serdev)
                                          device_unregister(&serdev->dev)
                                            kfree(serdev)
  pwrseq_pcie_m2_create_bt_aux()
    kzalloc_obj(*bt)
    ida_alloc(...)
    get_device(&bt->serdev->dev)  <-- use-after-free

This causes a use-after-free and 0-to-1 refcount resurrection on
pci_dev->serdev (or a double unregister at err_remove_serdev if allocation
fails).  Taking the reference before serdev_device_add() would close the
window.

[ ... ]

> @@ -374,16 +398,13 @@ static int pwrseq_pcie_m2_create_serdev_one(struct =
pwrseq_pcie_m2_ctx *ctx,
>  static void __pwrseq_pcie_m2_remove_serdev(struct pwrseq_pcie_m2_ctx *ct=
x,
>  					   struct pwrseq_pci_dev *pci_dev)
>  {
> -	if (pci_dev->serdev) {
> -		device_remove_of_node(&pci_dev->serdev->dev);
> -		serdev_device_remove(pci_dev->serdev);
> +	if (pci_dev->bt) {
> +		auxiliary_device_delete(&pci_dev->bt->adev);
> +		auxiliary_device_uninit(&pci_dev->bt->adev);
>  	}
> =20
> -	if (pci_dev->ocs) {
> -		of_changeset_revert(pci_dev->ocs);
> -		of_changeset_destroy(pci_dev->ocs);
> -		kfree(pci_dev->ocs);
> -	}
> +	if (pci_dev->serdev)
> +		serdev_device_remove(pci_dev->serdev);

[Severity: High]
Does independent UART controller removal still trigger a use-after-free on
both serdev->ctrl and pci_dev->serdev?

get_device(&bt->serdev->dev) pins serdev, not serdev->ctrl, because
serdev_device_alloc() takes no reference on &ctrl->dev.  On UART removal,
serdev_tty_port_unregister() unregisters serdev (dropping the parent
reference on ctrl) and calls serdev_controller_put(ctrl), freeing ctrl.

Because no driver is bound to serdev->dev, the Bluetooth auxiliary driver
stays bound with a dangling serdev->ctrl.  When auxiliary_device_delete()
later runs hci_uart_unregister_device(), serdev_device_write_flush() and
serdev_device_close() dereference freed ctrl and invoke freed ctrl->ops.

Then auxiliary_device_uninit() runs pwrseq_pcie_m2_bt_release() ->
put_device(&bt->serdev->dev), dropping the last reference and freeing
pci_dev->serdev.  The serdev_device_remove(pci_dev->serdev) right after
dereferences freed serdev, double-unregisters it, and writes to freed ctrl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pci-m2-bt-=
rework-v3-0-f4b4640f886c@oss.qualcomm.com?part=3D3
