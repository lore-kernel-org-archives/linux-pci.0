Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096013;
	b=dfyVfnjTZiZH9WU9N/UbXR3AwPf7r7mIvF8ikn4a7DRXlY0caqbtDcxNpthgKtU046tg
	 BDEoKJdcIB253vg1wJzaSB/Szrk1LYfHRPqMsph+RA/W0a/rNpvEJct5R+aYsRC+xvZak
	 9eVKhcDLr9f/cYpomB0q9I8v7s6m+9mETJbhHUdUKUzFS3r6nz2wLewhoeU1rtdSWtYbJ
	 qI4w4t4D8nw71AlUsKoaOHHCSiGDO2rJwm+ch/wCzuL//OeMkv45Hz5qg9sgIJVehW2H+
	 vo+boYP6A9kUx25TIL7PT4yENSssKTMpq6AIW3Is00bjfDE80hyOkjXTWzZ/DA9Ib5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VVtW0pfrAGxLML1Z9412wi7+PAVoeHjPThAz4FzaE0s=;
	b=1IgRehHF7qe8Bnzza1WpBAsk2FnZzmo1oKvc72qLaTGwEq52skPfHNkSQC2b6rSjvbVD
	 vjb05/15Buv6i4ruDpNdziGABJuOfqrz9CpMRlhKw/bZ5BZWg81ZGGKiGtOCOf+MJXh8W
	 JB46PPTjcsSc+eAODsE8rzCtMs3yqUEiHZFYFcyZO+btl+5CBGcCl5A9/HfSTbsJwyMZR
	 wzWYreVbQq11xijGW35Baadx/KDxbDT0ROFke5vX3PwmV9tN6ntgN84x5m5rZ4Tc5PEAf
	 e7UeQLFj8RI2uCmhWtfJDnnqxfyU3YcSEd1aFzNsQtyll+r6S+/T0fIn/JQbd02bBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XHhFQW/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA25E606A31A;
	Thu, 24 Dec 2026 07:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHhFQW/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E601F000DA;
	Thu, 24 Dec 2026 07:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096013;
	bh=VVtW0pfrAGxLML1Z9412wi7+PAVoeHjPThAz4FzaE0s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XHhFQW/qvun9vNmohFS4RSVj7r5K8/XZios8O2W64IHZ6H4FSF+gmKvodxJzqDGLX
	 gNzDAVlZeUaXMW03QyVNi1XVo2vTg4O/0X2uI6gE91qSQyaBPdkawxLaA3dU8oKd4J
	 xhmNDDaJ5KrhNVBVuUMaYyz9L2hJj3cgVfxWqo+J9b/v7N7klyJ/3RnMRFJnGLCob3
	 ltjcyPLuQVp0Vkmaa6ReHVwxDNHVLNC0DLcge2N6OSGe/g9F++/prPDqvpskYEuqdg
	 ZZ6MgrTHNgFPZ6NVTzRmPi5fSCLeruhbDEGspnhMJy0kNM+6Xa7rA5x+eGKls1Mv4M
	 Hu02tGkJPeofA==
Date: Thu, 24 Dec 2026 12:36:46 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI/portdrv: Don't clear bus mastering on ports
 without services
Message-ID: <ayzAKeyl4mzzkDAO@debian>
References: <20261221-portdrv-keep-bus-master-v2-1-455105fdf40b@oss.qualcomm.com>
 <sashiko-outbox-281431@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281431@kernel.org>

