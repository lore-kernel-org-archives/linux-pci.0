Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036159;
	b=NAATAWXJzZyYFlnLg6Y5h7WLcRoA7AzXVXItJac9LP7bQ4KkKIk0WCwb6UWZvEyN8hsn
	 7IzVnbUx+o8yclcVlQ/UWxV+sifneUlIe/0HVhFHaAsnMqYeX0nBfBqbbZ90uWGpfRFIu
	 84NjVjRsT/Rc4F+iPOj1Bkv6rxEH8bCyw4bQQPprk4xzLgf+3eOIywDzbKz6FUP5x6cIE
	 LgIgF00C/4zzhHDx3l2wd3VKWEROXdPxuQpaoYTAHlDF0dGG0FT5eNhIQ6VZSNO2OYhpn
	 /qhiUD6tVc2aEWcPJiNG3RMU2yDisSWV+G9giKfe6JIRwZtALuqOsCfe8a/TgWVu2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aJGaiiFcQmoPGPWkvPO+cu20eWnQ7wzFgtzpvpFJ98A=;
	b=a9moPfSLCtbhxUL4MUD/kEIWZ1kUIZagmf0x5kd8wjsImQ+dKvSACPVtETDl/Y3lwVa6
	 e0TnRfVrNKtvLki96m8Q5LZDHFXV89Qmu9CdhlGtHQEYS6KynxqvcS9wX9v8uYWyl1s/S
	 bZ3PTG/r+Hq945hz3YPSYx/MWy1kcoaIqL5xrmSEzco7bvC6zujqHjrw55RgOrRl85Wgs
	 VJmanv7DfBYcmNCNQwKaiyMm1d5ttvZ1xTCxEejFisj4V++e03YurcxeWXkXKVc4tEvCv
	 925zk3BtcnbZYIXIfgBcZpKyOZzZbqo871dQo12cH33n0hRsLXeeelx6I37WiDhYxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQkb6L2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D23606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 00:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQkb6L2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298631F01562;
	Sat, 12 Dec 2026 00:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036159;
	bh=aJGaiiFcQmoPGPWkvPO+cu20eWnQ7wzFgtzpvpFJ98A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KQkb6L2uqNI0dy93bYcoyNQRLeflaqw3JHc1QmnkcFI2lglxBNHYUPyq32zxR/+s6
	 1bB5PaFTi8PJ7ydtQNEirHht4XFG1w6soRFwcS+Bju5ssgru4zaD6vob7ecE+c08BN
	 C97ymPoyQh8vaS6QqKHPe6BZW6HZPOoXTEh5Pl5lOLs+e1GKW8grTfSyy77nCcxTF7
	 O+0o0ajaDHGPOZNEJ61wWNsjTLJLiAZ5AgXtyO+4HJqROQv9agkVfxLrYF5ZZqydDc
	 OzVDtqtVdr8wyakVlPWpO/tocV01qkLZNDHiMi1WwkBu/chwDI/WQlSBVi7Ugrgnvx
	 +4hX50b8sbI+Q==
Message-ID: <sashiko-outbox-264820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ARM: orion5x: convert to
 pci_assign_unassigned_bus_resources()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bjorn Helgaas" <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212003227.2324216-1-bhelgaas@google.com>
References: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk>
 <20261212003227.2324216-1-bhelgaas@google.com>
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
Date: Sat, 12 Dec 2026 00:42:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: orion5x: redundant disjoint bridge sizing in
  pci_common_init()
--

commit b3a028c4a1dfd485b6bdcc5124a41ef6448ae5a1
Author: Bjorn Helgaas <helgaas@kernel.org>

ARM: orion5x: convert to pci_assign_unassigned_bus_resources()

This commit replaces pci_bus_assign_resources() with
pci_assign_unassigned_bus_resources() in Orion5x's pci_common_init() and
updates the comment above it.

> diff --git a/arch/arm/mach-orion5x/pci.c b/arch/arm/mach-orion5x/pci.c
> index 2da278b94661f..ab5bdba58f7ba 100644
> --- a/arch/arm/mach-orion5x/pci.c
> +++ b/arch/arm/mach-orion5x/pci.c
> @@ -1005,7 +1005,7 @@ void pci_common_init(struct hw_pci *hw)
>  		/*
>  		 * We insert PCI resources into the iomem_resource and
>  		 * ioport_resource trees in either pci_bus_claim_resources()
> -		 * or pci_bus_assign_resources().
> +		 * or pci_assign_unassigned_bus_resources().
>  		 */
>  		if (pci_has_flag(PCI_PROBE_ONLY)) {
>  			pci_bus_claim_resources(bus);
> @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
>  			struct pci_bus *child;
> =20
>  			pci_bus_size_bridges(bus);
> -			pci_bus_assign_resources(bus);
> +			pci_assign_unassigned_bus_resources(bus);

[Severity: Medium]
Should pci_bus_size_bridges() and pci_assign_unassigned_bus_resources() both
be replaced with pci_bus_size_and_assign_resources(bus)?

Keeping pci_bus_size_bridges(bus) here still drops pci_res_setup_lock(bus)
and pci_bus_sem between the two calls and runs __pci_bus_size_bridges() twi=
ce
on subordinate bridges: first with realloc_head =3D=3D NULL, then with &add=
_list
via pci_assign_unassigned_slot_resources().

On the second pass, pbus_size_io() reads the first pass's window size from
resource_size(b_res) as old_size, locking it into mandatory size0 and adding
children_add_size on top.  For a PCI-to-PCI bridge hosting a CardBus bridge,
that doubles a 4K I/O window to 8K out of Orion5x's 64K root I/O aperture.

Dropping pci_bus_size_bridges(bus) alone would skip sizing direct CardBus
bridges on bus (used with orion5x_pci_cardbus_mode), since
pci_assign_unassigned_slot_resources() only sizes dev->subordinate.

Commit c72fca32f8d1 ("PCI: Add pci_bus_size_and_assign_resources()") added
pci_bus_size_and_assign_resources(bus) for this exact pattern to run a sing=
le
locked sizing and assignment pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212003227.2324=
216-1-bhelgaas@google.com?part=3D1
