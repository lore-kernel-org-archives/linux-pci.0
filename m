Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518393;
	b=jdjxqjVam6cCV7roaVDUYzzDGhoK/DqmDzGVPxF5znwBZ05SCRm6MVyKfzG8jVIVIp3V
	 2ZtCmkD9mVciVzJeFJEEplJCZBclVxu7YaPW3zH8h2AOSnJ8/9TXlf1fHpLERNMu2B2dG
	 3+kvc40tEpzZBny23n6RINI+lO1dnYPo4ZUzGF76miy7Evi3BTPcd1z2rQn4/CBqJ+AMg
	 wZaHwcXVWtTGx6liHXnrWVc6jMhsyzpZ15MUAsN1dYKGLUoDLFbN9jbx9yAHcqBiovzOr
	 SWSEOAy2mzi8abt15w8TtZeaqYGUZCyLvzldhZUIzTaj7IgADnCkBCxuu4Xed9XEfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518393;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZZl3w6L0GUV3XdChLtFeP0pItjj8gSRCIf/T9WR4aaU=;
	b=k/3GqYdted3ed6Pt0qq3jIheI5D2oD5tugXKWLupduEobUqUGNJpzWot4r3JBvD4iqPf
	 tPnbV5Z8ziFhmx/5QK4biXWmPDlDuVL90WK4ZxzDaw6NFDWr5jgoB35K46b90oKIkbOGo
	 wwCIY98g4ulwCQ6UYO8VeahiwsizQ3TkIlhFr0/Glv0HzyyOrdOcp4PcI85ymK1cprJag
	 3B8zQL2W1C1sXnyEYj2BFeWRQCWIIaemQIG7/NXopddRGwc7L79y/A+AwRypOxEWWMl/w
	 AmxVElZKs249tvMFTFqMQmg9xrh5uJ8vjeY6y33R0q0PTZD1awaCuYm2etRnvKsFWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91AB606A329
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 14:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D401F0156A;
	Thu, 17 Dec 2026 14:39:49 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus
 Reset
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261217000035.fkonayjs2xwurggq@pali>
References: <20261216234135.270591-1-rosenp@gmail.com>
 <20261217000035.fkonayjs2xwurggq@pali>
Date: Thu, 17 Dec 2026 20:09:45 +0530
Message-Id: <179751838585.62896.1416027327664143975.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5200;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=zhogdTbWaIXOv/kMZ8Qw/2+4GGgvaXeInQDyyxRtijg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI/Q1qnoBh+HMZShvcY7mHtowzNDR743Cq8Gbt
 xyQGQ/z8lOJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayP0NQAKCRBVnxHm/pHO
 9RyxB/9jlOgg2z2iAIloJlVBP8TPPaW61PNT2HxGT5dlaYPlduLpHoq8P91rVif64W8lf20zqS8
 TuXyJapf0vA5VDApM+Adqe83auJLXXYbokh1F7bUVydcnawfWPvyA1QS0le8Zf6hcsM7/bMig/j
 ZaFHDacrJiJw5Eh7hGbpRPvw+b2s7+DQs/dx4ExZ28ABINXTumXSU3MrHP/iAgJwYhnyq1HTHB4
 7sebvkOA0plUVDziObwFkSkjjeNCv16+8gEfiD99c51Vggw4f+Ryu/bZt3IuA35PkqIY22AipXN
 iXsE2TAZumsOHbgiHEWlA52WHLFyL/2maW5CjTgkgPN9IRms
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-17 01:00 +0100, Pali Rohár wrote:
> On Wednesday 16 December 2026 15:41:35 Rosen Penev wrote:
> > A Secondary Bus Reset of a Root Port makes the emulated bridge put the
> > link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
> > fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
> > return to their boot ROM on PERST# or power-on, so once their firmware
> > has run, the driver can't be bound to them again until the board is
> > rebooted. A "bus" reset is the only reset method these devices have.
> > 
> > When the port has a reset GPIO, also assert PERST# for as long as
> > PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
> > bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
> > pci_bridge_wait_for_secondary_bus() then waits for the device to come
> > back, as after any bus reset.
> > 
> > Config writes run under pci_lock, a raw spinlock, so do this only when
> > the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
> > reset GPIO at all, keep the hot reset alone.
> > 
> > Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
> > MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
> > reset method is "bus") and binding mwlwifi again: without this patch the
> > driver times out waiting for the boot ROM every time, with it the
> > firmware loads again every time on either radio.
> > 
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> > Changes in v4:
> > - Drop the core patches ("PCI: Save Root Port state before resetting it
> >   with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
> >   instead of implementing reset_root_port(), drive PERST# from the
> >   emulated bridge's Secondary Bus Reset bit, since PERST# resets the
> >   device below the port rather than the port itself (Bjorn).
> > - Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
> > - v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com
> > 
> >  drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
> > index 4e9544d61622..b08c1aa42b12 100644
> > --- a/drivers/pci/controller/pci-mvebu.c
> > +++ b/drivers/pci/controller/pci-mvebu.c
> > @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
> >  
> >  	case PCI_INTERRUPT_LINE:
> >  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> > +			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
> >  			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
> > -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> > +
> > +			if (reset)
> >  				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
> >  			else
> >  				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
> >  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> > +
> > +			/*
> > +			 * Some devices only fully reset on PERST#, so hold it
> > +			 * for as long as the Secondary Bus Reset is set. Config
> > +			 * writes run under pci_lock, so only a reset GPIO that
> > +			 * can't sleep is usable here.
> > +			 */
> > +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> > +				gpiod_set_value(port->reset_gpio, reset);
> >  		}
> >  		break;
> >  
> > -- 
> > 2.56.1
> > 
> 
> NAK.
> 
> This is mixing two completely different type resets.
> 
> PCI_BRIDGE_CTL_BUS_RESET is triggering the Hot Reset, which is Non-Fundamental Reset.
> PERST# pin is triggering the Warm Reset, which is Fundamental Reset.
> 
> The emulated bridge is implementing the PCIe Root Port and so its config
> space should conform to the PCI Bridge. It should not trigger the Warm reset.
> 

This is not set in stone. Technically speaking, PERST# belongs to a Root Port
though the base spec or CEM is not clear in defining it, but we do place the
PERST# signal in the Root Port devicetree nodes.

But I do agree with you that this is not the *best place* to handle PERST#.
Unfortunately, we do not have hooks in the PCI core to handle PERST# so far.

> If you have a problem with particular endpoint device, which requires
> the PERST# reset, then it is either an issue with the endpoint device or
> with endpoint driver. Afaik mwlwifi driver is not part of the linux
> kernel and when I saw it in the past it was in bad shape, so I would not
> be surprise if it does not work correctly with different types of
> resets. If there is an (HW) issue with device and the Non-fundamental
> reset is not enough, then the device driver should trigger the
> fundamental reset. And not misusing the controller driver for triggering
> the fundamental reset when non-fundamental was requested.
> 

FYI: Most of the controller drivers handle PERST# on their own. There is a
pwrctrl framework which is supposed to handle PERST# along with power to the
downstream devices, but most of the controller drivers parse PERST# on their
own. And since we do not have shared GPIO functionality, it becomes problematic
to use PERST# in pwrctrl drivers.

- Mani


