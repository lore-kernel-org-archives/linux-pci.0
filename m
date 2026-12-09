Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844955;
	b=ZWht81KKxtcWEQoMEt5c6AsvhvmDDDOaHrh9xG4Mj+E8TFgQRpejGpl/yBUqz/jY+Ma1
	 AQVJAftcTwKN81Fu/Pmrr/HV4ZhvGHyRrQAonvS5L6A2Px0mbT1C96TIT5ErK2XxlWvgF
	 vVPCoBCeLb8nenddgSZnrqmcv+n25dP2fpXLfFWGIt7at76VT5EppsfcbptujfrhzLvYG
	 ZUNSD1CKrb8otbJN4UYa0B9wb4u8QFTLVVMQSz4EY4T81tLoqbVRMasZzYYz2z6YM782R
	 P4q1P9BPvgK/UI+mubz5ayXzVvz5CYAHZ4gsWVM/+kFcWKHUy2WMiIutfdb7y3MJRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SlAoynqF5jkbA4hANJPj1YeTPzBp7WzhaZADgoGz29o=;
	b=tAL6WXtzhKViq+WZcupYdrizxXo6ff+RwmbCoMk/n6iYPLihSukCPrit1Z7RUs3lm9eM
	 xShi0gxAwmIZtX60SVYT4pHfCR0TMpU31+2+hEn8w0KCP6vWSlUBq1pM2C7fWs3g8wBSD
	 B/uRBt1v3wmQshv0AQ28fBGoXWRNVF1TRXLGatPdcFOZjBIX5NZ2LlsILuUm2N00zxWyG
	 BgR5P82H0OAEShcolukwQnkQ4ystuwk/qD4xeXJR7EtST/FyKmGUo7KkQkysWceKWWEty
	 +BoS+G8tF33xIx8Bv3YnZC3Bz5liC96xyOpCxyjGCjBLRuhamKngIRkd+4fAxwbo/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3nhK0eF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC98606A685;
	Wed,  9 Dec 2026 19:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3nhK0eF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811A51F0092B;
	Wed,  9 Dec 2026 19:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844954;
	bh=SlAoynqF5jkbA4hANJPj1YeTPzBp7WzhaZADgoGz29o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3nhK0eFvJPALeK81dKmefBDVm+4qAg/sy2E+z10/v5dYMLJHAeDxJPk0kh5K1Pnp
	 p9lEjyFnOYIKg2lEZzx/YclWlissh0bDtrhEDLKSw8RrMtuDPwfCWhfl/1x9quhcmN
	 tMMOnfhHdt8k7bvuozO+i68zzDJ/oGveWYAYlHwUdV0j7dSrbVsya+hFB++c/SYrGz
	 vDiRU2BVPObMrZQ1D2HdYixhxOZ5egXzzqGlAEC6rmYuIJ3+i7LwpF0xBAMQgO+4i8
	 VTH6Xz/u0nOvSPuUUqCa7ITc3vXE0COv7C91ptRweBPZ33Q85BF1V8ZRTE3N3Ncmg7
	 Q5felmTsuXuSg==
Message-ID: <sashiko-outbox-259508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209191511.2042230-3-elder@riscstar.com>
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-3-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 19:35:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: of: string literal in prop->name causes invalid kfree() on
  dynamic node
- [High] PCI: of: memory leak in of_pci_prop_ranges()
- [Medium] PCI: of: dynamically updated ranges not reverted on remove,
  stale on rescan
- [Medium] PCI: of: non-empty ranges check skips TC9564 DTS and
  conflicts with binding
--

commit 652dc41bc1e4be43d8a43ee8c23e79ae8a77f3df
Author: Alex Elder <elder@kernel.org>

PCI: of: update PCI function ranges dynamically

This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
pre-existing devicetree node and a "pci-ep-bus" child gets a dynamically
generated ranges property when its ranges property is absent or empty.

> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 03181e472f77b..a21a41877f3b3 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c

[ ... ]

> @@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
>  	of_node_put(np);
>  }
> =20
> +/* Returns true if the ranges property was added or updated successfully=
 */
