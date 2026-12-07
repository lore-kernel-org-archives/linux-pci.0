Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651525;
	b=UHuvyZH36qI3jQuj7eViZs9gQ4xYHH6ne7KU2B2KEDe3W8rPItEF9LFjG8kDxRT2N7Rd
	 H5qyBNBnk3pDd4bXUIDsQT51fn0g9N1FyPv9wiHtTdH2Mi7PYi9BJfHZMEVDbLL63eRuJ
	 dIg8jviA+q9pRhpyXS5TSeQN2b5KBK6KtPLawra/zaQ7iKK+wyy16KYLUtSt1xAcpsomW
	 +28145GdY1q/Mcal01H8iQD0XJpZKO6a79tqbSKukTFQD41GV3FUlJZutSOQT3fLzkn8N
	 n0D3JIb/ojJUe5tNtWA21sGZrN7iqvC8fBnPs8cSVVeLZXvOnDSUId7x8WJpQb9HDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=arM9h066j+2MwrhlhCu4vfBlTSgr+W5K9mYIKJJ5uig=;
	b=OOljnCZ/gHhSLaFEtZjzsydlyj26GAtzB/NY2E4krV69vB/O1AXyGRytZwkJ6fWeFT0W
	 ZCKKacnEmpB43y+QeBHmyZsPV7XCdPvLBh+TorxHSrx/itveHuydU4Ls43O/fDPVr2lGo
	 Fkdz18bTSf/Z172PLEVKjQGVwxtwSr0Xdx+jp+tplcPd1JFAsP0PMe3wpJZ8GwqA0jZR/
	 We/jZVH/CUjfsWV+SXNSYrecehONIh5MFzCGjYwbvJg/+xN/VsnXzmn8A3V/tvT92h0sS
	 RXGCLjXRn9jCdjkFR1RGQrk/Cy9zi3K6og7JvJ4YNfte39liZGM5TbtdwBuquLbH18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBePYsPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F50606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBePYsPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A481F00936;
	Mon,  7 Dec 2026 13:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651524;
	bh=arM9h066j+2MwrhlhCu4vfBlTSgr+W5K9mYIKJJ5uig=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZBePYsPwzLFr3I6IY51pqgVaPa6av7bR3r22+tEbcSibnJ8IZHvZaoDR9SGiRtJCl
	 pF+wPPqgO9XAdurre9huJFEmHr9C6SEaWebQtKMo9FrJcbIMtZFh9UgSH+R4kMcDgA
	 CnN2UdciX9bNfbqOG1lZ2O5zxK6OuPotkWC0LpZOy7oRZ04FMvg0GZdtsXzw/Z1ynO
	 tLky+YDWnbE4sclA12rWDgWc7l17u/IS1iWHYw9uiH70Omwix9ox6CRJv8+1b6MyTk
	 k+7EWL4ST6KdcpwmNHTFBgw7kXkE05mnNXe0lQQ5NUP8GGnybYEQ+NHCBFVqgLLG1L
	 lq4/xFD8F75Rg==
Message-ID: <sashiko-outbox-254178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] x86/PCI: Warn when BARs overlap ECAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207115504.1682865-6-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
 <20261207115504.1682865-6-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:52:04 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] x86/PCI: unlocked dev->resource[] reads in
  pcibios_bar_overlaps()
- [Medium] x86/PCI: pcibios_check_bar_overlaps() holds rescan lock
  across device_lock()
- [Low] x86/PCI: pcibios_check_bar_overlaps() omits range for unset BARs
- [Low] x86/PCI: pcibios_check_ecam_overlaps() drops 4GB-straddling ECAM
  on 32-bit
- [Low] x86/PCI: TOCTOU gap between ECAM snapshot and rescan lock
--

commit 5434b3f41a5db7dfaae6feb78096f9afbd3328d8
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Warn when BARs overlap ECAM

This commit adds a late_initcall that snapshots active ECAM ranges and
walks all PCI devices to warn if any standard, ROM, or SR-IOV VF BAR
overlaps an ECAM region.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index 115a1e5caa936..c693ccb9bc021 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -1028,6 +1028,99 @@ static bool pcibios_bar_overlaps(const struct reso=
urce *ecam)
>  	return false;
>  }

[Severity: Medium]
Does pcibios_bar_overlaps() above still read dev->resource[] without
locking?

