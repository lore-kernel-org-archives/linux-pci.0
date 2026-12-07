Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646189;
	b=1hsF/fvunTPMnknrrnkabn15Ou4pwqTOhEMseJnNPY+1eVwrdONiwTYg5cQEXG9zLXbP
	 5NgSeQJor0Yz8u6WJ/57p83s9JZ3Wu3D6mzSpkBJZi06K1Wb0X7ub1f3ANtamcwndbWwv
	 euUAmlvaXaNMOt5RRN+09+US1xBnlfHzoH4BSCIUt5SPxPBnfyjevSDj6c2G7uUKYM1N9
	 8gx6dvYqoLlj5y7P2iXvE09BWibdJSwpxPajnf4gazuoxljQxHLIVZrVx+MXG6gnXUp6R
	 XXHmK9KCK0C9fbe5hqujEPoQfkg6vSm+549qMPmpTVvM52ugGyFJ6zFN8JxPYsaH7BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0rDhc6vg9Tqnke7sHI2hYZHCcp9XUjEIdr+NRqQtnWo=;
	b=t7dAYEgTt/t7tCOzhP8OtwwBGRMdnXHjODOf4fXRVXl2fFmXlgMbceZq6jdgSO30C9oc
	 eLmQNQpAZRfeABsEYjd6TfYuOCacgKb0Qtm6K7PxIHuXNY9j/NRxTnZoUUdt9pu6rAP07
	 ZD/O7BFvQXnTVwSMaUIxlwSfI9NRDnZawDr3cS1LhcJ4yk06tfl02e3lg9nwjQ3JJK1lD
	 7pFT6xTDPluhWhgG2PLnAleIXKv0LGUWLHRV+KaMQz7g7Je9cuSjQtZKZzKuX8STKpI1i
	 B23pCRDUMIeP8zBWQEj7vSyYTAmSlex2TgIHFPpW3CEyrx4SMsmewqnR5mPlMIqFLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODCgaTsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5407C606A322;
	Mon,  7 Dec 2026 12:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODCgaTsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71491F00936;
	Mon,  7 Dec 2026 12:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646189;
	bh=0rDhc6vg9Tqnke7sHI2hYZHCcp9XUjEIdr+NRqQtnWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODCgaTsC5sYn6zBnpmNeIgskIx3T/KTgA0yG3CLS5rSmADKm2517DSTcvXcuElmEl
	 TkA9WNgHC5YYtGtxu4Dob0ur8+SbPFMVMDD8Wr3nLxyP06V1YTWTkZ+ISs8ufOT/Ga
	 TAtctz1VWpy4lKVp6X8oIebHkhRW6Ti0xyaTsd0OGtWvME2+qEhCQAni/apBQrh+I+
	 prPAP0UdWgZfW/4DtmNu1wYgHCaB0SigdaZvBC8XDB5exXYxtLhO4NCgi4hkXrrhc6
	 TNVqSgkZPpx3rGOUWMueNejoB68nsB5hAulkrNk9hy+ppZJQBOtLJ3++kddYeMZzTe
	 2F0dyRUjw5AOw==
Message-ID: <sashiko-outbox-254009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 02/14] PCI/TPH: Fix tph_enabled concurrent update
 race by bitfield packing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-3-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-3-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:23:08 +0000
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
- [Medium] PCI/TPH: shared u16 bitfield for tph_cap and tph_enabled
  causes data race
- [Low] PCI/TPH: imprecise commit subject and changelog omit concurrency
  context
--

commit 8994443e4beb29ed5c07a216059028c154757e3c
Author: Chengwen Feng <fengchengwen@huawei.com>

> PCI/TPH: Fix tph_enabled concurrent update race by bitfield packing
>
> Split tph_enabled from shared pci_dev bitfield into spare bit of tph_cap's
> u16: tph_cap is immutable post-enumeration (15 bits for offset), remaining
> 1 bit stores tph_enabled. Removes cross-bitfield concurrent write hazards
> highlighted by Sashiko after VFIO TPH exposure. No functional changes.
>
> Fixes: f69767a1ada3 ("PCI: Add TLP Processing Hints (TPH) support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>

[Severity: Low]
Does the subject overstate what this patch fixes?  Concurrent calls to
pcie_enable_tph() and pcie_disable_tph() remain unsynchronized; the change
only separates tph_enabled from unrelated flags in struct pci_dev's shared
bitfield block.

The changelog would also be clearer if it described which unrelated flags
can race with tph_enabled (such as block_cfg_access or rom_attr_enabled)
instead of citing an external tool name.  It also omits noting that
tph_enabled is moved under CONFIG_PCIE_TPH, which is safe because
drivers/pci/tph.c is its only user.

> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index 8d983dcb1eba5..2d113848c19e5 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h

[ ... ]

> @@ -605,7 +604,8 @@ struct pci_dev {
>  	struct gpio_desc *wake;		/* WAKE# GPIO */
> =20
>  #ifdef CONFIG_PCIE_TPH
> -	u16		tph_cap;	/* TPH capability offset */
> +	u16		tph_cap:15;	/* TPH capability offset */
> +	u16		tph_enabled:1;	/* Whether TPH is enabled */
>  	u8		tph_mode;	/* TPH mode */
>  	u8		tph_req_type;	/* TPH requester type */
>  #endif

[Severity: Medium]
Does packing tph_enabled:1 into the same u16 as tph_cap:15 introduce a data
race with lockless readers of pdev->tph_cap?

Adjacent bitfields share one memory location, so updating pdev->tph_enabled
in pcie_enable_tph() or pcie_disable_tph() performs a non-atomic
read-modify-write of the shared u16 while readers like pci_save_tph_state()
access pdev->tph_cap without holding driver TPH locks:

CPU0                                CPU1
mlx5_st_alloc_index()               pci_reset_function()
  lock(&st->lock)                     pci_dev_save_and_disable()
  pcie_tph_set_st_entry()               pci_save_state()
    pcie_disable_tph()                    pci_save_tph_state()
      pdev->tph_enabled =3D 0;                if (!pdev->tph_cap)
      (RMW on shared u16)                   <-- data race on shared u16

Under KCSAN this triggers data-race reports (and can panic under
panic_on_warn), and using bitfields prevents annotating accesses with
READ_ONCE() or WRITE_ONCE().

Keeping tph_cap as a plain u16 and storing tph_enabled as a standalone bool
avoids the shared storage unit with no struct pci_dev size increase on
64-bit systems, where 4 bytes of padding already follow tph_req_type.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D2
