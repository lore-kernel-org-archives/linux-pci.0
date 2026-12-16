Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424697;
	b=BDT/MbDEDKj+Z2WIfNPwM4ffclPkhl45WyaC71heVlZq+WojPzaldK/pm32sw3rp+4Un
	 vZg3SV01yfSfU3SgEYrhL+mI0+yKmvPZelLgdSlzQgR45WTx97qlIo9UGF792qwc62VT5
	 npN9GSGvR3zjyBMmQz6UnxOHWO3bFUlKheX9zFImSBlDFNJoAIaQPANHFyYqyW12lqPNf
	 CqUTr/vkA1ihCuetChUopJqCPs7MzFHSpcLMcax8+38eSeD240FND4b17HTIk1pTnEJc7
	 SxxTAATNgHArH8UNC8ugo+JiNvSRyZs1CKJnf1BRIa/Or1Cn+kWi5fnu3lqKeHkJLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RUO3lWW5aBCxslLfqqCxm/xFTobSErjHA6u1wabm+4s=;
	b=f5mDtaehil37FVsGrZd5ADQ9yPxPQ0F0CwziSmtSdpgXRdjQy0Xr8AatBtGvxicHDbXO
	 FUaT/jZFx24RJlR6aGt2XiImx4Xlb8/ARP9cLj1MIru5DJuQUNwwY+ugbvZzc1P9We0Lw
	 p7JD6FIdMx4TI0V8yPNYNAyMYNcDQUeYmlLLWKkUcRSP6qNz3GMXngACScqYVgL3igbSu
	 3xt2D9Q8qNlsp6tyl6rVNiwJaI9xwjpbso0mP6yey1Kq1RXW1QFF7VtsMom6VhWNRYF5W
	 0u6/rD8ZxT0tHEdND08Hs2pLAvjokbX/dBeQTkqbW9HaREIfB+Ms3SUpNULPCMzsZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="irH/9MXI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B1F606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irH/9MXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A321F01562;
	Wed, 16 Dec 2026 12:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424697;
	bh=RUO3lWW5aBCxslLfqqCxm/xFTobSErjHA6u1wabm+4s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=irH/9MXIx9HxpVKOfdwnMOtjtYr/2IW0JpvhW8clMxrbmK+aXm+m+0vv0osMQe8vE
	 WigV7tc0SANsNWVGD6lMjc4/Te0eobdBY6k5AqlCOxFKh9KCzlr5xv/xauV+UZKGvh
	 JgMKf1mnESqgNY0J7kqrwWjgPadqr8veiFVpHdy7cL7TOxa+P9E/+/3oOPxMzZhKik
	 PF/T91XfxYPJp+v3/KnCIDIDWKNX3rT9Tz+m40FIecP8KnjSMXPAdFhikIqZborv/Y
	 ic9JG+k953NA2a/vrH8C1fBI56CuugUMqR9XJefFLxVfXQtvYwStAvIXI5cz1XjF2n
	 InsweJMeMbN7w==
Message-ID: <sashiko-outbox-273021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: acpiphp: Add requisite locking to
 acpiphp_enable_slot()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rafael J. Wysocki" <rafael@kernel.org>, "Linux PCI" <linux-pci@vger.kernel.org>
In-Reply-To: <6061971.DvuYhMxLoT@rafael.j.wysocki>
References: <6061971.DvuYhMxLoT@rafael.j.wysocki>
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
Date: Wed, 16 Dec 2026 12:38:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: acpiphp: AB-BA deadlock between sysfs kn->active and
  acpi_scan_lock
--

commit 26dd6834230f5881fbf0563a4ed5e6fb644636f3
Author: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()

This commit acquires acpi_scan_lock around the slot enable path in
acpiphp_enable_slot() so that acpi_bus_scan() is called with
acpi_scan_lock held.

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index fc95d5814ecb0..95fb75bf576ba 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -978,19 +978,28 @@ void acpiphp_remove_slots(struct pci_bus *bus)
>   */
>  int acpiphp_enable_slot(struct acpiphp_slot *slot)
>  {
> +	int ret =3D 0;
> +
> +	/*
> +	 * Ensure proper synchronization with ACPI device enumeration and
> +	 * system suspend-resume.
> +	 */
> +	acpi_scan_lock_acquire();
>  	pci_lock_rescan_remove();

[Severity: Medium]
Can acquiring acpi_scan_lock here cause an ABBA deadlock with sysfs
kn->active?

Writing to /sys/bus/pci/slots/<sun>/power invokes acpiphp_enable_slot()
under the attribute's kernfs active reference.  In the reverse order,
PCI root bridge hot-remove holds acpi_scan_lock across cleanup_bridge(),
which removes the power attribute and waits in kernfs_drain():

CPU0                              CPU1
----                              ----
lock(kn->active)
                                  lock(&acpi_scan_lock)
lock(&acpi_scan_lock)
                                  lock(kn->active)

 *** DEADLOCK ***

CPU0: power_write_file() -> enable_slot() -> acpiphp_enable_slot()
CPU1: acpi_device_hotplug() -> acpi_pci_root_remove() -> ... ->
      cleanup_bridge() -> acpiphp_unregister_hotplug_slot() ->
      kernfs_drain()

The SLOT_IS_GOING_AWAY check runs only after acpi_scan_lock_acquire(),
so it cannot break the deadlock.  This wedges both the sysfs writer and
acpi_scan_lock, blocking later ACPI hotplug, PCI rescan/remove, and
system suspend/resume, and triggers a lockdep splat under CONFIG_LOCKDEP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6061971.DvuYhMxLoT@=
rafael.j.wysocki?part=3D1