While pcibios_check_bar_overlaps() below acquires pci_rescan_remove_lock
and device_lock(), pcibios_bar_overlaps() (added in commit "x86/PCI: Avoid
ECAM when allocating MMIO") walks for_each_pci_dev() while holding only
pci_mmcfg_lock.  During runtime ACPI host bridge hot-add,
acpi_pci_root_add() calls pci_mmconfig_insert() before taking
pci_rescan_remove_lock, so it can race with concurrent sysfs BAR resize or
PCIe hotplug reallocation:

CPU0                              CPU1
acpi_pci_root_add()               __resource_resize_store()
  ...                               device_lock(dev)
    pci_mmconfig_insert()           pci_do_resource_release_and_resize()
      mutex_lock(&pci_mmcfg_lock)     pci_release_resource()
      pcibios_bar_overlaps()
        reads dev->resource[i]  <-- skips transiently cleared BAR
      maps overlapping ECAM
                                      pci_dev_res_restore()
                                      pci_claim_resource()

This data race can expose torn resource fields or miss a BAR that is
temporarily released and restored on resize failure, causing
pci_mmconfig_insert() to map ECAM over an active BAR and corrupt config
space accesses.  Note that pcibios_bar_overlaps() cannot simply acquire
pci_rescan_remove_lock or device_lock() under pci_mmcfg_lock, because
pcibios_alloc_resource() takes pci_mmcfg_lock under those locks.

> =20
> +static void __init pcibios_check_bar_overlaps(const struct resource *eca=
m,
> +					      int n)
> +{
> +	struct pci_dev *dev =3D NULL;
> +	int i, j;
> +
> +	/*
> +	 * PCIe hotplug reallocates resources under pci_rescan_remove_lock
> +	 * without taking device_lock() for every BAR write.
> +	 */
> +	pci_lock_rescan_remove();
> +	for_each_pci_dev(dev) {
> +		device_lock(&dev->dev);

[Severity: Medium]
Can holding pci_rescan_remove_lock across device_lock() stall boot when
built-in PCI drivers probe asynchronously?

pcibios_check_ecam_overlaps() runs at late_initcall before
async_synchronize_full(), while built-in PROBE_PREFER_ASYNCHRONOUS drivers
such as nvme_probe() still hold device_lock() across controller
initialization and namespace scanning.  Blocking PID 1 on device_lock()
while holding pci_rescan_remove_lock serializes concurrent async PCI bus
discovery (such as hv_pci_probe() -> create_root_hv_pci_bus()) behind the
slowest in-flight endpoint probe and delays late_initcall_sync and the
rest of kernel_init_freeable().

[ ... ]

> +				pci_warn(dev, "resource %d %pR overlaps ECAM %pR; configuration spac=
e access may be corrupted\n",
> +					 i, res, &ecam[j]);

[Severity: Low]
Will %pR omit the overlapping address range for BARs that still have
IORESOURCE_UNSET set?

pcibios_bar_valid() explicitly keeps linked BARs and unlinked
IORESOURCE_PCI_FIXED BARs whose pci_claim_resource() failed, both of which
can still carry IORESOURCE_UNSET.  In lib/vsprintf.c:resource_string(),
%pR prints only the size instead of start-end whenever IORESOURCE_UNSET is
set, so the warning drops the conflicting address range for those cases.
Formatting a local copy of *res with IORESOURCE_UNSET cleared would
preserve the range in the warning.

[ ... ]

> +	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
> +		if (!pcibios_ecam_range(cfg, &start, &end))
> +			continue;
> +		if ((u64)(resource_size_t)start !=3D start ||
> +		    (u64)(resource_size_t)end !=3D end)
> +			continue;

[Severity: Low]
Does checking end against resource_size_t drop a 4GB-straddling ECAM
region on 32-bit non-PAE kernels?

acpi_mcfg_valid_entry() only checks cfg->address < 0xFFFFFFFF, so on
32-bit builds without CONFIG_PHYS_ADDR_T_64BIT, an MCFG entry starting
below 4GB whose end_bus extends past 4GB can stay on pci_mmcfg_list.
Skipping the entire entry when end exceeds 32 bits misses warnings for
32-bit BARs overlapping [start, 0xffffffff], even though
pcibios_ecam_in_range() still treats that range as ECAM in u64.  Clamping
end to (resource_size_t)-1 when start fits in resource_size_t would still
catch those overlaps.

[ ... ]

> +	mutex_unlock(&pci_mmcfg_lock);
> +
> +	if (i)
> +		pcibios_check_bar_overlaps(ecam, i);

[Severity: Low]
Can releasing pci_mmcfg_lock before acquiring pci_rescan_remove_lock cause
a false-positive overlap warning?

By late_initcall, kacpi_hotplug_wq and pciehp are already active, so an
ECAM region can be torn down and its address range reassigned in the gap:

CPU0                               CPU1
pcibios_check_ecam_overlaps()
  mutex_lock(&pci_mmcfg_lock)
  snapshot ecam[]
  mutex_unlock(&pci_mmcfg_lock)
                                   acpi_pci_root_create() (fails)
                                     teardown_mcfg_map()
                                       pci_mmconfig_delete()
                                   pciehp rescan
                                     pci_lock_rescan_remove()
                                     pcibios_alloc_resource()
                                       assigns BAR in freed ECAM range
                                     pci_unlock_rescan_remove()
  pcibios_check_bar_overlaps()
    pci_lock_rescan_remove()
    pci_warn()  <-- false positive against stale ecam[]

Taking pci_lock_rescan_remove() before mutex_lock(&pci_mmcfg_lock) and
holding it through the device walk closes this gap while preserving the
existing pci_rescan_remove_lock -> pci_mmcfg_lock lock order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115504.1682=
865-1-hsyysy@163.com?part=3D5
