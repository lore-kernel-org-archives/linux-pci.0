Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650586;
	b=s8pHyiaX9FL7cHuNFU7iP6w7jUfsPtMnGMD7Cw9oSiIrI9TJO6ECOcK+78KNauKu9wOr
	 eV4Yd+3AHJmBwElaRRRCNmi2JCbrXWHFMUWwT7gQ/Aqi0X2mkcBq55Jg3DX5ogtdMxCaz
	 ZyxgS3p7Oa5H846a0IqK98Ks+k8a+xri2+G2gXZO24PMXAVuGbcePv+wGZtQp0aj1Cher
	 spz/BctP1fM6Xwov4IGUEUFQYI4qoT+to5b4Yrr/pdgQk02YZ+OVxjAux5cQhQfHfVO72
	 WyWgrwovTkESRkv+9WICi0nlT1FY+BEucP2MQt3ouJ5SXcDFHseVUDzONraxqKor8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h5ZTCLNt4GeKCgHXweBh12OUgu4muvR/GcdO3MRsaKU=;
	b=snuPJRq8Jm5GQFfjh20d3floyp+gFrCesOnaV6dJAM3yAFYsCXea8AfqlN1VQl9VuIO1
	 ZKqwI4vGDlNYfZCkUTJHQcsu5kVigO4OuvM2gYwJOjL7fA+yPRthJE0441Ftgf4vP8r2f
	 ZUsPmVQkylUXH6uXk0mV6LZuTR0QEDCXL/+fMA4ZniCJu+ZOMa4ab2uKHC1REk5f8YGJA
	 Iu/P5aEol2teW9PIBtIgO6Lk1+I/LrHeU/jl4wIH9eenMp15Pm8WkVvvCE0L5xlpqZkIn
	 xkIw6PxCNjRPx6I0GH7r7ey2pwINi1bixP+wGhBQRXNmq3b+7229MSpgPngIhCNbE1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxvOQlQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6067606A31F;
	Mon,  7 Dec 2026 13:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxvOQlQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9658C1F00936;
	Mon,  7 Dec 2026 13:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650586;
	bh=h5ZTCLNt4GeKCgHXweBh12OUgu4muvR/GcdO3MRsaKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxvOQlQYtuCi6tgZR6gqyOeqjLyNwTzx6jy7EphmTGguROnaO6nHIpUe8cDfi7F7z
	 wrEosU98lVZQkZO54Jbv6ZnNSDWV0mpScIl73NO5lZYQst0KiJ9GRKzSIKshB7+RAU
	 +2f+TRtkpb8zyZpQE0ea9QvYYXJKzOvPj77opp7k5Vhei+D5ao0RROUX1Q75wE6cB2
	 riKfMDzPoA7pOH/uHzB92EMc1/Wr5JKQYPLEurNRWUYRSNAsrTd2zA6yx5OHOqesvf
	 8dFqEE6BtWEwqqhfM5xiFQn0tKdevNnS10U0gC5XZDBB4sSGLcDgZaNykfwXVvecQQ
	 XZMyJVflhmKfA==
Message-ID: <sashiko-outbox-254145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 06/14] PCI/TPH: Add helpers to check standard and
 extended TPH support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-7-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-7-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:36:26 +0000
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
- [Medium] PCI/TPH: pcie_std/ext_tph_supported() ignore pci=3Dnotph
  disablement
- [Medium] PCI/TPH: bitfield data race between tph_max_type readers and
  tph_enabled
- [Low] PCI/TPH: pcie_std_tph_supported() treats reserved encoding 2 as
  supported
--

commit ad3d23690ae30b8af0c1b224214cd4f3cd961f93
Author: Chengwen Feng <fengchengwen@huawei.com>

PCI/TPH: Add helpers to check standard and extended TPH support

This commit adds pcie_std_tph_supported() and pcie_ext_tph_supported()
inline helpers to query cached TPH requester capability from
pdev->tph_max_type, along with !CONFIG_PCIE_TPH stubs.

