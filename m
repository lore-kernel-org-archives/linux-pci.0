Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892292;
	b=4kQD8D9sTi59E+qE4xyZa3YasJ7I9pJaHUbFBAU5jdhMCpYenDMMFMI/bkhhbYdClvj6
	 naIJlS4hGhRm7Y5S0P4kim/92o9+AAyYxaRvN/SKezx13/mOYhrAo9H10RvTznQXk61vK
	 pwUbqL/6GDFEP/76H287ercm5XqhU08LafxInYTPBJbQYIddeNSemQ4LcC4XDCi3+NdmT
	 mqYEP19l/6JbpB7O+6T+SiDtDWSwcz5DKLHJlU6DErLsNRysVNk/kW2XkL7iw6yCBiOyo
	 WDjaLD0pINCbBRYZ+EJ72KNUERPHoP52bhu5VauVJA0eNqmvaH37DIC2re5e6FQBglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=REQlYPb9J91Oux9DPW5k/fgsZBkK1hguS3RPW3jh3w0=;
	b=kJgILa7xtTqF/DIn5NJ21ZJp74hJ62bda+wYO2Qit39fzs51D0oyMW7RYWQqG5fMhrfl
	 XbrdA3SytP8cDRwh5qaue+uGzoDenAsSjDJfdFCqFiR1Acy2JoLxUMn3Zl2StrY8rTT00
	 IYe2UcPmU/CwfC95VW+161SwkE0Q7WOTvdIqTU7MMPQc+zKOMy1TvDv4vcQqW/1VGlTas
	 neDE0FvC3Ur18vDeWrvCMZ2OrZywT2Cfd73ePdI3VxbaQQo9mY0ed67mlpBYvsi1wgvYS
	 ZNYK1ceWigVSoE3dh1nntSvL60vSHR1v8u9jeSxmNqft/R80P0PaoxbY7yZZBV1Krzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NBXzMAC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B040E606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 22:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBXzMAC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B411F000D9;
	Mon, 21 Dec 2026 22:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892292;
	bh=REQlYPb9J91Oux9DPW5k/fgsZBkK1hguS3RPW3jh3w0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBXzMAC/7qi+8QXCfz1E4yeew1bQkIk7UvRfk3NrdagWiRjRB3csK0vd9d1nNfZKq
	 5Fwi5A2rPIn5vVAQfrGpJ3qyudlomN6Veea83Am+M4jD2DJ78myZ4yaO6yLmbtjmYQ
	 5DbdcKkT7bkjX2bFesSYtOm3TdU9jZUQYnyXID2yclZyyg8Gz1BWUni4fHS8ZPXbIz
	 HwL4/CHIHs+O17BxpndMdf8OHig4fqDKkx+d1GKiSd53UsLK3Qj9fdpqJJCYW/cMkp
	 C3Ht917N6m4XAx2r8phme72Sc1mi3YfUFXknl+8KZ3b0sc4jiWiVHm/qDzoCz1g7I6
	 HOSgsBdYyEXcQ==
Message-ID: <sashiko-outbox-283407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as
 optional size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221221534.54405-1-evanfengff@gmail.com>
References: <20261221221534.54405-1-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 22:31:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: pbus_size_mem() loses firmware window across multi-round
  sizing
- [Medium] PCI: pbus_size_mem() unbounded b_res size overflows
  resource_size_t
- [Medium] PCI: pbus_size_mem() mistakes reset-zero bridge windows under
  offset
- [Low] PCI: pbus_size_mem() firmware add_size can drop child optional
  BARs
--

commit 4565f85cca575b4782a77da52d5e694c94d4dfb1
Author: Yifan Feng <evanfengff@gmail.com>

PCI: Keep the size found in a bridge memory window as optional size

This commit preserves the existing size of an unassigned PCI bridge memory
window as an optional size in pbus_size_mem(), so that empty bridges with
firmware-configured windows are not disabled as unused during rescan or
sizing.

> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index e9b6fe8ee52d1..9ce277dc8ab75 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -1304,6 +1304,10 @@ static void pbus_size_mem(struct pci_bus *bus, str=
uct resource *b_res,
>  	if (resource_assigned(b_res))
>  		return;
> =20
> +	if (realloc_head && !add_size && b_res->start &&
> +	    !(b_res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
> +		add_size =3D resource_size(b_res);
> +
>  	max_order =3D 0;
>  	size =3D 0;

[Severity: Medium]
Does gating this on realloc_head and unmutated b_res flags lose the
firmware window size during multi-round sizing?

In pci_assign_unassigned_root_bus_resources(), rounds before the last pass
add_list =3D=3D NULL to __pci_bus_size_bridges() when pci_try_num > 1 (such=
 as
with pci=3Drealloc or SR-IOV).  On round 1, pbus_size_mem() marks an empty
bridge window IORESOURCE_DISABLED, so the final round cannot recover it.

In pci_bridge_size_and_assign_resources(), a round-1 assignment failure or
subtree release in pci_prepare_next_assign_round() leaves b_res with
IORESOURCE_UNSET or start =3D=3D 0, so round 2 disables the window even aft=
er
freeing parent space for it.

Callers of pci_bus_size_and_assign_resources(), such as
acpiphp_native_scan_bridge(), also pass realloc_head =3D=3D NULL and bypass
this check.

[Severity: Low]
Can setting add_size to resource_size(b_res) drop child optional resources
(SR-IOV VF BARs or expansion ROMs) when they would otherwise fit?

calculate_memsize() merges add_size and children_add_size into one optional
request of max(size + children_add_size, add_size).  If the parent bridge
can fit size + children_add_size but not the larger firmware window,
reassign_resources_sorted() drops the entire optional allocation.

This regression in resource-constrained setups is only noted below the ---
separator, so it would be omitted from the permanent commit message.

[Severity: Medium]
Can an unbounded resource_size(b_res) overflow resource_size_t in
downstream sizing and assignment calculations?

pci_read_bridge_mmio_pref() and pci_read_bridge_mmio() populate b_res
directly from bridge config-space base and limit registers without an upper
bound.  Broken firmware or a non-conforming hotplugged bridge can therefore
produce a window size such as 0xfffffffffff00000.

Passing that add_size into *children_add_size in pbus_size_mem_optional(),
into size + children_add_size or ALIGN() in calculate_memsize(), or into
resource_set_range() in reassign_resources_sorted() can wrap around,
dropping sibling optional allocations or creating res->end < res->start.

[Severity: Medium]
Does checking b_res->start misidentify uninitialized reset-zero bridge
windows on host bridges with a non-zero MMIO translation offset?

When a bridge has reset-default base and limit registers of 0,
pci_read_bridge_mmio() reads [0x0, 0xfffff] and pcibios_bus_to_resource()
shifts it by the host bridge offset (for example, PowerPC canyonlands maps
PCI bus 0 to CPU 0xf00000000).

Even after pcibios_fixup_bridge() clears res->flags for an uninitialized
bridge, res->start and res->end remain non-zero.  pci_bridge_check_ranges()
then re-sets IORESOURCE_MEM right before pbus_size_mem() without setting
IORESOURCE_UNSET or IORESOURCE_DISABLED.

pbus_size_mem() therefore treats the uninitialized bridge as a configured
1 MiB window instead of disabling it, consuming scarce host bridge MMIO
space.  Converting b_res back to a PCI bus region with
pcibios_resource_to_bus() before checking for a zero start would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221534.5440=
5-1-evanfengff@gmail.com?part=3D1
