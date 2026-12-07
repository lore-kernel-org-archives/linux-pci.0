Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649337;
	b=V0MNoX2h4ctMAbPwqdcS2G1B5PpS7v7JYr1rV0igIx3yoC1G9HwiQX41yxmyCXChKRzW
	 sS+MYHTf188t5ea9JjL22apgsmxz0lkzGfQ6WbXLvsIMdCpAR1Bcl4T5NceWTb+qBik/8
	 Q2oBkUtRSqrWBg5/SXq56BYPZaq+xQAItm1Hx9acsuDjFgLlXdTxPSka0nEVcAofDjxKj
	 z20DM4rGz3bvDZrxLuEieYTx8wW5OhROJjCmDZC6cjmvOf+5rSjtENXetAuyNCr3qGS+b
	 4PMz7jQYXA5kvZ7gZpqCjc/mUP1uHBvC70Vfn+gq8qS5AuSGebWbFfVD9+VQ6b30xOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SViMpwe/dqaYuKStIzm1FXJvzuLHztSTvvV+PWMqMgg=;
	b=l/nuB7GMfEoOmW0tDCF7/fxSuICh3mHWUorvtMbRZDW055TrKaGX1zqIx16MHcp7eyBA
	 g9MIAwcqOL9dM0iMmtd1Z0gYd/LUP1ZhuGHffEN3BaBNVok/53qRA6A/uAKdcch8PI7GZ
	 vVCYloSEotx0RGKzAmuVwudjV+CesVxWeRODhPPAaeBBdb36J4o6NysHM4gFWVi5GoTlY
	 L6w2F1Ix3Px2kMzsLsKeV1/sNflNmlgBR2+dFsNpk1TdlZ1kCmzvw9+ysDb2Ga7L4LDQ+
	 CO150Jqa7DsDEiqwmaQcdlA/JzszoRk/0xZWcSZ/YakOcOWVNJXboVDGc0ldqqmSMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9KNPDgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CE7606A324
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9KNPDgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DAD21F00936;
	Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649337;
	bh=SViMpwe/dqaYuKStIzm1FXJvzuLHztSTvvV+PWMqMgg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O9KNPDgTHdMuAStucz5AkoRELWUCggpj5gCoq1aBvfL7BW/QOqxGbrcB2It03QXiq
	 yzmKmPLhvip+Tw4lEQZfsvgW0bwF22ts3SWzaHuY6ktjqUyYLS4BSNZMV7W668QR9J
	 XTZK8jp1iNa4orbQ195OfYyf5xqV+LvKMgjpgDi+DEN62kQH3VS5tS+OfqM6N+SJoI
	 TfOGgZNfjege620bB9Rz4ffCyrkJPcFJKaDQVf7P8xRNCS73M7dXkpY53sInustGaS
	 VWOcEkchYmakCd45kCqSAJlZ11IEQNUwmZYP9hRksYDuv5ZBQaHbr8q5Gn43BIgxxU
	 SUofQVOxu7eYw==
Message-ID: <sashiko-outbox-254111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] PCI: Lock devices for bus reset from a topology
 snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hongtao" <zhanghongtao35@huawei.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207125723.155345-2-zhanghongtao35@huawei.com>
References: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-2-zhanghongtao35@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:15:37 +0000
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
- [High] pci: GFP_KERNEL alloc in pci_bus_lock_snapshot_add() can
  deadlock AER recovery
- [Low] pci: open-coded realloc in pci_bus_lock_snapshot_add() instead
  of kvrealloc()
--

commit e3ab22c8af68fa47aee81ec0703591846cee6812
Author: Zhang Hongtao <zhanghongtao35@huawei.com>

PCI: Lock devices for bus reset from a topology snapshot

This commit replaces the separate pci_bus_lock() and pci_bus_unlock()
walks in pci_bus_reset() with a topology snapshot collected under
pci_bus_sem so that every device locked for a bus reset is also unlocked.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..8bfee39022af1 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5508,6 +5508,150 @@ static int pci_bus_trylock(struct pci_bus *bus)
>  	return __pci_bus_trylock(bus, NULL);
>  }
> =20
[ ... ]
> +static int pci_bus_lock_snapshot_add(struct pci_bus_lock_context *contex=
t,
> +				     struct pci_dev *dev)
> +{
> +	if (context->nr_devs =3D=3D context->cap) {
> +		struct pci_dev **devs;
> +
> +		devs =3D kvmalloc_array(context->cap + PCI_BUS_LOCK_NR_DEV_STEP,
> +				      sizeof(*devs), GFP_KERNEL);

[Severity: High]
Can this GFP_KERNEL allocation deadlock PCIe AER recovery when a storage
controller is below the bus?

pcie_do_recovery() freezes subordinate drivers (for example,
nvme_error_detected() quiesces block I/O queues) before reaching
pci_bus_lock_snapshot_add() via reset_subordinates() -> aer_root_reset()
-> pci_bus_error_reset() -> pci_bus_reset() without memalloc_noio_save().

Under memory pressure, GFP_KERNEL direct reclaim can block waiting on
writeback or swap I/O targeting that frozen controller, deadlocking
recovery.  An -ENOMEM failure here also causes aer_root_reset() to
return PCI_ERS_RESULT_DISCONNECT and disconnect downstream devices.

Using GFP_NOIO under a memalloc_noio_save() scope would prevent both the
slab allocation and any vmalloc fallback from entering I/O reclaim.

> +		if (!devs)
> +			return -ENOMEM;
> +
> +		if (context->devs) {
> +			memcpy(devs, context->devs,
> +			       context->nr_devs * sizeof(*devs));
> +			kvfree(context->devs);
> +		}
> +		context->devs =3D devs;
> +		context->cap +=3D PCI_BUS_LOCK_NR_DEV_STEP;
> +	}

[Severity: Low]
Could this use kvrealloc() instead of open-coding the allocate, memcpy(),
and kvfree() sequence?  kvrealloc() handles a NULL initial pointer,
preserves existing entries, and avoids copying when the current slab
allocation already has room.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207125723.1553=
45-1-zhanghongtao35@huawei.com?part=3D1
