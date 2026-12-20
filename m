Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779135;
	b=U2ahkg1s8V9a8oOwACeUJDs0+EqJgvgmhhbCUBvoe62amL9tygzJL0/bWbYr8BpzxdT5
	 zz0abauVHisikbY9F/QwghrNMUS/jMFHYaC7whyLLmlmYUYNHbpa06uRJ/gGxxa5Sc0qx
	 691CF6hDYEdf2GBuse8ax7cj5RnabCRoVjVBURkHbK+vyJAJtwwjZJ8mfRZ9MDYp1AuBn
	 n927W0ELumj5h2VLdHoVTufkLdLpEpvb09+AqRvK6Ve6c9cycxXnhBET+sA6KQrocGh0q
	 ODCsEe0Xtuztn1j4QqRgpTViGV6n2Zkmk5pdntsEG6rlCQ96H0k8TvngJQWBDimjMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SFUx9v7c7FpJn+eBdG6HEsvR+6D/tNnyRu6A6xdOCVc=;
	b=L2fAjXkKuOD9UeyJ7RRSV9F314Io4f7eSnFTOzo1/R/XsePQdLUaetYHi2GZ9OD5nKoy
	 ahEqpEV37G2FZ5GO0cjc3WMV1PyMa6fOpEwg7QMGpwgibn9Ip3BWolr7Y0nTaO/lUAeYg
	 +5L0soDB163hubjPB8s88iVKumrZdUdYWNbQWftkZGP4mq+yUvz1RSxFbTxQ6QtYaVCsp
	 uio+pUIMGRmk2kUIYqb8xRJS7rw9jAun9eKkoJVIuFvtno71ce/7hp5tnqxmjk2+wPxz6
	 UMrxXArm2DeYn4gTeBWoxyNS5OhCzWNdzL+QGI89o2kmosvjn18l4y1mM/5C5rnJfLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1DKhRP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E27606A31A
	for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg1DKhRP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66701F000D9;
	Sun, 20 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779134;
	bh=SFUx9v7c7FpJn+eBdG6HEsvR+6D/tNnyRu6A6xdOCVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg1DKhRPEy28/XAQJATlbSxA68UsMDrcAtuA4XPQ9TC7h3TPwZ7al4cSJbJw/Zjql
	 ZwfuDQjPsZiadEWK3Kw6fXApZoW604HZ57wXdrKeyX1WEDHyQfCNi5dEcVmuN3/s28
	 mECT7Oy+UDBg4ScNbtQ0RNjSd1sj5Qj6e/zzjWQ9KwTH2FD72XE5FkbnY0MdJrlZ+t
	 5XOFfCTboRyQyMmk9zqboho2akh1pUh4OukHOSobZpm0TkF1W/XxO2gEXBWf2z5htk
	 bWw/nKbHq0W+FkoWxFqc4dyvi87CTyC4eJ0j0fDtu7c8oFNAArbQ567tCsMLYI6+51
	 l9DrjB/wCN4sw==
Message-ID: <sashiko-outbox-280476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] PCI: shpchp: Fix poll timer teardown and cleanup
 ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
References: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 15:05:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: shpchp: unconditional irq_lock in shpc_isr() shared-IRQ
  fast path
--

commit b496e33b88e5eb38d83f63cb56c814e4489b054c
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

PCI: shpchp: Fix poll timer teardown and cleanup ordering

This commit fixes poll timer teardown and slot cleanup ordering in shpchp
by snapshotting poll_mode, adding ctrl->irq_lock to serialize shpc_isr()
with teardown, and splitting cleanup_slots() into two passes.

Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hus=
t.edu.cn

> diff --git a/drivers/pci/hotplug/shpchp_hpc.c b/drivers/pci/hotplug/shpch=
p_hpc.c
> index 183bf43510a10..00c2183af5c31 100644
> --- a/drivers/pci/hotplug/shpchp_hpc.c
> +++ b/drivers/pci/hotplug/shpchp_hpc.c

[ ... ]

> @@ -750,16 +764,26 @@ static irqreturn_t shpc_isr(int irq, void *dev_id)
>  {
>  	struct controller *ctrl =3D (struct controller *)dev_id;
>  	u32 serr_int, slot_reg, intr_loc, intr_loc2;
> +	unsigned long flags;
>  	int hp_slot;
> =20
> +	spin_lock_irqsave(&ctrl->irq_lock, flags);
> +
> +	if (ctrl->irq_disabled) {
> +		spin_unlock_irqrestore(&ctrl->irq_lock, flags);
> +		return IRQ_NONE;
> +	}
> +
>  	/* Check to see if it was our interrupt */
>  	intr_loc =3D shpc_readl(ctrl, INTR_LOC);
> -	if (!intr_loc)
> +	if (!intr_loc) {
> +		spin_unlock_irqrestore(&ctrl->irq_lock, flags);
>  		return IRQ_NONE;
> +	}

[Severity: Medium]
Does taking ctrl->irq_lock unconditionally before reading INTR_LOC regress
the shared-IRQ fast path?

shpc_init() registers shpc_isr() with IRQF_SHARED and falls back to INTx
when MSI is unavailable.  Every unrelated interrupt on that shared line now
takes ctrl->irq_lock and dirties the struct controller cacheline holding
ctrl->creg and the surrounding read-mostly fields just to return IRQ_NONE.

During teardown, shpchp_release_ctlr() also holds ctrl->irq_lock across up
to 31 PCI MMIO read-modify-writes to SLOT_REG(i), which stalls unrelated
shared-INTx hardirq handlers on other CPUs spinning in shpc_isr() until the
loop finishes.

Since ctrl->creg stays mapped until after free_irq() and INTR_LOC is read-o=
nly
with no side effects, checking INTR_LOC locklessly first and only taking
ctrl->irq_lock (then checking ctrl->irq_disabled and re-reading INTR_LOC) w=
hen
non-zero avoids this overhead while preserving teardown serialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220145252.1231=
0-1-runyu.xiao@seu.edu.cn?part=3D1
