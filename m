Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107148;
	b=qSWOn/ikL783LVgHn18E5KZhdvdPe0advp8SJYTJSDpKXskaBduKyScq2CrJK4ozVdWD
	 uXR5fuk40ku/xHGK+HoIk5keASwleV7kqsVdHN5nxBmQ0o6Mp7GrN2UM6YaQxQZ2Amrn2
	 KNGnXTeCOdeUBiNKEb3+a3ze+xeJPfUVjikv4qIGn47SQUerHLKr8Cuf5U1p8I414Rzu2
	 krrOthMKHE5N4aIR4irXplI45ASEsbaCKLssUoZbxzl89lB5xnVlMQzmL4ojIuNGcGIlL
	 36T1xHM/OjSD9M6jyoQ7HYDVSi+PdTWpWm+MAi4JTvOofcWt+cWeDSXb8xjiqzAItJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107148;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JgTmjUHZyZB0E5ckOrmYV33athpSFvr9xQAxYT1MmhU=;
	b=PY+yKGjg3Vb6b2P9SKSB0KlBj3DPMqco++rfvOB1e5FUhfJJyP4Q/6DoPo+yX8a/NxL9
	 4ACWwCAs2Knrb1F06t9CT+Hzu07roqky3mseWfy2aSDzHeOUYkQ5hxXT1JgYFDH7vld7t
	 Ybhy178LhW5oHN5tXmwyAKjB9FW6kiVCH8eTVTl/uIe68SSTNxOuyfbaEbcLvS5cvTPTm
	 CCN+TefqMpXBmRBZea5JFBssPRZPNiAD9UqIhjYllWVbxKhtBvkRj9ltuHZmjWwKI9F7s
	 hDZSQClMX2F61LlJf/VDmInFPbQ/N5MiEIUnY6joif3+dmb67ridOM6mf9XpuwxobFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLgumv0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9435F606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 20:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLgumv0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449F41F00936;
	Sat, 12 Dec 2026 20:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107148;
	bh=JgTmjUHZyZB0E5ckOrmYV33athpSFvr9xQAxYT1MmhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLgumv0CZ7wjWv9HI0+cEtlO7VyGZ/hF71INIMYCO7W60nQgbMYpiWnCyburZ+17h
	 szhnKFRhCCVE98H2y008q3LIZLx1fG4T6Pvxn749k0r1/9agKN1UqV/MOHOvI1GhOm
	 MrsVt5vCmed0YtaYOrLJaq23FzgIuYtBrZskQMRupEHf7TQwOmKGox60c1GIkwFFSB
	 FyIOoVcsROdJGhF3WI8InEZ16Msq5Dw+v995q/8veroe7BIZBNtp6FjZ4l8ZYSlUp2
	 3aQpfhaqxLG4H5Hmpr4L0cwBr4RkSewBMPnKysFQxd9H/AyBUTdVRhtK9t5Po+n5e2
	 W555Il2aDDSHA==
Message-ID: <sashiko-outbox-265987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org
In-Reply-To: <20261212201817.35330-1-tzimmermann@suse.de>
References: <20261212201817.35330-1-tzimmermann@suse.de>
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
Date: Sat, 12 Dec 2026 20:25:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/VGA: unused linux/vt.h include left in vgaarb.c
--

commit 3f7d65233f23b04c8faa5230b13ecb6032e272a6
Author: Thomas Zimmermann <tzimmermann@suse.de>

vgacon, PCI/VGA: Remove vgacon with dedicated helper function

This commit adds vgacon_remove() to vgacon, removes the equivalent
vga_remove_vgacon() from vgaarb, and updates the aperture helpers to call
vgacon_remove() after checking whether the PCI device is the default VGA
device.

> diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
> index 3e58b2c05c854..73243f2d09151 100644
> --- a/drivers/pci/vgaarb.c
> +++ b/drivers/pci/vgaarb.c
> @@ -28,7 +28,6 @@
>  #include <linux/slab.h>
>  #include <linux/sysfb.h>
>  #include <linux/vt.h>
> -#include <linux/console.h>
>  #include <linux/acpi.h>
>  #include <linux/uaccess.h>
>  #include <linux/vgaarb.h>

[Severity: Low]
Can linux/vt.h be dropped here alongside linux/console.h?  It was added in
commit c6b38fbbde91 ("drm: move i915_kick_out_vgacon to vgaarb") for
MAX_NR_CONSOLES in vga_remove_vgacon(), and nothing else in
drivers/pci/vgaarb.c uses it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212201817.3533=
0-1-tzimmermann@suse.de?part=3D1
