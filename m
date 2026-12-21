Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815963;
	b=H+wP12n6M+58VeqWIso5S58gpjPcUCUlMEeTTUYQqoK1wXW9wguMMK8cNL+aysBEHWBk
	 0YgGT+jgPmzsre4jRpXtB7m9JY/AFVUwwuBEPcWbtTi9U/fC6h6ICyuFBdiEGGoTd2JMb
	 Vic2PYR6cKWd0+X+KJMsDvqexsJQY60TS1Fvc+fn7uYGqGUpa4AUKBS8gT5fte/JXln4u
	 DejQRmqgfIUQsrAZ3LYBXtyx+TpRE8AZHPqC7c01NQBACbiIox8QLrKJLCbWco0Sp/1xF
	 Z8/57VKj0nuqnCJntA7ccqzWirAmdya46gbOf6tkQlliys5bHtREbAL62lbgVGF62bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MbnZvK6M5+POFjjlp5fM60TuRzeQwDO5wODcJwhPD8o=;
	b=z1McvEtsRdokkCbhjhHXS7J7eGS+JeUVl1DnhZuhFKaHWQQO64YiK1DLT/Kej4z2q874
	 7hfwnJYeqpCZhRgMhpzOGxHb46L8mP20zitY88M2OlZzIxv0BBR1+lWwJ7222GmpINwuD
	 RGEHXKyUVPFhjJiaVfbFrqmPSTJ23Gu98RaeRohxdu3wdkD+3iVVBqxq03oqgnZBiALwC
	 gRAUa+WWXhbJtqfsaLUtXXTP/o2V0EjHPKDzNm8P+eWzjv7/LG/BY6q4O4dEFg8W/lVD1
	 beb+iRs0TE06sYVLrhxHSgDGunRdBcPZ23IlTpW8IsW32MyIucFwEZl1WzwkDjQCS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfygemrM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C48606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 01:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfygemrM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34CD61F000D9;
	Mon, 21 Dec 2026 01:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815963;
	bh=MbnZvK6M5+POFjjlp5fM60TuRzeQwDO5wODcJwhPD8o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZfygemrMDja+Yb/eyU0oWjspY5ZdMsuizyZslVSNARH3LD449EhXfOeFCM0rDgk4d
	 Z4zHAB4Ie+F4cQ0F3VYZHcHecwa8xJ6mrUK0sRN2XkHMjTZG/WYIERzAAiVJmkXx2W
	 0J7OuI4KfBNbDneD3C29WoNpCyZRKVP1nRWqz5KxD+xV8I0dIPmMcBxrIEr7yKbufQ
	 v/mKQnRFySiP2qugnJwHirZ7ViLywWY1NvBUPr8SGOfQwnb8a5wix/NhGDRcEjmHD8
	 OJJjT7dYs//C0jztiBKuJyTfXKlcrc4SZzw42tP9QZy5Qct6mWMF5IpJHGJkdpjdZS
	 TNDiuY8qPxnOQ==
Message-ID: <sashiko-outbox-280799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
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
Date: Mon, 21 Dec 2026 01:19:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pci: pci_bus_reset_iommu_done() called before restoring bridges
  and VFs
- [High] pci: unlocked bus reset IOMMU hooks race with device
  removal/add
- [Medium] pci: reverse-order IOMMU done breaks SR-IOV PF-before-VF
  restore
- [Medium] pci: bus/slot IOMMU reset skips SR-IOV virtual child buses
--

commit 1deaae67fe0e1575487b84f921d4d11876362563
Author: Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>

PCI: Block IOMMU activity during slot and bus resets

This commit adds recursive helpers to call pci_dev_reset_iommu_prepare()
and pci_dev_reset_iommu_done() for all devices affected by
pci_try_reset_slot() and pci_try_reset_bus().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..f533623e98ad3 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5615,6 +5615,60 @@ static void pci_slot_restore_locked(struct pci_slo=
t *slot)
>  	}
>  }
> =20
> +static void pci_bus_reset_iommu_done(struct pci_bus *bus,
> +				     struct pci_slot *slot);
> +
> +static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
> +				       struct pci_slot *slot)
> +{
> +	struct pci_dev *dev;
> +	int rc;
> +
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (slot && dev->slot !=3D slot)
> +			continue;
> +
> +		rc =3D pci_dev_reset_iommu_prepare(dev);
> +		if (rc)
> +			goto err;

[Severity: High]
Can this race with concurrent device removal and cause a use-after-free on
dev->iommu_group?

pci_try_reset_slot() and pci_try_reset_bus() walk bus->devices without
holding pci_rescan_remove_lock or pci_bus_sem.  pci_slot_trylock() and
pci_bus_trylock() only take device_lock, which device_del() drops before
BUS_NOTIFY_REMOVED_DEVICE calls iommu_release_device() and before
pci_destroy_dev() unlinks dev->bus_list.

CPU0                                 CPU1
reset_subordinate_store()            pci_stop_and_remove_bus_device_locked()
  pci_try_reset_bus()                  pci_destroy_dev()
    pci_bus_reset_iommu_prepare()        device_del(&dev->dev)
      pci_dev_reset_iommu_prepare()        bus_notify(...REMOVED_DEVICE)
        group =3D dev->iommu_group             __iommu_group_remove_device()
                                               iommu_deinit_device(dev)
                                               iommu_group_put(group)
        guard(mutex)(&group->mutex)  <-- use-after-free

The unlocked walk also races with list_del(&dev->bus_list).  If a child is
removed while the reset sleeps between prepare and done,
group->recovery_cnt leaks permanently and causes future domain or PASID
attaches on sibling devices to fail with -EBUSY.  A concurrent hot-add
between prepare and done hits WARN_ON(gdev->reset_depth =3D=3D 0) in
pci_dev_reset_iommu_done().

Note that callers such as vmd_enable_domain() invoke pci_reset_bus() during
enumeration where pci_rescan_remove_lock may already be held, so adding
synchronization here needs care to avoid self-deadlock.

> +
> +		if (dev->subordinate) {
> +			rc =3D pci_bus_reset_iommu_prepare(dev->subordinate, NULL);
> +			if (rc) {
> +				pci_dev_reset_iommu_done(dev);
> +				goto err;
> +			}
> +		}
> +	}

