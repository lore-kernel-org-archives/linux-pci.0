Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742546;
	b=iOSitSGdsTtdorjxEmhzgmuP6/lCaqs8cF77F2XGZbiMTTx+FzNFyrRPYbGBDYGz98VS
	 I4tDLZ4g7f5UU+wPPSJp0XVhcDyKryOZRJsuknQWALgWs6fk6dXJLihl+k6g7lSRnmgdo
	 8yu4kiBlC8A6Q3Bu1XtHUJxUwBdO5lXgBAthPJPk00TaP4fX/fOM+/jDWhJXA6WvGbAvh
	 +yhM6mbIrNZSS4nio2Lxoe09F0BVrgfkS800Sj0jgCc1Dbc+CuBZohKoPs/MiBGHPoNvO
	 Z2kYQC+EtfInQ5IC6g+l0jkjH7B2ZQLkbAWDKY8uq10YtX4aLVi5UReo1utloVInB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742546;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IbA+dXgfoUdBpmGs+yraMrVesMrX8owx69kuKbZmU7Q=;
	b=LKVHseF4IC7uTirNt+Arbl4cK/LYC6h9uwCkXHCgCP5i0LDikb97HZYlubA9uATT3q9p
	 VyrDQvpdr5a099dk6AcL/kH07ZQBysJ1AAA0zGL1oPHx2iTjrBta0u24Ytw7bUTiNfRO2
	 nVai3tU6yEGAe3+TickUG5MH7WI+uThWOVnpzyUO1diKaXS2ZaSKzYPpodd7qSEKiKKIQ
	 iuPBwmbdo6OATkgoJzfQsOTqNozh79l/OC9MTKyYD0byeVzxleqlIjiIKjY6HLo3yJCkj
	 esvck8aa4kvgsKoEWlkZjnEU2SwQoCokmmGc5o7+YofA+roLeR73VGAXE8ofsBa6iBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgrUim6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50E0606A686
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 18:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgrUim6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681081F000D1
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 18:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742546;
	bh=IbA+dXgfoUdBpmGs+yraMrVesMrX8owx69kuKbZmU7Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FgrUim6vkhZyBJJIokaCPqemFE1zYwLaR6neJHNtyVDhP5rtu+YxDZEKtphlPy2U2
	 P5+rn35YNb/an2NeVw5FD7Va06JwwGOTno6S2a5fZ9JwM7rt3PQnuaKT0YnA6W4KcQ
	 m0G6zoRSQ4w8mHH3waoHnA9ZIZwt4JZEHe3lYevZ2LMK066kHuw2nEdeygOGiKaI4e
	 dNSDmog80g29Hd6ceRggU6JHuZSsSWHOF1L1qdd6lH8yZHL6ge23lRlRad/Hg2iwVG
	 54/Nv4CC5TFD49oZGj9915WiGUtBP4yjjC9yJNjH8HB7SobSUTndbRWTqRfSJF9fAE
	 2MKOYbyR7wbhA==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c33b8374ceso55769511fa.3
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 10:42:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFJbrToayCYVgaW/tgmTe+H5mjjYVJMmY1iTt2IuV3wbLy9vY2K/w+P2MmS6/XWaN+WdJYXkYsKfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjuPK2IWR59vwmY8Z+MVQ8Y8V+dM5uAnfEQQ59UNclhBN0b25w
	tF0XaBt+HVK1+oSVgCZuoiXeWex1NTvKa5R9Oj80CEjp417axZxniLxYqE6ci8Uv6dXDnDSybSi
	lKOlHdtuKTkXRsulslgSLAdcf0koWLhY=
X-Received: by 2002:a05:6512:b11:b0:5c7:7a12:88d3 with SMTP id
 2adb3069b0e04-5c77a1289e3mr315256e87.4.1798742544751; Thu, 31 Dec 2026
 10:42:24 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2437768.ElGaqSPkdT@rafael.j.wysocki> <1978286.tdWV9SEqCh@rafael.j.wysocki>
 <bd737336-a27f-dc47-46f7-c21e8946b04a@linux.intel.com>
In-Reply-To: <bd737336-a27f-dc47-46f7-c21e8946b04a@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 31 Dec 2026 19:42:12 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ijqio+SSZmx4xCNnqOkqZ_QEJf0RoNwh8=uEsaKGAT1g@mail.gmail.com>
X-Gm-Features: Aa3M54rVXhck93CiyvBK0SHKV-UWtkcSKvNX5iS_mJD4DEGE3bWD9Pmn_T6ve6k
Message-ID: <CAJZ5v0ijqio+SSZmx4xCNnqOkqZ_QEJf0RoNwh8=uEsaKGAT1g@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PCI <linux-pci@vger.kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Linux ACPI <linux-acpi@vger.kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Mika Westerberg <westeri@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

