Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277822;
	b=SKg9z4pVlwtFMzVyOs1wvS+n0nUp20wnkM79mNAeghkS0bIf97o/jZF2VD2gino3vEAN
	 Za4I1Cxp8pJOplmbPhLoDhBQotxoybmZsuQAJACE8WhZRC8cgcYMLJ8fCfLdNtL/0AkX9
	 pn7BC5tYkHHYYAdZ35s9VPSWkOvk+TcpDcM3uD+9zi3V2OhU/D73Ik8LjidKzAN/OLJUA
	 gK8VWU5niZsXJli0eTLmeYY+9au9/8UB6UlwhOrDPnDV4L449Hu4MZgVwPb7G1ZeaDXNv
	 VqM9ukWHUKauF/nEsZoZXVNWANEHGK1asB1KNWCWwDnQm7L8ak631gdB1uqlft5RS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EjguFUvjj7NkWrpDEuecCXM2lealqgCa2OOJPVpiRTU=;
	b=i8Tv0NVxlVGDqOElauCSFZ1uzHJs4oXp3lNn712WjjEmlyGDOLYsWy000sbe3BqzIZMx
	 8BBo601xClKLxJSuvlaH60e6N91Wn4otNTGAkcl+xKe0IU3Nc3STyUz4dCPGo4gdlEskt
	 ynBz3foVcIbnh2BW7qXa8Ofhvnyschf+o2rtiKM070koDpHIqPwCxa9IoPKPIZYHsZDrL
	 pUh3lQQq8O0XTLbaBYfA/H4o+zz7jwdR0jY7evL5wK6es59ifHMZ5ShH1Vw9Ze66p+NqT
	 wAA/itgk7mU20Lv48azDW7ffS8j4L8YinoQyu//JNZFah3y45wu46uIJrKyCc3KvIrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpGxB4Gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2971E606A331
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpGxB4Gt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808371F01565;
	Mon, 14 Dec 2026 19:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277821;
	bh=EjguFUvjj7NkWrpDEuecCXM2lealqgCa2OOJPVpiRTU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fpGxB4GtaVWSjmdTL2PUSMDCy2y+t7m+zHYFSsNS/x8q5OMZMQYA0Qz11Kd4O8ziw
	 C5/aXsXyRx+rcan/WnZo+yZ8/tzxq5XTs7nLQAV4HReBLbNQH6GV+iKf3xTlTwMgjU
	 8mrsVhPJHTH0vkTFUF4pM4uzA5nmIc/hKJNBVf+PYEMgxPGsNjvbdaMBmGI1f0JYTs
	 1rxdvz0NIJiL5ZF9RCkExhHoe6CpXf8uk4pdX71R7Rchc+Z93g+2dwOmqyI6NgTmTZ
	 9q/VCxCE6D6lwFwS4tg3S/B88ECkykFaWlsLNeVMTC0hjzCma0I/A4lEuf31pghRLr
	 H7Dzki45CoL8A==
Message-ID: <sashiko-outbox-269383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/16] PCI: Add iterators for devices and resources
 in bus windows
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-15-ilpo.jarvinen@linux.intel.com>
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
Date: Mon, 14 Dec 2026 19:50:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: unsynchronized dev->subordinate access in
  pci_bus_next_window_dev()
--

commit 676c737c5347a806836a3daa91f2ce98721be565
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Add iterators for devices and resources in bus windows

This commit adds pci_bus_for_each_window_dev() and
pci_bus_for_each_window_resource() to iterate over devices on a bus and
behind its transparent bridges, along with their resources in a given bus
window.

> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed53436d3e..c44a949ce06b2 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c

[ ... ]

> @@ -490,6 +491,41 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*=
cb)(struct pci_dev *, void *
>  	__pci_walk_bus(top, cb, userdata);
>  }
> =20
> +/* Return the device after @dev for pci_bus_for_each_window_dev() */
> +struct pci_dev *pci_bus_next_window_dev(struct pci_bus *bus,
> +					struct pci_dev *dev)
> +{
> +	struct pci_dev *child;
> +	struct pci_bus *b;
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +
> +	if (!dev)
> +		return list_first_entry_or_null(&bus->devices, struct pci_dev,
> +						bus_list);
> +
> +	if (dev->transparent && dev->subordinate) {
> +		child =3D list_first_entry_or_null(&dev->subordinate->devices,
> +						 struct pci_dev, bus_list);
> +		if (child)
> +			return child;
> +	}

[Severity: Medium]
Can dereferencing dev->subordinate here use-after-free the subordinate
struct pci_bus when callers hold only pci_bus_sem?

pci_bus_for_each_window_dev() documents pci_bus_sem alone as sufficient,
without pci_rescan_remove_lock.  During concurrent removal of a transparent
bridge, pci_remove_bus() drops pci_bus_sem before freeing the subordinate
bus while dev is still on bus->devices with dev->subordinate set:

CPU0                                CPU1
pci_remove_bus_device(dev)
  pci_remove_bus(sub)
    down_write(&pci_bus_sem)
    list_del(&sub->node)
    up_write(&pci_bus_sem)
    device_unregister(&sub->dev)
      release_pcibus_dev()
        kfree(sub)
                                    down_read(&pci_bus_sem)
                                    pci_bus_next_window_dev(bus, dev)
                                      if (dev->transparent &&
                                          dev->subordinate)
                                        list_first_entry_or_null(
                                          &dev->subordinate->devices, ...)
                                          <-- use-after-free
  dev->subordinate =3D NULL
  pci_destroy_dev(dev)

Separately, dev->subordinate is read twice without caching or READ_ONCE(),
so the unlocked dev->subordinate =3D NULL store in pci_remove_bus_device()
between the check and dereference can cause a NULL pointer dereference.

During bus rescan, pci_alloc_child_bus() also stores bridge->subordinate
without pci_bus_sem or release ordering after bridge is already on
parent->devices, so on weakly-ordered architectures a reader can observe
dev->subordinate before child->devices is initialized.

Either dev->subordinate publication and teardown need to be synchronized
under down_write(&pci_bus_sem), or the iterator needs to require
pci_rescan_remove_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D14
