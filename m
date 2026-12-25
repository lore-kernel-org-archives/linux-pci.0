Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183880;
	b=uoXfVlMg63f4XQ4g+Tcj/nS6IpaIJ/GfUHNjxU9KPnqwZGT1oo705zhQVY3vmPAcodyF
	 SICFnwGt2OnVuy9Lg6DMgMNP6HIRnre7vMZVwbRp5j2Qlieq16+JcmeItgleYfyZjG8A7
	 JI00HgQT6aUb+7GGiC6qjZX5frzkAUytspYzDqUGl3OUHy1ccuD0IJ6aSz9Hx5zxmJfB6
	 6tHmv/yaSQJT5fjFUAqvq9iBmYY1RpR8AIjTRAuhbXzqMBrZpe41pl5njOtLWxZEdULMu
	 XszrV7BgurGvZmw6Q4I4jHyelrugNkJwNm3kVhpBpQZJnjSMQ3nd/M3ZCbkK7jjAkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JvduYAQqFsUsiMhCV1CBm73FbZtNTWOxjiRTOLI4BJQ=;
	b=bfT0NhBRM1qGdVD2UMcNR1/rzULoVeHrC4qXhzaTo8SPvLHJ+zthLQaN7FsKyighwVOd
	 /PkUIIycPlEjqV9AMpY2YuNGRbf5wlyghvDPxD42wX9IY1tTwave7bloPhPc1RcJo1I+0
	 4CcFJelY4nIJFWRz4ATkyZYcI8/v1mdmp/R+68+LyCsRa73NtVXqfg1Zvt4t5eb0yKklh
	 p1yZXBG69hReAZy5qZg29fKdQ7zXkF9b4pW1gDOZUAxqKBfep7YLLcYZDgPWd79aDPDzt
	 /q88PiifZ6i1oK7xsjMKtgD7MAQ72MdDo6LFgEHk2QsAxNrfHE+5N59hSAaw0l/HA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaWjtBBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BFF606A322
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaWjtBBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331201F000D9;
	Fri, 25 Dec 2026 07:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183880;
	bh=JvduYAQqFsUsiMhCV1CBm73FbZtNTWOxjiRTOLI4BJQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OaWjtBBGhC5L/pOKNM27VorYpHFJFwxTommLw9SfMczTIDsFN1ftQBZigB0iEHQ7g
	 oxJ+BQtCsc8g9EMS1BBM35Ci/ok6sAHz0ykd58tEwJnLgHRNksPMIuQy+eLatOp/3Z
	 dzaHVs7gCrsOCg5/WkcKrlpw6vt+xZNHfig1CUBgMf2lyxEQ98rfUJruf5lvHeNu+X
	 TJAT/JiYSlNGIaMzvQK17VKLEL9FgY1abzwMSHRks0KC/sM8WhA2soAm+ivLHS+mRJ
	 jcUK3UcFwdypEolf8cQbjjaHhGQntHXlKVv0abqk5GiE9SAurzXwb7LQVotAwtNs1+
	 2OTuIMQdlp/Aw==
Message-ID: <sashiko-outbox-287992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] PCI: pciehp: Clear 10-Bit Tag Requester Enable
 on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224073101.757570-10-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
 <20261224073101.757570-10-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: pciehp_unconfigure_device() Root Port accesses race
  reset_root_port()
- [Low] PCI: pciehp_unconfigure_device() can cache stale
  rp->req_tag_bits on reset
--

commit 4a24a30ad54b6e960c0d00afccf2599aaacd8909
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal

This commit adds pcie_clear_devctl2_and_saved() to clear
PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port in both hardware and
saved PCIe capability state during hot-remove, refreshes rp->req_tag_bits,
and serializes saved_cap_space and PCI_EXP_DEVCTL2 accesses under
dev->pcie_cap_lock.

Link: https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..6e2c2b16ebd70 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c

[ ... ]

> @@ -137,5 +137,28 @@ void pciehp_unconfigure_device(struct controller *ct=
rl, bool presence)
>  		pci_dev_put(dev);
>  	}
> =20
> +	/*
> +	 * Firmware may have enabled 10-Bit Tag Requester on the Root Port for
> +	 * the removed device.  Clear it in hardware and in saved state so a
> +	 * subsequently hot-added device that only supports 8-bit Completer
> +	 * Tags will not receive 10-bit-tagged Config Requests during
> +	 * enumeration, even after a Root Port reset and pci_restore_state().
> +	 */
> +	rp =3D pcie_find_root_port(ctrl->pcie->port);
> +	if (rp && (rp->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)) {
> +		int ret;
> +
> +		ret =3D pcie_clear_devctl2_and_saved(rp,
> +						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);

[Severity: Medium]
Can the live Root Port config accesses in pcie_clear_devctl2_and_saved()
and pcie_read_req_tag_bits() race with host->reset_root_port()?

When ctrl->pcie->port is a Switch Downstream Port below Root Port rp,
pciehp_unconfigure_device() holds only pci_rescan_remove_lock and
ctrl->reset_lock.  A concurrent pci_try_reset_bridge(rp) holds only
pci_dev_lock() across host->reset_root_port():

CPU0                              CPU1
pciehp_unconfigure_device()       pci_try_reset_bridge(rp)
  ...                               ...
                                    pcibios_reset_secondary_bus(rp)
                                      host->reset_root_port(host, rp)
                                        clk_bulk_disable_unprepare()
                                        reset_control_assert()
  pcie_clear_devctl2_and_saved(rp)
    pcie_capability_read_word()   <-- MMIO read while unclocked/in reset

In rockchip_pcie_rc_reset_root_port(), host->reset_root_port() disables
clocks and asserts reset while dw_pcie_own_conf_map_bus() maps Root Port
config accesses directly to pci->dbi_base without checking controller
state.

Issuing MMIO reads or writes to an unclocked, reset-asserted DBI block
can trigger a synchronous External Abort / SError panic or bus hang.

> +		if (ret > 0)
> +			pci_info(rp, "disabling 10-Bit Tag Requester on hot-remove\n");
> +		if (ret < 0) {
> +			WRITE_ONCE(rp->req_tag_bits, -EIO);
> +		} else {
> +			ret =3D pcie_read_req_tag_bits(rp);
> +			WRITE_ONCE(rp->req_tag_bits, ret > 0 ? ret : -EIO);
> +		}
> +	}

[Severity: Low]
Can pciehp_unconfigure_device() permanently cache a stale rp->req_tag_bits
when racing with host->reset_root_port() and pci_restore_state(rp)?

CPU0                              CPU1
                                  pcibios_reset_secondary_bus(rp)
                                    host->reset_root_port(host, rp)
                                      /* DEVCTL / DEVCTL2 reset to 0 */
pciehp_unconfigure_device()
  pcie_clear_devctl2_and_saved(rp)
  pcie_read_req_tag_bits(rp)      <-- reads 0 (or -EIO) before restore
  WRITE_ONCE(rp->req_tag_bits, 5)
                                    pci_restore_state(rp)
                                      /* restores EXT_TAG (8-bit), does
                                         not refresh rp->req_tag_bits */

Between host->reset_root_port() resetting the Root Port registers and
pci_restore_state(rp) restoring PCI_EXP_DEVCTL, pciehp_unconfigure_device()
can read transient zeroes or PCI_ERROR_RESPONSE.  That suppresses the
pci_info() log and caches 5 or -EIO in rp->req_tag_bits.

Because pci_restore_state() restores PCI_EXP_DEVCTL_EXT_TAG without
updating rp->req_tag_bits, the cached tag width remains permanently stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com?part=3D9