On Wed, Dec 30, 2026 at 1:12=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Mon, 28 Dec 2026, Rafael J. Wysocki wrote:
>
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > Even though acpi_bus_scan() is required to be called under
> > acpi_scan_lock, acpiphp_enable_slot() calls it without that
> > lock by mistake.
> >
> > Address that by making acpiphp_enable_slot() use a new function
> > called acpi_scan_lock_acquire_sysfs(), defined by analogy with
> > lock_device_hotplug_sysfs(), for acquiring acpi_scan_lock.
> >
> > Using plain acpi_scan_lock_acquire() in acpiphp_enable_slot() might
> > cause it to deadlock with acpiphp_unregister_hotplug_slot() that runs
> > under acpi_scan_lock and acquires the kernfs lock of the "power" slot
> > attribute in sysfs that is held when acpiphp_enable_slot() runs.
> >
> > Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory=
 leaks")
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
> >  drivers/acpi/scan.c                |   11 +++++++++++
> >  drivers/pci/hotplug/acpiphp_glue.c |   19 ++++++++++++++++---
> >  include/acpi/acpi_bus.h            |    1 +
> >  3 files changed, 28 insertions(+), 3 deletions(-)
> >
> > --- a/drivers/acpi/scan.c
> > +++ b/drivers/acpi/scan.c
> > @@ -7,6 +7,7 @@
> >
> >  #include <linux/async.h>
> >  #include <linux/auxiliary_bus.h>
> > +#include <linux/delay.h>
> >  #include <linux/module.h>
> >  #include <linux/init.h>
> >  #include <linux/slab.h>
> > @@ -59,6 +60,16 @@ void acpi_scan_lock_acquire(void)
> >  }
> >  EXPORT_SYMBOL_GPL(acpi_scan_lock_acquire);
> >
> > +int acpi_scan_lock_acquire_sysfs(void)
> > +{
> > +     if (mutex_trylock(&acpi_scan_lock))
> > +             return 0;
> > +
> > +     /* Avoid busy looping (5 ms of sleep should do). */
> > +     msleep(5);
> > +     return restart_syscall();
> > +}
> > +
> >  void acpi_scan_lock_release(void)
> >  {
> >       mutex_unlock(&acpi_scan_lock);
> > --- a/drivers/pci/hotplug/acpiphp_glue.c
> > +++ b/drivers/pci/hotplug/acpiphp_glue.c
> > @@ -982,19 +982,32 @@ void acpiphp_remove_slots(struct pci_bus
> >   */
> >  int acpiphp_enable_slot(struct acpiphp_slot *slot)
> >  {
> > +     int ret;
> > +
> > +     /*
> > +      * Ensure proper synchronization with ACPI device enumeration and
> > +      * hotplug, but avoid deadlocking with acpiphp_unregister_hotplug=
_slot()
> > +      * invoked via acpi_device_hotplug() and acpi_pci_root_remove().
> > +      */
> > +     ret =3D acpi_scan_lock_acquire_sysfs();
> > +     if (ret)
> > +             return ret;
> > +
> >       pci_lock_rescan_remove();
> >
> >       if (slot->flags & SLOT_IS_GOING_AWAY) {
> > -             pci_unlock_rescan_remove();
> > -             return -ENODEV;
> > +             ret =3D -ENODEV;
> > +             goto unlock;
> >       }
> >
> >       /* configure all functions */
> >       if (!(slot->flags & SLOT_ENABLED))
> >               enable_slot(slot, false);
> >
> > +unlock:
> >       pci_unlock_rescan_remove();
> > -     return 0;
> > +     acpi_scan_lock_release();
> > +     return ret;
>
> Hi Rafael,
>
> Is this enough or is there similar problem with pci_rescan_remove_lock
> wrt. remove so should both locks do the trylock-delay dance?
>
> Quoting LLM analysis:
>
> "v3 fixes only the wait for acpi_scan_lock. After getting it, both
> function still block in pci_lock_rescan_remove() with the kernfs active
> reference of "power" held:

Even so, I'd rather limit this particular series to acpi_scan_lock,
since the underlying issue is the missing acpi_scan_lock locking in
acpiphp_enable_slot().

>     CPU0: power_write_file() [active ref]
>             acpiphp_enable_slot(): acpi_scan_lock taken
>               pci_lock_rescan_remove()                      waits for CPU=
1
>     CPU1: remove_store() of a bridge above the slot
>             pci_stop_and_remove_bus_device_locked()         rescan lock h=
eld
>               pci_remove_bus() -> pcibios_remove_bus() -> acpi_pci_remove=
_bus()
>                 acpiphp_remove_slots() -> acpiphp_drop_bridge()
>                   cleanup_bridge() -> acpiphp_unregister_hotplug_slot()
>                     pci_hp_deregister() -> pci_hp_del() -> fs_remove_slot=
()
>                       sysfs_remove_file("power")            waits for CPU=
0"
>
>
> I'm preparing similar series to fix sysfs writes vs remove deadlocks usin=
g
> trylock + small delay similar to your approach so alternatively I could
> base my series on top of yours and add acpiphp rescan trylock fix into my
> series so we don't need to agree on how to trylock pci_rescan_remove_lock=
:

Sounds good to me.

> 554dd9241d03 (pci-sysfs-rescan-deadlock) PCI/IOV: Avoid deadlock between =
sriov_vf_msix_c$
> 083e3a65bb4e PCI/IOV: Avoid deadlock between sriov_numvfs write and devic=
e removal
> 91b907013030 PCI/sysfs: Avoid deadlock between rescan and device removal
>
>
> >  }
> >
> >  /**
> > --- a/include/acpi/acpi_bus.h
> > +++ b/include/acpi/acpi_bus.h
> > @@ -639,6 +639,7 @@ static inline bool acpi_bus_can_wakeup(a
> >  #endif
> >
> >  void acpi_scan_lock_acquire(void);
> > +int acpi_scan_lock_acquire_sysfs(void);
> >  void acpi_scan_lock_release(void);
> >  void acpi_lock_hp_context(void);
> >  void acpi_unlock_hp_context(void);
> >
> >
> >
> >