[Severity: Medium]
Does this miss SR-IOV virtual functions placed on virtual child buses?

When VFs span onto another bus number, virtfn_add_bus() allocates a virtual
child bus via pci_add_new_bus(bus, NULL, busnr).  That bus is linked only
in bus->children with child->self =3D=3D NULL, so recursing solely through
dev->subordinate skips it in both pci_bus_reset_iommu_prepare() and
pci_bus_reset_iommu_done().

ATS-capable VFs on virtual child buses are left unblocked in the IOMMU
during the slot or bus reset, allowing ATS invalidation timeouts and racy
attaches.

> +
> +	return 0;
> +
> +err:
> +	list_for_each_entry_continue_reverse(dev, &bus->devices, bus_list) {
> +		if (slot && dev->slot !=3D slot)
> +			continue;
> +
> +		if (dev->subordinate)
> +			pci_bus_reset_iommu_done(dev->subordinate, NULL);
> +		pci_dev_reset_iommu_done(dev);
> +	}
> +	return rc;
> +}
> +
> +static void pci_bus_reset_iommu_done(struct pci_bus *bus, struct pci_slo=
t *slot)
> +{
> +	struct pci_dev *dev;
> +
> +	list_for_each_entry_reverse(dev, &bus->devices, bus_list) {
> +		if (slot && dev->slot !=3D slot)
> +			continue;
> +
> +		if (dev->subordinate)
> +			pci_bus_reset_iommu_done(dev->subordinate, NULL);
> +		pci_dev_reset_iommu_done(dev);
> +	}
> +}

[Severity: Medium]
Will walking bus->devices in reverse break SR-IOV PASID and PRI
re-enablement on VFs?

pci_iov_add_virtfn() appends VFs after their PF on bus->devices, so reverse
traversal in pci_bus_reset_iommu_done() and the err unwind restores VFs
before their PF.  On AMD-Vi, pci_dev_reset_iommu_prepare() clears
pf->pasid_enabled and pf->pri_enabled; re-attaching a VF first causes
pdev_enable_caps() -> pci_enable_pasid() and pci_enable_pri() to return
-EINVAL because the PF flags are still cleared, leaving PASID and PRI
permanently disabled on the VFs.

Enabling VF ATS before the PF also violates the hardware PF-before-VF
bringup order for the shared STU programmed in the PF PCI_ATS_CTRL
register.

[ ... ]

> @@ -5672,8 +5726,13 @@ static int pci_try_reset_slot(struct pci_slot *slo=
t)
> =20
>  	if (pci_slot_trylock(slot)) {
>  		pci_slot_save_and_disable_locked(slot);
> -		might_sleep();
> -		rc =3D pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
> +		rc =3D pci_bus_reset_iommu_prepare(slot->bus, slot);
> +		if (!rc) {
> +			might_sleep();
> +			rc =3D pci_reset_hotplug_slot(slot->hotplug,
> +						    PCI_RESET_DO_RESET);
> +			pci_bus_reset_iommu_done(slot->bus, slot);
> +		}
>  		pci_slot_restore_locked(slot);
>  		pci_slot_unlock(slot);
>  	} else
> @@ -5719,8 +5778,12 @@ static int pci_try_reset_bus(struct pci_bus *bus)
> =20
>  	if (pci_bus_trylock(bus)) {
>  		pci_bus_save_and_disable_locked(bus);
> -		might_sleep();
> -		rc =3D pci_bridge_secondary_bus_reset(bus->self);
> +		rc =3D pci_bus_reset_iommu_prepare(bus, NULL);
> +		if (!rc) {
> +			might_sleep();
> +			rc =3D pci_bridge_secondary_bus_reset(bus->self);
> +			pci_bus_reset_iommu_done(bus, NULL);
> +		}
>  		pci_bus_restore_locked(bus);
>  		pci_bus_unlock(bus);
>  	} else

[Severity: High]
Should pci_bus_reset_iommu_done() run after pci_slot_restore_locked() and
pci_bus_restore_locked() instead of before?

Right after the reset, downstream bridges have their bus numbers and
PCI_ACS_CTRL cleared, and SR-IOV PFs have PCI_SRIOV_CTRL_VFE cleared so VFs
do not exist in hardware until pci_restore_state() -> sriov_restore_state()
re-enables VFE and sleeps 100ms, and pci_bus_restore_locked() waits for
subordinate buses.

Calling pci_bus_reset_iommu_done() beforehand triggers immediate config
accesses and ATC invalidations on unreachable subordinate devices or
non-existent VFs (such as ATC invalidation timeouts in
arm_smmu_enable_ats(), corrupted dev_data->ats_qdep and -EINVAL from
pci_enable_pasid() on AMD-Vi).  Unblocking the IOMMU before the 100ms+
bridge and SR-IOV restore waits also re-opens the ATS invalidation timeout
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221010351.2458=
971-1-jiangtianfeng@linux.alibaba.com?part=3D1
