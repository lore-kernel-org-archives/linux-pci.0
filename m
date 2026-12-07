Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651792;
	b=maCdo+J3wpGzkwLGNu8lp9wrIDa5AP/Hki4En1tWoGWMNSWwN+1cUO8HRVC0vF1mNIkK
	 Ys7yMRHJj0YqFMSnmLAWMftKPqy8MZ4/etmqrNPsiEq2NDsoqllTuMKCf6rqqpNepMyQm
	 sgNSmueLaM72n40UTOEfC24onhKtDuuMN/24ha4QwXKkeZ5D/ohgvYR/kQGJ893cY/wG7
	 0q7cNx9VlXMaAJHoZPqe37hESmKg1yzkmjct2uNIMuNYUw7yDD7kYFmCNoYZDtwk6fxw5
	 9LlHjIRdD/go0ioE2JEtA2/Jswe2k069INFZDqGQNeGiEuISyFGu6b4riFjNWLKmf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+HMnuiQYDmQDTP64jSGkR9kSbkQFs3NTwTF0z4sdG9o=;
	b=MsSNW6ICLL5UJnoUeE0KLfbyPi2esIpAwFy5Uq4wO+2mEG6RR6IHJ8G/LIHvF0pLwy79
	 zWxugRkAjBg9GXAg9VIkAljkMvpjcTQSc/tt5HbxiHBkqrTJ1ounqLxVtWalM75d+zQRp
	 ULOOSUvf1qgiL5t3mLuld7K0Gz3P9o0xGOvxlBhsrZaAKRZjWZR9icrx+rLWHiaSKBbbt
	 VT9U5bXpR1BEs+26wetU/ZxdaQeerH6Ui3nfRqYjdCOJiKjfdYrB9kBL3Vxgdb0AH/QO1
	 3YPBlx2ppjsz+d9pA8S2y8C8dSsh8TxjNI/qLUZV8lGAPn8w2Om66n+6PR3rUaPnaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D389Rh3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDE6606A324
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D389Rh3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24DE1F00936;
	Mon,  7 Dec 2026 13:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651791;
	bh=+HMnuiQYDmQDTP64jSGkR9kSbkQFs3NTwTF0z4sdG9o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D389Rh3aEQRU1/VFahEhHI0i6aDkwNaQlc3HPZP+49theILFlXRbDr0dGJB6GnstC
	 BzvY8BtZS6AIBvHDFRoGMFWtVdQjISLAqJrbsBw0PGfBDcHuSMqTMXXl7GqiEGATvE
	 RORkreiuUDO7+lRdRmTHBsQiBPt8pkKh0xtUOjRm7FsxKcgo7jS4oOyHrjCa2dIC43
	 OghYGa9DTAnUOiTM/BpKSVcVbTVk65qqxMyrQyBudiFinFHQcU8bdqFTbCL7SuWa20
	 gqbaLkYhVCRzTbr0O1Y98SMwemRE2DUR51W1YEFYLpmoBouiqHxAlDh5tNoo1ui0Vx
	 lNit2XJXXv0fw==
Message-ID: <sashiko-outbox-254183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] PCI: Lock devices for slot reset from a topology
 snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hongtao" <zhanghongtao35@huawei.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207125723.155345-4-zhanghongtao35@huawei.com>
References: <20260821021626.1874602-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-1-zhanghongtao35@huawei.com>
 <20261207125723.155345-4-zhanghongtao35@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:56:31 +0000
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
- [High] PCI: GFP_KERNEL allocation in pci_bus_lock_snapshot_add()
  during AER recovery
- [Low] PCI: inaccurate commit message on DPC callers and post-snapshot
  save/restore
--

commit d556eec4dc440b8b2b143761ae10a4d3010fb453
Author: Zhang Hongtao <zhanghongtao35@huawei.com>

PCI: Lock devices for slot reset from a topology snapshot

This commit converts pci_slot_reset() and pci_try_reset_slot() to lock and
unlock devices from a topology snapshot taken under pci_bus_sem, unifying
the snapshot helper with bus resets and removing the old __pci_bus_lock()
helpers.

> pci_reset_bridge() prefers a slot reset and only falls back to a bus
> reset when the bus has no slots or one cannot be reset, so AER and DPC
> recovery usually takes the slot path on systems whose devices have slots.

[ ... ]

> Nothing then uses __pci_bus_lock(), __pci_bus_unlock() and
> __pci_bus_trylock(), so they go away with their wrappers.  Devices added
> or removed after the snapshot are still reset without their state being
> saved and restored, and are still not excluded.

[Severity: Low]
Does DPC recovery actually go through pci_reset_bridge()?  DPC and EDR pass
dpc_reset_link() to pcie_do_recovery(), which clears
PCI_EXP_DPC_STATUS_TRIGGER and calls pci_bridge_wait_for_secondary_bus()
directly without calling pci_bus_error_reset() or pci_reset_bridge().

Also, pci_try_reset_slot() still walks live slot->bus->devices in
pci_slot_save_and_disable_locked() and pci_slot_restore_locked().  A device
added after the snapshot is therefore visited without device_lock held,
tripping device_lock_assert(), rather than being reset without save/restore.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 2843bf8ab8496..8abceb31255b5 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -5778,20 +5687,27 @@ static void pci_slot_restore_locked(struct pci_sl=
ot *slot)
> =20
>  static int pci_slot_reset(struct pci_slot *slot, bool probe)
>  {
> +	struct pci_bus_lock_context context;
>  	int rc;
> =20
> -	if (!slot || !pci_slot_resettable(slot))
> +	if (!slot)
>  		return -ENOTTY;
> =20
> -	if (!probe)
> -		pci_slot_lock(slot);
> +	rc =3D pci_reset_snapshot(slot->bus, slot, &context, probe);
> +	if (rc)
> +		return rc;

[Severity: High]
Can pci_reset_snapshot() deadlock in direct reclaim during AER recovery?

During PCIe AER recovery of a frozen link, pcie_do_recovery() notifies
subordinate drivers via report_frozen_detected() before resetting the link.
For an NVMe drive, nvme_error_detected() calls nvme_dev_disable(), quiescing
all I/O queues until nvme_slot_reset() runs after the reset.

pcie_do_recovery() then calls aer_root_reset() -> pci_bus_error_reset() ->
pci_reset_bridge() -> pci_slot_reset() -> pci_reset_snapshot() ->
pci_bus_lock_snapshot_walk() -> pci_bus_lock_snapshot_add(), which allocates
the snapshot array with GFP_KERNEL:

drivers/pci/pci.c:pci_bus_lock_snapshot_add() {
	...
		devs =3D kvmalloc_array(context->cap + PCI_BUS_LOCK_NR_DEV_STEP,
				      sizeof(*devs), GFP_KERNEL);
	...
}

Under memory pressure, GFP_KERNEL direct reclaim can issue writeback or swap
I/O to the quiesced storage device while holding pci_slot_mutex and
pci_bus_sem.  That I/O cannot complete until this recovery thread finishes
pci_slot_reset() and unquiesces the controller, wedging AER recovery.

Scoping the snapshot allocation with memalloc_noio_save() or using GFP_NOIO
would avoid reclaim I/O here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207125723.1553=
45-1-zhanghongtao35@huawei.com?part=3D3