> diff --git a/include/linux/pci-tph.h b/include/linux/pci-tph.h
> index 04c93822ee6d6..5defe407ef75b 100644
> --- a/include/linux/pci-tph.h
> +++ b/include/linux/pci-tph.h
> @@ -23,6 +23,24 @@ enum tph_mem_type {
>  };
> =20
>  #ifdef CONFIG_PCIE_TPH
> +/**
> + * pcie_std_tph_supported - check standard TPH requester support
> + * @pdev: PCI device
> + */
> +static inline bool pcie_std_tph_supported(struct pci_dev *pdev)
> +{
> +	return pdev->tph_max_type >=3D PCI_TPH_REQ_TPH_ONLY;
> +}

[Severity: Low]
Can pcie_std_tph_supported() return true when pdev->tph_max_type holds the
reserved 2-bit encoding 2?

get_rp_completer_type() returns the raw PCI_EXP_DEVCAP2_TPH_COMP_MASK field,
and pci_tph_init() caches min(tph_req_type, rp_req_type) without rejecting
value 2.  Behind an Extended TPH endpoint, pcie_std_tph_supported() then
returns true while pcie_enable_tph_ext() rejects req_type =3D=3D 2 with -EI=
NVAL.

Matching only PCI_TPH_REQ_TPH_ONLY and PCI_TPH_REQ_EXT_TPH (or sanitizing
value 2 in pci_tph_init()) avoids treating the reserved encoding as valid.

> +
> +/**
> + * pcie_ext_tph_supported - check extended TPH requester support
> + * @pdev: PCI device
> + */
> +static inline bool pcie_ext_tph_supported(struct pci_dev *pdev)
> +{
> +	return pdev->tph_max_type =3D=3D PCI_TPH_REQ_EXT_TPH;
> +}

[Severity: Medium]
Should pcie_std_tph_supported() and pcie_ext_tph_supported() return false
when TPH is disabled via pci=3Dnotph?

Booting with pci=3Dnotph sets pci_tph_disabled, which causes
pcie_enable_tph_ext() to return -EINVAL.  However, pci_tph_init() does not
check pci_tph_disabled and still populates pdev->tph_max_type, so both
helpers keep returning true on TPH-capable hardware.

In the follow-up VFIO TPH patches, VFIO relies on these helpers to gate
feature support and config space exposure, so it advertises TPH while guest
writes to PCI_TPH_CTRL fail in pcie_enable_tph_ext().

Checking pci_tph_disabled early in pci_tph_init() or in these helpers would
keep capability queries consistent with enablement.

[Severity: Medium]
Do lockless reads of pdev->tph_max_type in pcie_std_tph_supported() and
pcie_ext_tph_supported() cause a bitfield data race with pdev->tph_enabled?

In struct pci_dev, immutable tph_max_type shares a u16 bitfield storage unit
with runtime-mutable tph_enabled:

include/linux/pci.h:struct pci_dev {
    ...
	u16		tph_cap:13;	/* TPH capability offset */
	u16		tph_max_type:2; /* Negotiated max TPH requester type
					   between device and root port */
	u16		tph_enabled:1;	/* Whether TPH is enabled */
    ...
}

In the subsequent VFIO TPH patches, VFIO_DEVICE_FEATURE ioctls query these
helpers without holding vdev->memory_lock while config-space writes toggle
pdev->tph_enabled under vdev->memory_lock:

CPU0                              CPU1
vfio_pci_core_feature_tph()       vfio_tph_config_write()
  pcie_std_tph_supported()          pcie_enable_tph_ext()
    read pdev->tph_max_type           pdev->tph_enabled =3D 1  <-- data race

Because adjacent bitfields share one C11 memory location, concurrent plain
reads of tph_max_type and RMW writes to tph_enabled trigger KCSAN data-race
reports.  Moving tph_enabled out of the u16 bitfield into its own bool or u8
field avoids the race without requiring locks in capability queries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D6