> +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
> +{
> +	struct device_node *np =3D pci_device_to_OF_node(pdev);
> +	struct property *prop;
> +	u32 *value;
> +	u32 size;

[ ... ]

> +	prop->name =3D "ranges";
> +	prop->length =3D size * sizeof(u32);
> +	prop->value =3D value;
> +
> +	/* The property value needs to be in big-endian byte order */
> +	while (size--)
> +		cpu_to_be32s(value++);
> +
> +	/* of_update_property() consumes the allocated property */
> +	of_update_property(np, prop);

[Severity: High]
Can assigning a string literal to prop->name cause an invalid kfree() when
np is released?

of_update_property() links prop directly into np->properties without copying
it.  If np has OF_DYNAMIC set, such as a node created by a devicetree overl=
ay
via of_overlay_fdt_apply() -> add_changeset_node() -> __of_node_dup(),
teardown runs of_node_release() -> property_list_free() -> __of_prop_free(),
which unconditionally passes prop->name to kfree().  Freeing the static
.rodata string literal corrupts the slab allocator or crashes the kernel.

Mutating an OF_OVERLAY node outside its changeset also leaves an unexpected
property reported by of_node_release().  Duplicating prop->name with
kstrdup("ranges", GFP_KERNEL) or applying the update through an of_changeset
avoids this.

[ ... ]

> +		/* If the ranges property is non-empty, just keep it.*/
> +		if (of_get_property(np, "ranges", &rlen) && rlen)
> +			return;

[Severity: Medium]
Does skipping non-empty ranges properties leave the Toshiba TC9564
placeholder ranges untouched and conflict with the pci-ep-bus binding?

In arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts, the TC9564 dev@0,0 and
dev@0,1 nodes define non-empty placeholder ranges annotated as being updated
dynamically, so rlen is non-zero and of_pci_make_dev_node() returns early
without updating them to the enumerated BAR addresses.

In addition, Documentation/devicetree/bindings/pci/pci-ep-bus.yaml requires
at least one item in ranges and
Documentation/devicetree/bindings/misc/pci1179,0220.yaml lists ranges as
required, so neither an absent nor an empty "ranges;" property is currently
valid under the schema.

> +
> +		/*
> +		 * Otherwise create a ranges property, defining an entry for
> +		 * each BAR, and map BAR offsets to the PCI bus address based
> +		 * on the BAR's assigned range.
> +		 */
> +		if (!of_pci_update_endpoint_node_ranges(pdev))
> +			dev_err(dev, "failed to update ranges property\n");

[Severity: Medium]
Will this leave stale BAR mappings in ranges across a PCI device remove and
rescan?

When the device is removed, pci_stop_dev() calls of_pci_remove_node(), which
returns early for static (non-OF_DYNAMIC) devicetree nodes without reverting
the ranges property installed by of_update_property().  On a subsequent
rescan or hot-replug, of_pci_make_dev_node() sees a non-zero rlen and keeps
the old BAR addresses, so pci-ep-bus child devices can translate MMIO to
unmapped or reassigned address space.

Recording the update in a reversible of_changeset and reverting it in
of_pci_remove_node() would avoid preserving stale ranges across rescans.

[ ... ]

> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> index b6495e41d6684..56ed4daf97bb0 100644
> --- a/drivers/pci/of_property.c
> +++ b/drivers/pci/of_property.c
> @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>   *
>   * Caller is responsible for ensuring the returned pointer gets freed.
>   */
> -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>  {

[Severity: High]
Does of_pci_prop_ranges() leak the buffer returned by
of_pci_build_prop_ranges()?

In commit "PCI: of: create a helper for building a ranges property" earlier
in this series, of_pci_prop_ranges() returns without freeing value:

drivers/pci/of_property.c:of_pci_prop_ranges() {
	...
	value =3D of_pci_build_prop_ranges(pdev, &count);
	if (!value)
		return -ENOMEM;

	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
}

of_changeset_add_prop_u32_array() copies array into its own temporary buffer
and never frees the caller's pointer, so the ranges allocation is leaked on
every dynamic PCI devicetree node creation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209191511.2042=
230-1-elder@riscstar.com?part=3D2
