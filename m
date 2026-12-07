Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649281;
	b=tEk+OGfclwff4NedXppEisyI+s0S7MPvbBUDCigzj3xW0TmBRoCAtQX0RfPqFIT7w4QN
	 XG2hftPXBmh/JId1INikuVpGTzPyrNaqwtgY8Op2YVfZvhPSctx5B14OA71nshGJ5WCSq
	 Kcq/n7ZmrEX7aI1j3ApWfnGd7Dtj0wpq+gJpEHzAIkklwzsJSrncakbo2EXD7q0YZAGJ3
	 Nfh599MKlEMiQofkUIDCDq4AK3zCO2IOfvq1EBrvWt83gDrOYqQ+RB2ZohWEKtiGV6xR7
	 XJC8mwDxlgDZ4y7Bf04RTWx5GL5MW6BTwWUaSyE3m7lWjvFjsZG/Ierdxz+qyP4L3Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YbIzn8o8sdPDrdWm9lG8GN0H4Ef0UoaUCerWveMKJlk=;
	b=x8wz/8wUbYGuSSNl4FYqAb33nHoYKYtrYdSvNG3EftuJDAJsBaBqtp/i3tC6MAqxHlq5
	 RodB5xYkh35xInGjHLhlVTlZ36VyQ4WSi5Uf19twyCMhAf3upDo7Hj1hZBmkwdUnaFTRY
	 ask+IET//tljDJnj4TPXEGroILlnR6rocFuu1t5Rjp13vl9bYusbg2D4xI80VnapkIW83
	 RB7KIS36vwebT1/GbyOriX3/H9DevMXvV3MR9L9gy18dA5BiZvV0QzqCWoBU79tKaxmEi
	 Eib2umQ/ULvGuemHOUo+OHmAsTR2uTBiLQ6MWlKDmojC27/6XYxZ+6xROyJgoJ3MFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kShtR7UC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE4D606A68D;
	Mon,  7 Dec 2026 13:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kShtR7UC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA081F00A17;
	Mon,  7 Dec 2026 13:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649280;
	bh=YbIzn8o8sdPDrdWm9lG8GN0H4Ef0UoaUCerWveMKJlk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kShtR7UCY3fHRUJ+0d7dliZ5WhN9qT7B89ZwUJamgWBbIvdSFthjzFDoC77DC8ymR
	 pDYHHYFX5m0MTTbn7ldhXbPgMufZIQO1kFk81j9wzeCetcpMRKPRSjvjuKtoQysEcv
	 s0npIfEu0OLYPwJ/QjnvtnQeVeE41VrnkAliM2khV5MnCijQ8N4DI7hTrNwOe44I2A
	 ESxC7TQdvcivkzzfcH1y/XC43FqTDR7EhhKa9IJL92Dpxqki9PfGKbb7xXoKuac3p4
	 1nuYL11BOZ05z5knuvxb4pp06lsqWMoCbwmISecRHvLVnT0xGW4H015MIr//2xzr6t
	 iuoLXmSbi9Xnw==
Message-ID: <sashiko-outbox-254110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 05/14] PCI/TPH: Refactor pcie_tph_get_cpu_st & add
 requester variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-6-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-6-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:14:40 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI/TPH: pcie_tph_get_cpu_st_ext() ignores pci_tph_disabled
  (pci=3Dnotph)
- [Medium] PCI/TPH: bitfield data race between tph_max_type reads and
  tph_enabled writes
- [Low] PCI/TPH: duplicated req_type validation with magic literal 2 in
  tph.c
--

commit ee6c242c025ff6f4a4aa9c18ba07543fc1bdbeca
Author: Chengwen Feng <fengchengwen@huawei.com>

PCI/TPH: Refactor pcie_tph_get_cpu_st & add requester variant

This commit adds pcie_tph_get_cpu_st_ext() with an explicit requester
type parameter and turns pcie_tph_get_cpu_st() into a wrapper that passes
pdev->tph_max_type.

> diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
> index a5e0a92a18fad..c2ef795f45962 100644
> --- a/drivers/pci/tph.c
> +++ b/drivers/pci/tph.c

[ ... ]

> @@ -255,6 +257,10 @@ int pcie_tph_get_cpu_st(struct pci_dev *pdev, enum t=
ph_mem_type mem_type,
>  	u32 cpu_uid;
>  	int ret;
> =20
> +	if (req_type =3D=3D PCI_TPH_REQ_DISABLE || req_type =3D=3D 2 /* reserve=
d */ ||
> +		req_type > pdev->tph_max_type)
> +		return -EINVAL;
> +
>  	ret =3D acpi_get_cpu_uid(cpu, &cpu_uid);
>  	if (ret !=3D 0)
>  		return ret;

[Severity: Medium]
Should pcie_tph_get_cpu_st_ext() check pci_tph_disabled and return -EINVAL
when pci=3Dnotph is set?

pci_tph_init() populates pdev->tph_max_type without checking
pci_tph_disabled, while pcie_enable_tph_ext() checks it explicitly.
Before this change, that kept pdev->tph_req_type at PCI_TPH_REQ_DISABLE so
pcie_tph_get_cpu_st() always returned a zero tag under pci=3Dnotph.

Now both pcie_tph_get_cpu_st() and pcie_tph_get_cpu_st_ext() invoke
tph_invoke_dsm() and return active Steering Tags even when booted with
pci=3Dnotph to disable TPH system-wide.

[Severity: Low]
This isn't a bug, but this requester-type check duplicates the identical
condition and magic literal 2 from pcie_enable_tph_ext().  Extracting a
small helper that checks PCI_TPH_REQ_TPH_ONLY / PCI_TPH_REQ_EXT_TPH
against pdev->tph_max_type would avoid the duplication.

[ ... ]

> +int pcie_tph_get_cpu_st(struct pci_dev *pdev, enum tph_mem_type mem_type,
> +			unsigned int cpu, u16 *tag)
> +{
> +	return pcie_tph_get_cpu_st_ext(pdev, mem_type, pdev->tph_max_type,
> +				       cpu, tag);
> +}
>  EXPORT_SYMBOL(pcie_tph_get_cpu_st);

[Severity: Medium]
Can the lockless reads of pdev->tph_max_type here and in
pcie_tph_get_cpu_st_ext() race with updates to pdev->tph_enabled?

Both bitfields share the same u16 storage unit in struct pci_dev:

include/linux/pci.h:struct pci_dev {
    ...
	u16		tph_cap:13;	/* TPH capability offset */
	u16		tph_max_type:2; /* Negotiated max TPH requester type
					   between device and root port */
	u16		tph_enabled:1;	/* Whether TPH is enabled */
    ...
}

Callers such as mlx5_st_alloc_index() call pcie_tph_get_cpu_st() without
holding st->lock, while another thread can update pdev->tph_enabled via
pcie_disable_tph() (or pcie_enable_tph_ext()):

CPU0                              CPU1
mlx5_st_alloc_index()             mlx5_st_alloc_index()
  pcie_tph_get_cpu_st()             mutex_lock(&st->lock)
                                    pcie_tph_set_st_entry()
                                      pcie_disable_tph()
    read pdev->tph_max_type             pdev->tph_enabled =3D 0  <-- data r=
ace

Because both fields occupy the same u16, the unmarked read-modify-write to
tph_enabled races with the lockless read of tph_max_type, violating LKMM
and triggering KCSAN data-race reports.  Moving tph_enabled out of the
tph_cap / tph_max_type u16 bitfield would avoid the cross-field race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D5
