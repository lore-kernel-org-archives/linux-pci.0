Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411755;
	b=4/knKHWAbDT+rTQOoeSap//6//m+VwAMiOG/OWJMASYuFf1sVQ1GlRZAjS7xJ6P2rR+D
	 e6O0pI0z6J5azOpPuLEEmThHhOF11iKYktZt4jFVs4dl/k1dK4PW5O5q4JEfaHmqQcocB
	 C7HXwkuvUUtWb4Agm0zY9G1CBw/W/eZabpbut77+1AJAssYQT0UryRP1HxgOwWGD/RQTs
	 mrkhW4bCxu30EsaRf/RShEr22fdW+Odk82HbIBdkEvmx5q4Ne5dr8tb1wfvWGkTwWEkxk
	 65KzZyBC+/0LI6SpY6VJALZlRZA08vBln76sxlYJRbyf4n66Khw2bs6JopPU0TVVXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411755;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LLcdrpWVWinmNn1CFdggf4SOAQRXtTefiKHhhlBxUDs=;
	b=SZ+UAAosQJjMWTWKn9LiFJwrziNGtliuGbSo8liVUkCeqqxOvlYcw8M2lUjBgZS2EB1p
	 X6Dq8M8KisMCTjeBy9j/hCh1qOP/PC0amFkhdnHQJBkW7s5TrUs5PdgNxcYC1wmms8caY
	 xmbEFP/OfuX7pC8Ht7sR/XAmISWTypfwz0Sm/IA5UT3bNC1BihPUoHMn+qA0Q95lFtwCm
	 ZwedPujOmGXNaYoRiH3wlBmb6L17ngIrHSyhdA1t8mg1dcRKVubP264Q73WQhVYjf9DsJ
	 aUQf25agRIZX+lVJWP/G963AXp+tzdZoxAOAheCIbaVN0Z9bpweVbKa2FwNX9BYD2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGeuD7nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEF6606A31F
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 09:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGeuD7nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1711F0156B
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 09:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411755;
	bh=LLcdrpWVWinmNn1CFdggf4SOAQRXtTefiKHhhlBxUDs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NGeuD7nhXeWbjzIPHCdDokqRqQRc8uEjQAEl/G77mbB8YowUio+yqYnOCPTNFdve2
	 BEAuRaCtku4KkIq4uqxJ1ixrpK2IYCWmAUsuvVj76kIzyJcrBSqRuYz5dLS7fBcOa2
	 M3bWTcbZPntV601tyoaAsnn9A85CF807nCWLKUkqwP+7cmQKpaqW9Ww19iPUFco6Tk
	 cBzlO2JLbxyt/8y3U/+1vHTMOM+cfyeYzVVxxjnby3ppQm0Pzt3dYX+PccsPZWBFHW
	 4/gIcR8uQ3uoJ2kYu7Ak28u9ap4GyaK1eo4F7effhX2nOxwIxpn5FMqJ0Z1QZcZWUQ
	 ylxaH800GhJVg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1172077e87.0
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 01:02:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVAQNwBWJDLV39s6Mji0YH2vgDwqShFAW+BRgP1O9QrFf8tDwTvinGmFhpJB113i4+1IYhYJLqhk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH80paiFWx1gYIRwlhfpbZMjgc6P4qNstmWzzWN2Ef4A6m1LCWp
	09gqPcdXZacfCAuAIlzhPitrFErF7kDvin+ZwZ30j0VXuENeyPsjIc/C/U4qPmYO/rsXqI4ujU3
	3ZjuNd6wAmnmIQiD94T7Q6WRRe1z8aqM=
X-Received: by 2002:a05:6512:608a:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c54dd338b0mr373485e87.32.1797411753464; Wed, 16 Dec 2026
 01:02:33 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9719582.CDJkKcVGEf@rafael.j.wysocki> <20261215224440.GA2620561@bhelgaas>
In-Reply-To: <20261215224440.GA2620561@bhelgaas>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 10:02:21 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gDHiMq_tDbQOVSQ0DbBNixxs9VWoFcpLwp6qwFDCNoQg@mail.gmail.com>
X-Gm-Features: Aa3M54pZsPgSGynPSGHg0c-WprrUGYf2_DKKgOSWIZcvPlAu8hX3xzOtFOHBzmE
Message-ID: <CAJZ5v0gDHiMq_tDbQOVSQ0DbBNixxs9VWoFcpLwp6qwFDCNoQg@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] PCI: acpiphp/ACPI: scan: Add requisite locking to acpiphp_enable_slot()
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux ACPI <linux-acpi@vger.kernel.org>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Maximilian Luz <luzmaximilian@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Benjamin Tissoires <bentiss@kernel.org>, 
	x86 Platform Driver <platform-driver-x86@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Linux PCI <linux-pci@vger.kernel.org>, Mika Westerberg <westeri@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:44=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org>=
 wrote:
>
> On Tue, Dec 15, 2026 at 03:14:22PM +0100, Rafael J. Wysocki wrote:
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > Even though acpi_bus_scan() is required to be called under
> > acpi_scan_lock, acpiphp_enable_slot() calls it without that
> > lock by mistake.
> >
> > Add the requisite locking to acpiphp_enable_slot().  To avoid similar
> > mistakes in the future, also add lockdep assertions regarding
> > acpi_scan_lock to both acpi_bus_scan() and acpi_bus_trim().
> >
> > Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory=
 leaks")
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
> >  drivers/acpi/scan.c                |    4 ++++
> >  drivers/pci/hotplug/acpiphp_glue.c |   15 ++++++++++++---
> >  2 files changed, 16 insertions(+), 3 deletions(-)
> >
> > --- a/drivers/acpi/scan.c
> > +++ b/drivers/acpi/scan.c
> > @@ -2797,6 +2797,8 @@ int acpi_bus_scan(acpi_handle handle)
> >  {
> >       struct acpi_device *device =3D NULL;
> >
> > +     lockdep_assert_held(&acpi_scan_lock);
>
> I'd be happy to apply this patch only via the PCI tree, as long as
> adding the lockdep assertions wouldn't break surface3-wmi if this
> patch gets to mainline before the surface3-wmi patch does.  Let me
> know what you prefer.

Sashiko found problems in the surface3-wmi patch which need to be
sorted out, so let me send a v2 of the $subject one without the
lockdep assertions.

I think that fixing the ACPIPHP locking is far more important than
anything else in this patch series.

> If you want to take both via ACPI, that's fine too.  Previous
> acpiphp_glue.c commits have used subject lines like this:
>
>   PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
>
> Acked-by: Bjorn Helgaas <bhelgaas@google.com>
>
> >       /* Pass 1: Avoid enumerating devices with missing dependencies. *=
/
> >
> >       if (ACPI_SUCCESS(acpi_bus_check_add(handle, true, &device)))
> > @@ -2837,6 +2839,8 @@ void acpi_bus_trim(struct acpi_device *a
> >  {
> >       uintptr_t flags =3D 0;
> >
> > +     lockdep_assert_held(&acpi_scan_lock);
> > +
> >       acpi_scan_check_and_detach(adev, (void *)flags);
> >  }
> >  EXPORT_SYMBOL_GPL(acpi_bus_trim);
> > --- a/drivers/pci/hotplug/acpiphp_glue.c
> > +++ b/drivers/pci/hotplug/acpiphp_glue.c
> > @@ -982,19 +982,28 @@ void acpiphp_remove_slots(struct pci_bus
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
> >  }
> >
> >  /**
> >
> >
> >