On Mon, Dec 21, 2026 at 10:12:18AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] PCI/portdrv: PCI_COMMAND and pci_dev bitfield race with
>   pci_enable_bridge()
> - [Low] PCI/portdrv: pci_set_master() still called on no-IRQ hotplug
>   ports
> --
> 
> commit bfe0f1c9b28f8a8421901cbd48451d06743a2e11
> Author: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
> 
> PCI/portdrv: Don't clear bus mastering on ports without services
> 
> This commit moves pci_set_master() after pcie_init_service_irqs() and drops
> pci_clear_master() from the no-services path in pcie_port_device_register(),
> so probing a port without services does not disable bus mastering for
> downstream devices.
> 
> > diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> > index f1beb440a3dce..0bf80f26c1455 100644
> > --- a/drivers/pci/pcie/portdrv.c
> > +++ b/drivers/pci/pcie/portdrv.c
> > @@ -338,7 +338,6 @@ static int pcie_port_device_register(struct pci_dev *dev)
> >  	if (!capabilities)
> >  		return 0;
> >  
> > -	pci_set_master(dev);
> >  	/*
> >  	 * Initialize service irqs. Don't use service devices that
> >  	 * require interrupts if there is no way to generate them.
> 
> [Severity: Medium]
> Can removing pci_set_master() before pcie_init_service_irqs() race with a
> concurrent pci_enable_bridge() on PCI_COMMAND and struct pci_dev flags?
> 
> Previously, dev->is_busmaster was already 1 during pcie_init_service_irqs(),
> so a concurrent downstream pci_enable_device() -> pci_enable_bridge()
> returned immediately.  Now pci_is_enabled(dev) is true while
> dev->is_busmaster is 0 throughout IRQ vector setup, and pci_enable_bridge()
> takes no lock on the bridge (and PCI devices do not set need_parent_lock),
> so it can call __pci_set_master() while pcie_init_service_irqs() runs
> pci_intx():
> 
> CPU0                               CPU1
> pcie_port_device_register()
>   pcie_init_service_irqs()
>     pci_alloc_irq_vectors()
>       ...
>         pci_intx()
>           read PCI_COMMAND (BM=0)
>                                    pci_enable_bridge()
>                                      __pci_set_master()
>                                        read PCI_COMMAND
>                                        write PCI_COMMAND (BM=1)
>                                        dev->is_busmaster = 1
>           write PCI_COMMAND (BM=0) <-- clobbers PCI_COMMAND_MASTER
> 
> If pcie_init_service_irqs() then fails and jumps to out, pci_set_master()
> never runs, leaving PCI_COMMAND_MASTER clear in hardware while
> dev->is_busmaster stays 1 and blocks future pci_enable_bridge() calls from
> re-enabling it.
> 

This is real. I think you need to go back to the v1 approach, but read the
COMMAND register manually instead of relying on the 'is_busmaster' bitfield:

```
diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index 32fc623dd410..4e4ee7b7f470 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -332,6 +332,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
 {
        int irqs[PCIE_PORT_DEVICE_MAXSERVICES];
        int status, capabilities, i;
+       u16 cmd;
+       bool bme_set = false;

        /* Enable PCI Express port device */
        status = pci_enable_device(dev);
@@ -343,7 +345,10 @@ static int pcie_port_device_register(struct pci_dev *dev)
        if (!capabilities)
                return 0;

+       pci_read_config_word(dev, PCI_COMMAND, &cmd);
+       bme_set = !(cmd & PCI_COMMAND_MASTER);
        pci_set_master(dev);
+
        /*
         * Initialize service irqs. Don't use service devices that
         * require interrupts if there is no way to generate them.
@@ -374,7 +379,8 @@ static int pcie_port_device_register(struct pci_dev *dev)
         */
        if (!capabilities) {
                pci_free_irq_vectors(dev);
-               pci_clear_master(dev);
+               if (bme_set)
+                       pci_clear_master(dev);
        }

        return 0;
```

This way, the issue reported in v1 would be gone. v1 Sashiko report also pointed
out a race condition with pci_clear_master(), but that's a pre-existing issue
and not necessarily introduced by v1 patch. So that comment can be ignored.

And we cannot just skip clearing BME when there are no services registered as
suggested by Sashiko also. Because, when there are no services *and* there are
no client drivers calling pci_enable_bridge(), then leaving BME set on the
bridge can create a security hole.

> There is also a data race on the 32-bit bitfield word in struct pci_dev
> shared by is_busmaster, msi_enabled, and msix_enabled: concurrent writes
> from __pci_set_master() and MSI/MSI-X setup or teardown can lose updates to
> msi_enabled or msix_enabled, causing pci_irq_vector() to return the wrong
> IRQ or -EINVAL and pci_free_irq_vectors() to skip teardown and leak IRQ
> descriptors and dev->msix_base.
> 

This is also a pre-existing issue which gets triggered obviously by this patch.
A concurrent access to bitfields will always result in a race since the compiler
does RMW to write any bitfield. 'struct pci_dev' has many such bitfields and
they are accessed without any lock.

Even though the race would be gone with my above diff, a proper way to avoid
this issue entirely would be by converting the whole bitfields to bitmap and
using the existing accessors in bitmap.h.

But that's out of scope of this patch and is a major rework on its own.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
