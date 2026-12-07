Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651803;
	b=iSNoygQQLhQ/cumAHY7/a6OvrV5gh7KnG4T/s9/RoDfDA/p/Fk6zWvw5sjw9x1G+P8f5
	 wg6CKe9vAC5TAreO1DNxwHgZ6XMCUHPHw5BW5mozP4GL1czUIg/Pn+dfkEznvmNoIWQiN
	 5HDGXh/1hJ65+DfVosIN978GtTyhsLdtWUzhlwSB0XVVW3qS3e4C7RnS6tTp5zE6zfOmW
	 /P2aZ3Z/nKed/T3nvm+2TSvnrQKlNXp+pCeJVqgM78ACs7ZZ3PBrapiJeH8hMF263j7F+
	 wazx7VgW8sKDKET5i8pRxOvORxJ80WFhLR/TV/YzyYUn7gJBjOM0uM8j4LAqxTQdYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5H7QTm49rKS308rXfyumHrq9FNJZ8zwBukFYC7psamA=;
	b=tdZ9AzzjJ8+sgkcNssPTHyv6AWHslT7ihEJtxyNiCiU6oGA1JVBMTCFbXdMym0gZlfUx
	 MFJ2jFtyT/0pWMhrn9AsRoAXrvAZcZzcSVUAVxyjiUJkGhpeT0eAX64u8fUml9l/CNvcz
	 cUwL5QmNDVdEx6dfgHytpGDXHq9LH5wJU/G1BU+a90l5wv9vBWW9tnUl/p99Q6/sYbCci
	 ZogY/sVSbyckMv7GMwNoY2eEgxSG2/Iq+YmF3PYFTUU+3uLWOpPTmKF+99840tr0+zWik
	 ubx+t6ffqDuN7Fx2G3p9sj/f6qhRHKfFcqLMfZU3oysbSpY0HeImcbZA0+sIENhGVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw9e4QJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1683606A326;
	Mon,  7 Dec 2026 13:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw9e4QJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67AFB1F00936;
	Mon,  7 Dec 2026 13:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651803;
	bh=5H7QTm49rKS308rXfyumHrq9FNJZ8zwBukFYC7psamA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jw9e4QJkcnNxws4N5kRxIMu86pKrEqDU4EKC+CyalTzA3NIpKcIbwgAH2LYQ1U5xA
	 egcbLojaCUnCd3UIccoXFxE5uRgavy96UHCv43Nf5xB99Muc8K7eU5n+m+F5qJpXUt
	 6ZQ7e2kSc7cpUHwqGdIDXNEegiZ1FgjkEhBt6sAxBLm0Pb5j2oyh5bvKHxy9CPlWjx
	 ceb4XpcZMVrQbGFuZS/KkZyWbQtFrQ1qX8FvtQvCQOKkGRemB7CDTneWQUMaChGpUn
	 awCFkcIAig1xCNzt2KOU44GPI6FWi+6oja3F4ueANS0m/WADWtNUjDzFsqyEvZhaSD
	 H58Qu8pBVYWzg==
Message-ID: <sashiko-outbox-254185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 07/14] PCI/TPH: Add pcie_tph_set_st_entries() batch
 ST entry programming helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-8-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-8-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:56:43 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI/TPH: pcie_tph_set_st_entries() repeats PCI_TPH_CAP reads
  per entry
- [Medium] PCI/TPH: pcie_tph_set_st_entries() drops PCIBIOS error codes
  to -EINVAL
- [Low] PCI/TPH: pcie_tph_set_st_entries() logs ST table for invalid
  table loc
- [Low] PCI/TPH: missing locking and context docs for
  pcie_tph_set_st_entries()
--

commit 776b2a74699b44047872e032f91ff9b56a463ffa
Author: Chengwen Feng <fengchengwen@huawei.com>

PCI/TPH: Add pcie_tph_set_st_entries() batch ST entry programming helper

This commit adds pcie_tph_set_st_entries() to write a contiguous range of
Steering Tag table entries while disabling and re-enabling TPH requests once
per batch, and turns pcie_tph_set_st_entry() into a wrapper around it.

> diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
> index c2ef795f45962..da5459a504780 100644
> --- a/drivers/pci/tph.c
> +++ b/drivers/pci/tph.c
> @@ -311,21 +311,24 @@ int pcie_tph_get_cpu_st(struct pci_dev *pdev, enum =
tph_mem_type mem_type,
>  EXPORT_SYMBOL(pcie_tph_get_cpu_st);
> =20
>  /**
> - * pcie_tph_set_st_entry() - Set Steering Tag in the ST table entry
> + * pcie_tph_set_st_entries - Batch set Steering Tag entries in the ST ta=
ble
>   * @pdev: PCI device
> - * @index: ST table entry index
> - * @tag: Steering Tag to be written
> + * @start: starting ST table index
> + * @count: number of contiguous entries to write
> + * @tags: array of u16 tag values to program
>   *
> - * Figure out the proper location of ST table, either in the MSI-X table=
 or
> - * in the TPH Extended Capability space, and write the Steering Tag into
> - * the ST entry pointed by index.
> + * Disables TPH request while programming @count contiguous Steering Tag
> + * entries starting at @start, then re-enables TPH request upon completi=
on.
> + * On any write failure, pcie_disable_tph() is called to disable TPH on
> + * the device and a negative error is returned.
>   *
> - * Return: 0 if success, otherwise negative value (-errno)
> + * Return: 0 on success, or negative errno on failure
>   */

[Severity: Low]
Should the kernel-doc for pcie_tph_set_st_entries() document its locking and
context requirements?

Because the disable, write loop, and re-enable sequence on PCI_TPH_CTRL is
unlocked, callers must serialize concurrent TPH operations on the same pdev.

When the ST table is in MSI-X space, pci_msix_write_tph_tag() also takes
msi_descs_lock (dev->msi.data->mutex), so this function may sleep and must =
be
called from process context.

[ ... ]

> @@ -344,30 +350,47 @@ int pcie_tph_set_st_entry(struct pci_dev *pdev, uns=
igned int index, u16 tag)
>  	set_ctrl_reg_req_en(pdev, PCI_TPH_REQ_DISABLE);
> =20
>  	loc =3D pcie_tph_get_st_table_loc(pdev);
> -
> -	switch (loc) {
> -	case PCI_TPH_LOC_MSIX:
> -		err =3D pci_msix_write_tph_tag(pdev, index, tag);
> -		break;
> -	case PCI_TPH_LOC_CAP:
> -		err =3D write_tag_to_st_table(pdev, index, tag);
> -		break;
> -	default:
> -		err =3D -EINVAL;
> -	}
> -
> -	if (err) {
> -		pcie_disable_tph(pdev);
> -		return err;
> +	for (i =3D 0; i < count; i++) {
> +		switch (loc) {
> +		case PCI_TPH_LOC_MSIX:
> +			err =3D pci_msix_write_tph_tag(pdev, start + i, tags[i]);
> +			break;
> +		case PCI_TPH_LOC_CAP:
> +			err =3D write_tag_to_st_table(pdev, start + i, tags[i]);
> +			break;
> +		default:
> +			err =3D -EINVAL;
> +		}

[Severity: Medium]
Does calling write_tag_to_st_table() inside the loop undermine the batch
performance goal for PCI_TPH_LOC_CAP devices?

On each iteration, write_tag_to_st_table() calls pcie_tph_get_st_table_size=
(),
which calls pcie_tph_get_st_table_loc() and reads PCI_TPH_CAP a second time.
That adds two redundant config reads per entry (each taking global pci_lock=
 on
architectures without CONFIG_PCI_LOCKLESS_CONFIG) while TPH remains disable=
d.

Checking loc and bounds only after disabling TPH also disables TPH and can
partially overwrite entries before failing on an invalid loc or out-of-range
batch.  Validating loc and reading st_table_size once before disabling TPH,=
 as
pci_restore_tph_state() does, would avoid both issues.

> +		if (err !=3D 0) {
> +			pci_err(pdev, "failed to set steering tag: %s table, index=3D%u, tags=
=3D%u, ret=3D%d\n",
> +				(loc =3D=3D PCI_TPH_LOC_MSIX) ? "MSI-X" : "ST",
> +				start + i, tags[i], err);

[Severity: Low]
Will this message misreport an invalid table location as "ST table"?

When pcie_tph_get_st_table_loc() returns PCI_TPH_LOC_NONE or a reserved val=
ue
(such as 0x600 on a link-down config read), the default branch sets err to
-EINVAL and the ternary logs "ST" even though loc is not PCI_TPH_LOC_CAP.

> +			pcie_disable_tph(pdev);
> +			return err > 0 ? -EINVAL : err;
> +		}

[Severity: Medium]
Can this drop specific PCI config-space write errors to -EINVAL?

write_tag_to_st_table() returns the raw positive PCIBIOS_* code from
pci_write_config_word() (for example PCIBIOS_DEVICE_NOT_FOUND on surprise
removal).  The pci_err() above logs that untranslated positive integer in
ret=3D%d, and the return statement then collapses it to -EINVAL.

Converting the error with pcibios_err_to_errno() in write_tag_to_st_table()
would preserve -ENODEV/-EIO/-EFAULT and keep the logged ret consistent with
the returned errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D7
