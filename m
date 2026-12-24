Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105620;
	b=0fwrF5nAjt9193nwB3m2MhqNgrlZxidPk2STmPevD4NDUztniD424Re02DwnMrS4AdJ8
	 IFzloL9SxQv8H7bIufxAwTStHX9GADZhQHPCdEppl+h6/WOnHR6oFjZ5lvK/12+9BzBeB
	 yoyDBbNG2BTLAaEW2YmxHYJsZnF1K2D6G+53N7DKBE9XSXnfdJm0ZEfNe6WFvOXSsgntk
	 9TbPy8t4eRzm23NMDHDb+96gxdM4n/eZWXweXk2i/VndE/jwxYK4PqX0gAP4OvB3fwjm7
	 raj4P9zRJB/NZ27Zmsv4yt8yb8kftW0qS4UpupXNwaBMSFSjwmySOhNkcg+RgF8yBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/WEA03zvFahJ3/76dWax1i/7CdhYD23lUsU3V4iuFkM=;
	b=4/tjYInrfKtbLAyilb+SpEldwPDz6CluRNWgP4glcnI5tossAuHXUvshzv3nl6F6OMem
	 HASgypjjI/TL6pa24qG15m3c1IG15wA9r2+T1jPj2vvrpuI0nNaBAXwupFrJKbsWQuNyR
	 D74FVJA3v3LGERp/c4jXYC+FQPwuqCGmBOe/MyuQwgRn42RDGPBdyMdVAE6/9D6MX+zzQ
	 04dsRCpDiJ2KKRandMp6rpOS4QrgZLmPn8bhGmnJvk1JmzdOvs2qt1ks3nB3FjkXPtaBs
	 RtB8DGc36Xbrubn5qsyh3CJwB7Tw2DfKfjhXqbACCs/a/Y85A0zWI5Y4Wbi1PR0nG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILq0FurG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF6F606A31F
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 09:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILq0FurG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D91E81F000DA;
	Thu, 24 Dec 2026 09:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105620;
	bh=/WEA03zvFahJ3/76dWax1i/7CdhYD23lUsU3V4iuFkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ILq0FurGsi3LScCRjIjuLBcSV7h7hpdNR/Se8mk2uxBqvBEe/KZDNu25iraj/2QpG
	 c8FSesWa8BPbj4EOfinG7kbVUH+Pedws5aXzWF2eZLNNytqQoX68j5SZYBsZq3OPsr
	 kxLzVIhDpDlaw4ZbrWFxUXJviPmv93gW5cbjQzGcAX4aYMjU3KQDiQmCZHquyHExF1
	 gwjldPBpw9d+57B/QTrsz4JFSrfEpLtZ9Uh8rPdDlRrIZgDSlXHAhj0wLU9X1eG+jh
	 EcVft5hwQthh6nak+XDtpbIjUVAK69w4L8iaP/CyBKbuOZveOLFUt+T0XC+OPdiR9A
	 T7WHx/df4NucA==
Message-ID: <sashiko-outbox-287159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI: acpiphp: Avoid probing function 7 for a
 wildcard _ADR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mouse Zhang" <zhangzihao@hieco.com.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224093611.1563820-2-zhangzihao@hieco.com.cn>
References: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
 <20261224093611.1563820-2-zhangzihao@hieco.com.cn>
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
Date: Thu, 24 Dec 2026 09:46:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: acpiphp: unmarked slot->flags writes race with
  acpiphp_slot_enabled()
--

commit 1705c6419bc7288452df088950155054cfcb0ff4
Author: Mouse Zhang <zhangzihao@hieco.com.cn>

PCI: acpiphp: Avoid probing function 7 for a wildcard _ADR

This commit preserves all 16 bits of the ACPI _ADR function number in
struct acpiphp_func and defers initial enablement state tracking for
wildcard 0xffff slots using SLOT_ENABLED_PENDING instead of probing
function 7.

Link: https://uefi.org/specs/ACPI/6.6/06_Device_Configuration.html#adr-addr=
ess

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index 78e3effbb32d2..190a54f208f77 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c

[ ... ]

> +static bool acpiphp_slot_enabled(struct acpiphp_slot *slot)
> +{
> +	u32 flags =3D READ_ONCE(slot->flags);
> +
> +	return (flags & SLOT_ENABLED) ||
> +	       ((flags & SLOT_ENABLED_PENDING) &&
> +		acpiphp_slot_has_device(slot, false));
> +}

[ ... ]

> @@ -532,18 +575,25 @@ static void enable_slot(struct acpiphp_slot *slot, =
bool bridge)

[ ... ]

> +		/* Leave the slot disabled if any described function is missing. */
> +		enabled =3D 0;
> +		break;
>  	}
> +	slot->flags =3D (slot->flags & ~(SLOT_ENABLED | SLOT_ENABLED_PENDING)) |
> +		      enabled;
>  }

[Severity: Low]
Should the writes to slot->flags use WRITE_ONCE() to pair with
READ_ONCE(slot->flags) in acpiphp_slot_enabled()?

acpiphp_get_power_status() calls acpiphp_slot_enabled() during sysfs
power attribute reads without holding pci_rescan_remove_lock, so it can
run concurrently with enable_slot(), disable_slot(),
acpiphp_add_context(), and cleanup_bridge().

Without WRITE_ONCE(), KCSAN will report a data race against the unmarked
stores, and the compiler is free to split the clear-and-set update in
enable_slot() into separate stores, letting a concurrent sysfs reader
briefly see 0 while a wildcard slot transitions from SLOT_ENABLED_PENDING
to SLOT_ENABLED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224093611.1563=
820-1-zhangzihao@hieco.com.cn?part=3D1
