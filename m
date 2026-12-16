Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432603;
	b=aoFn1aQM/Wg16eLeBXQjN+qweI/vjuUIvR6GDOtI/1Y3zUJ5Jom9BDyjSnQC0X4gEweF
	 R4oQrBjDhPNDuM5Y1qYeLzZmJ4omcMiXnThGpbPoD2/2B0b89sHpOG+pIFNlsax5PR+Ph
	 xl2Ra608t/M83WyholYj8He4+pLBbLhGH835CFsZ2cvaOYXe9DduaYt5vMOpOB0kPxEmb
	 JtJJmr46rZ7sLmjpI0d/3rhCpdudotz3rvroe2TBevCe+8ni7OTJJ38qF/Ae/iAPs7moN
	 9DyiPs9mzenrc79hbILVZz6ClxsK2zkaoPfLJTd7GH98QNzCDjhAwOrtH9aqVqmbP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432603;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fDR8kv+NJHw2kUCODfUk2VDMinJzxsqQxV03985KnzI=;
	b=is0/2IY3aB7F7EhY0g4XJ2NvXk6c849N7MSl2UZIY0MwWBbsTJO6dpHM908I6HHvKlna
	 HtjTkyjROXoD9x0rABbUSoCGEtwl+LptT6Zzt8T5b7k+Joiti6c+Ffn2WIZUl7UBHVIXu
	 h64Gv8iBT/U7UCfCfpqyuoehEC2sMq0IZS9BGYXlcYYHrKl55uNzXjcO8svoPik6pMdPh
	 Ke9OZlYNsTaO+DcA71Y0uVoLZMyJrG47QB4KE7V+sB3PlhqU0zxgt+KB3UAGCm/V2hv/t
	 BDCrwfy81CkEQB1x0zY9yOLV9c1GhS7xeJcM5ZBAa3LU3GXFrsTkgQ3g426IdtzNuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGm5AoSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA365606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 14:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGm5AoSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12D51F01562
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 14:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432602;
	bh=fDR8kv+NJHw2kUCODfUk2VDMinJzxsqQxV03985KnzI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZGm5AoSBjNtNKX71rwyluntkcoMAKxMyRB4OBKLoKaCf0+cr8eHYWg4n5RHN+0mxe
	 rAxIVTEqRdf2KBkptQcqe9vTC8heufhuEQwmMW5otk56zuS8O2LjQtD6XfzeKAZeKZ
	 2T05eOIKQjCMTGzNqR+tXKPMeZQlSFvUSeQU9dAhGju7nUbSp0T0vhAjAAVq0myvgF
	 TxhSJ7wCxr1ZlI0hL0C8a70HXUEKYWZwHgUwSHQzDc6wux3UEJ7rtRafkB7wixqW1c
	 f/L02hmoxv+tnNRCfImT2lMR6XtzV1v1BHRth0pVXtXa2I+7P/okRcbCnMGszEXRyv
	 Ddx56AQEm2bbg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c37939f91fso101393e87.0
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 06:50:02 -0800 (PST)
X-Gm-Message-State: AB4q+uF/PF5KiqCeRn6JIfuxDQ90caCxq5jmEknEQczwTAfE9nnm1022
	4+yJU9650LcWHOXqasA/T9a2ccaBfOlM67v1rGzvfHYcJoS4IXqBKA86qPSMxw64VQXu63a/TrE
	YEuXtLqdBuoHe8ZQ2O4ZTCq0JKj60QEQ=
X-Received: by 2002:a05:6512:31ca:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c5554ffd37mr74810e87.5.1797432601203; Wed, 16 Dec 2026
 06:50:01 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6061971.DvuYhMxLoT@rafael.j.wysocki> <sashiko-outbox-273021@kernel.org>
In-Reply-To: <sashiko-outbox-273021@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 15:49:48 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTEVbzWRBKbWNa5sShsGO3rNntu5=gEwJUmhU4CkSv8g@mail.gmail.com>
X-Gm-Features: Aa3M54r218ns4A_HMGAGX5reBkgEcL92JUB5dgfYTJFfUeGsKDT4ZQ9JMvI350k
Message-ID: <CAJZ5v0gTEVbzWRBKbWNa5sShsGO3rNntu5=gEwJUmhU4CkSv8g@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Linux PCI <linux-pci@vger.kernel.org>, sashiko-reviews@lists.linux.dev, 
	ACPI Devel Maling List <linux-acpi@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: acpiphp: AB-BA deadlock between sysfs kn->active and
>   acpi_scan_lock
> --
>
> commit 26dd6834230f5881fbf0563a4ed5e6fb644636f3
> Author: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
>
> PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
>
> This commit acquires acpi_scan_lock around the slot enable path in
> acpiphp_enable_slot() so that acpi_bus_scan() is called with
> acpi_scan_lock held.
>
> > diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/a=
cpiphp_glue.c
> > index fc95d5814ecb0..95fb75bf576ba 100644
> > --- a/drivers/pci/hotplug/acpiphp_glue.c
> > +++ b/drivers/pci/hotplug/acpiphp_glue.c
> > @@ -978,19 +978,28 @@ void acpiphp_remove_slots(struct pci_bus *bus)
> >   */
> >  int acpiphp_enable_slot(struct acpiphp_slot *slot)
> >  {
> > +     int ret =3D 0;
> > +
> > +     /*
> > +      * Ensure proper synchronization with ACPI device enumeration and
> > +      * system suspend-resume.
> > +      */
> > +     acpi_scan_lock_acquire();
> >       pci_lock_rescan_remove();
>
> [Severity: Medium]
> Can acquiring acpi_scan_lock here cause an ABBA deadlock with sysfs
> kn->active?

It would have been too easy.

The simplest way to avoid this deadlock I can think about would be to
use mutex_trylock() on acpi_scan_lock and return -EBUSY to user space
if the lock is not available.

This should not happen very often, so maybe it is acceptable.

All of the alternatives I thought about so far look quite invasive to
me, so please let me know what you think.

> Writing to /sys/bus/pci/slots/<sun>/power invokes acpiphp_enable_slot()
> under the attribute's kernfs active reference.  In the reverse order,
> PCI root bridge hot-remove holds acpi_scan_lock across cleanup_bridge(),
> which removes the power attribute and waits in kernfs_drain():
>
> CPU0                              CPU1
> ----                              ----
> lock(kn->active)
>                                   lock(&acpi_scan_lock)
> lock(&acpi_scan_lock)
>                                   lock(kn->active)
>
>  *** DEADLOCK ***
>
> CPU0: power_write_file() -> enable_slot() -> acpiphp_enable_slot()
> CPU1: acpi_device_hotplug() -> acpi_pci_root_remove() -> ... ->
>       cleanup_bridge() -> acpiphp_unregister_hotplug_slot() ->
>       kernfs_drain()
>
> The SLOT_IS_GOING_AWAY check runs only after acpi_scan_lock_acquire(),
> so it cannot break the deadlock.  This wedges both the sysfs writer and
> acpi_scan_lock, blocking later ACPI hotplug, PCI rescan/remove, and
> system suspend/resume, and triggers a lockdep splat under CONFIG_LOCKDEP.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6061971.DvuYhMxLo=
T@rafael.j.wysocki?part=3D1
