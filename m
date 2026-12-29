Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543475;
	b=vN5r1VDe/uNvYQH6YzlY0sr7vQCmok4hXhfenUfpMfhr5jAZK+bLAWwd9Z3iw+vwGLY1
	 0YjVk94zoCbHxf+OEFPdZ6jE6Er50dobGOBMIxIQdfOH1yupX9AUEkEnDLuRCgIR3/M45
	 sYjdeqsCgF7De69fiBdKh9TWidV4HfP03iQJ7RyzFbRx/fhDFq/JPlMJRu68Cf15XDLHt
	 9B2Z5VYxCsqqL5wpa843b4hhCHUpTzKGd9FnfQBA5A9i2m/Y/nM7QNGJr+NpS2Pq7GySx
	 3QHSSO8SdRJS+p6DpwqupZDWpg0SSBpwTkQuMOqvLmVpwEh62epjYVIVGEJ/hqcfN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=oEWiXjVLSHMSAGeBXr1Mx9n0G4/uCjjF3wjPlD/QeTI=;
	b=zDzUYLAiA4wd9o/lQoJx1MqQpnc9ZlmgE/PDnMLG1ZugpZTy6Ke7aaDf9uB/JLhD+uAJ
	 cXm7UXVZl6RwR/YUpG/JfwcU/cZ6szbahx7OXvFf1NWvNYClItC3/dvswV0F6i04mItZk
	 +Ym9seNnkg/IxCVQ+rjojTWTgdr6zfjZklSGTYhAWuA+uxM45jHVEqx6bg42iHF94nOjR
	 NZ2SNr8NFAnzvT87brtAtrLxVIqfFYXRg+RIO8aL1vxshXitWdzNjc+rmoCJJXLHLf18t
	 JfCbn9vE9lWc5gOd0+aWHTGJ22BdmOcOzwI3h5D+lu0WFXOsBjv1JEVkGdA3cNKRQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dl35ZAiE;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4B0606A695;
	Tue, 29 Dec 2026 11:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4B0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dl35ZAiE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798543471; x=1830079471;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=oEWiXjVLSHMSAGeBXr1Mx9n0G4/uCjjF3wjPlD/QeTI=;
  b=Dl35ZAiEOJM39+UmJaipIzBJZQ8Y58xSYwcmslGrtlm61L3BXLxqK81+
   aa6RBNbMACMr6eI6ctkFyaIcoHF+8f+FDYU2dwufevVFSFPT2KbNBGv+A
   3g/cZmNB1+w2mM5jlrzA8BnKWfIbvz2FFCO6beLHEEd9fPE4qvl4yXLJQ
   EMMej6kQCTePMj9Sr64ytFpz5iOgYOAqXaxDLdsk4FPGnDXnx0ATLTdd5
   uIf8Zk66FsADQ2lyQoeG/rIYFmrSaFzHhu4bfOHI+fgpDDYEbYFFh8i3m
   xqVIGMPuEMGiNO4UcXYnpn/3BJWYrsyooLBF/Phhota4ZCrnGvhkl7CgJ
   A==;
X-CSE-ConnectionGUID: udidEuxbRPSdCTKgdCTXvQ==
X-CSE-MsgGUID: 4Qxdtb1FT7eaFAkmPvhiuw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7345381"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7345381"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:24:30 -0800
X-CSE-ConnectionGUID: ZMdKeqENRM6ZUE0KUPRHCg==
X-CSE-MsgGUID: PS9Xe0tVSMm98mYC1pdEEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="21138596"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:24:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 29 Dec 2026 13:24:23 +0200 (EET)
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
cc: bhelgaas@google.com, linux-pci@vger.kernel.org, tj@kernel.org, 
    Lukas Wunner <lukas@wunner.de>, krishna.chundru@oss.qualcomm.com, 
    rathodpriyank@google.com, LKML <linux-kernel@vger.kernel.org>, 
    stable@vger.kernel.org
Subject: Re: [PATCH v2] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
In-Reply-To: <20261224062223.1727139-1-huanggaobin23@semi.ac.cn>
Message-ID: <6582d93e-f3e7-6b7d-1470-6197177c3de3@linux.intel.com>
References: <20261224062223.1727139-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-97573442-1798543463=:1145"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-97573442-1798543463=:1145
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Thu, 24 Dec 2026, Gaobin Huang wrote:

> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store().
>=20
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
>=20
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
>=20
>   1. The child remove_store() calls device_remove_file_self(),
>      allowing device_del() on the child to proceed without waiting,
>      and then blocks on pci_lock_rescan_remove().
>   2. The ancestor removal holds pci_rescan_remove_lock, recursively
>      runs pci_remove_bus_device() -> pci_destroy_dev() on the child,
>      and drops the last reference via put_device(), freeing the child
>      struct pci_dev synchronously.
>   3. The child remove_store() acquires pci_rescan_remove_lock and
>      passes the freed struct pci_dev to pci_stop_and_remove_bus_device():
>=20
> =09BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x1c/0xd0
> =09Read of size 8 at addr ffff88810530e018
> =09Call Trace:
> =09 pci_stop_bus_device+0x1c/0xd0
> =09 pci_stop_and_remove_bus_device+0x35/0x70
> =09 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> =09 remove_store+0xf9/0x110
> =09Freed by task 117:
> =09 kfree+0x179/0x530
> =09 device_release+0x81/0x140
> =09 put_device+0x24/0x30
> =09 pci_remove_bus_device+0x1c1/0x1e0
> =09 pci_remove_bus_device+0x64/0x1e0
> =09 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> =09 remove_store+0xf9/0x110
>=20
> Take a pci_dev reference before calling device_remove_file_self() and
> release it after pci_stop_and_remove_bus_device_locked() returns,
> keeping the struct pci_dev (and its pci_bus reference) alive until
> removal finishes.
>=20
> Also return early in pci_stop_and_remove_bus_device() if
> PCI_DEV_REMOVED is already set so a racing caller that loses the
> pci_rescan_remove_lock does not issue spurious config-space accesses
> in pci_stop_dev() -> pci_pme_active() against an already-removed
> device.
>=20
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of devic=
e_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
> Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Changes since v1 [1]:
> - Scoped pdev to the if (val) block in remove_store() and switched to
>   __free(pci_dev_put) (Ilpo J=C3=A4rvinen).
> - Trimmed the quoted diff lines and redundant pci_dev_get()/pci_dev_put()
>   mentions from the commit message (Ilpo J=C3=A4rvinen).
> - Added Priyank Rathod's Reviewed-by tag.
>=20
> [1] https://lore.kernel.org/linux-pci/20261221102306.85428-1-huanggaobin2=
3@semi.ac.cn/
>=20
> Tooling note:
> Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
> assistant helped draft the initial analysis, patch, and changelog;
> I reviewed all code changes and verified the fix under KASAN+LOCKDEP
> in KVM.
>=20
>  drivers/pci/pci-sysfs.c | 9 +++++++--
>  drivers/pci/pci.h       | 5 +++++
>  drivers/pci/remove.c    | 2 ++
>  3 files changed, 14 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
> index 1f21856aa..eecfcd334 100644
> --- a/drivers/pci/pci-sysfs.c
> +++ b/drivers/pci/pci-sysfs.c
> @@ -520,8 +520,13 @@ static ssize_t remove_store(struct device *dev, stru=
ct device_attribute *attr,
>  =09if (kstrtoul(buf, 0, &val) < 0)
>  =09=09return -EINVAL;
> =20
> -=09if (val && device_remove_file_self(dev, attr))
> -=09=09pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
> +=09if (val) {
> +=09=09struct pci_dev *pdev __free(pci_dev_put) =3D
> +=09=09=09pci_dev_get(to_pci_dev(dev));
> +
> +=09=09if (device_remove_file_self(dev, attr))
> +=09=09=09pci_stop_and_remove_bus_device_locked(pdev);
> +=09}
>  =09return count;
>  }
>  static DEVICE_ATTR_IGNORE_LOCKDEP(remove, 0220, NULL,
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddd..71f9eaa31 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -840,6 +840,11 @@ static inline bool pci_dev_test_and_set_removed(stru=
ct pci_dev *dev)
>  =09return test_and_set_bit(PCI_DEV_REMOVED, &dev->priv_flags);
>  }
> =20
> +static inline bool pci_dev_is_removed(const struct pci_dev *dev)
> +{
> +=09return test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
> +}
> +
>  static inline void pci_dev_allow_binding(struct pci_dev *dev)
>  {
>  =09set_bit(PCI_DEV_ALLOW_BINDING, &dev->priv_flags);
> diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
> index e711ac1d4..e61dee324 100644
> --- a/drivers/pci/remove.c
> +++ b/drivers/pci/remove.c
> @@ -126,6 +126,8 @@ static void pci_remove_bus_device(struct pci_dev *dev=
)
>  void pci_stop_and_remove_bus_device(struct pci_dev *dev)
>  {
>  =09lockdep_assert_held(&pci_rescan_remove_lock);
> +=09if (pci_dev_is_removed(dev))
> +=09=09return;
>  =09pci_stop_bus_device(dev);
>  =09pci_remove_bus_device(dev);
>  }

Thanks for the update,

Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

--=20
 i.

--8323328-97573442-1798543463=:1145--
