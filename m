Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527424;
	b=PNyxwjay7eKAMwV9oaKaigXQTw/ejrvYv19zNpd0L8MCrFRMiSP5JDQYs53+Itx9UGZO
	 BiPT5nwmXoluR/FqQnO32ooZLRx/UJYsMbXT9YZf3al1+y5e1Cb3CRFvI0g3FxGCYNmQk
	 LaAdAB2IE6DMk8scOCX8VcDSaVKJEwZ4eRg4x1RMdJqv8QpQ7JCsHVI28yD4Y4rAuqzjs
	 Yeu4JRkvjNt12c35XaTw2d/qUf2YU4izVGR6tJP7OleywzwM03DQoUBgfDhHiQqFF00my
	 N+AaihZTwx0qizZsXVyn6vykIL/N2VUnuqt6DnKDpX4knIS3R2W31mnLqktWvaGa1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527424;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=QsesEmlth2eGlhnzmBlqO1NqpBeTZHmVnO2Vbw5ZYFo=;
	b=nq1B0v/kY0raK9zrGKC2b9i/s82jVfwCQ1DeRHyIsf173fLkJTzV7sUq0OjnV5DjJO7C
	 gkIu2sAAZG7mVEDS2yDlw65a2nGKUtja74NK/UvYoxyM/Ren8YHCXVq1TA18JK+5BjuHy
	 ALXdU0oLreETGjgoD9hNVRf/KQ/mRWrMEmsC+RF0GOOA6R0FzvGVaEBopUFPuDhJPPd3W
	 tB5qobFAQmQqbL4p+t1fdxupPixtHuCXIL6TD9I+MxfnLeQGRqaeuEa/6ASmsaF82HWRC
	 trNEAhiO1SeUtyaJFYhr7YrLuue/NHROydvA4jpjpmbigNw0GXBfe3SGTHGuHAYZB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzbbQ2u1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCDB606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzbbQ2u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAF61F000D9;
	Thu, 17 Dec 2026 17:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527424;
	bh=QsesEmlth2eGlhnzmBlqO1NqpBeTZHmVnO2Vbw5ZYFo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EzbbQ2u1PF18lnHWvAqOp6qQxaHB8E3QxDIz/pcbtCGzoOAVLhsV+FLeLLlI3Yh7w
	 Bkq2HtfvSgZUs5PQZPyJczvBB+go6Eu0q4QE5NX9qLu0Mg5H0iPdPlvqdl7bEHbVg2
	 UWhoe4XkBmwt2LiqqSH8Y+rRL8/4CvJ2RJ8JZwIi+kFvCyVgdopRIfew+v+X6kmPh2
	 zh8b3moOf0Yt/99Qy5K9AkWjdcvZwFMNKwcejxsPUw2I/ohYlD2D3/U97xFoz0ga/C
	 fFWeV4dHshzFFMAPspCj/fAOp3eeZV4G2J51gdweLXvEhJWPfXYK40ufquCoNZCh2e
	 fs3amqdBANycA==
Received: by pali.im (Postfix)
	id ECC8551B; Thu, 17 Dec 2026 18:10:20 +0100 (CET)
Date: Thu, 17 Dec 2026 18:10:20 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Message-ID: <20261217171020.uiw4t7n3rphrdqxf@pali>
References: <20261216234135.270591-1-rosenp@gmail.com>
 <20261217000035.fkonayjs2xwurggq@pali>
 <179751838585.62896.1416027327664143975.b4-reply@b4>
 <20261217150842.ggevczlhp7jvzen4@pali>
 <ayQN7aYRt60_L1ex@debian>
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
In-Reply-To: <ayQN7aYRt60_L1ex@debian>
User-Agent: NeoMutt/20180716

On Thursday 17 December 2026 22:18:09 Manivannan Sadhasivam wrote:
> On Thu, Dec 17, 2026 at 04:08:42PM +0100, Pali Rohár wrote:
> > On Thursday 17 December 2026 20:09:45 Manivannan Sadhasivam wrote:
> > > On 2026-12-17 01:00 +0100, Pali Rohár wrote:
> > > > On Wednesday 16 December 2026 15:41:35 Rosen Penev wrote:
> > > > > A Secondary Bus Reset of a Root Port makes the emulated bridge put the
> > > > > link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
> > > > > fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
> > > > > return to their boot ROM on PERST# or power-on, so once their firmware
> > > > > has run, the driver can't be bound to them again until the board is
> > > > > rebooted. A "bus" reset is the only reset method these devices have.
> > > > > 
> > > > > When the port has a reset GPIO, also assert PERST# for as long as
> > > > > PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
> > > > > bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
> > > > > pci_bridge_wait_for_secondary_bus() then waits for the device to come
> > > > > back, as after any bus reset.
> > > > > 
> > > > > Config writes run under pci_lock, a raw spinlock, so do this only when
> > > > > the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
> > > > > reset GPIO at all, keep the hot reset alone.
> > > > > 
> > > > > Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
> > > > > MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
> > > > > reset method is "bus") and binding mwlwifi again: without this patch the
> > > > > driver times out waiting for the boot ROM every time, with it the
> > > > > firmware loads again every time on either radio.
> > > > > 
> > > > > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > > > > ---
> > > > > Changes in v4:
> > > > > - Drop the core patches ("PCI: Save Root Port state before resetting it
> > > > >   with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
> > > > >   instead of implementing reset_root_port(), drive PERST# from the
> > > > >   emulated bridge's Secondary Bus Reset bit, since PERST# resets the
> > > > >   device below the port rather than the port itself (Bjorn).
> > > > > - Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
> > > > > - v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com
> > > > > 
> > > > >  drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
> > > > >  1 file changed, 12 insertions(+), 1 deletion(-)
> > > > > 
> > > > > diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
> > > > > index 4e9544d61622..b08c1aa42b12 100644
> > > > > --- a/drivers/pci/controller/pci-mvebu.c
> > > > > +++ b/drivers/pci/controller/pci-mvebu.c
> > > > > @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
> > > > >  
> > > > >  	case PCI_INTERRUPT_LINE:
> > > > >  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> > > > > +			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
> > > > >  			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
> > > > > -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> > > > > +
> > > > > +			if (reset)
> > > > >  				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
> > > > >  			else
> > > > >  				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
> > > > >  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> > > > > +
> > > > > +			/*
> > > > > +			 * Some devices only fully reset on PERST#, so hold it
> > > > > +			 * for as long as the Secondary Bus Reset is set. Config
> > > > > +			 * writes run under pci_lock, so only a reset GPIO that
> > > > > +			 * can't sleep is usable here.
> > > > > +			 */
> > > > > +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> > > > > +				gpiod_set_value(port->reset_gpio, reset);
> > > > >  		}
> > > > >  		break;
> > > > >  
> > > > > -- 
> > > > > 2.56.1
> > > > > 
> > > > 
> > > > NAK.
> > > > 
> > > > This is mixing two completely different type resets.
> > > > 
> > > > PCI_BRIDGE_CTL_BUS_RESET is triggering the Hot Reset, which is Non-Fundamental Reset.
> > > > PERST# pin is triggering the Warm Reset, which is Fundamental Reset.
> > > > 
> > > > The emulated bridge is implementing the PCIe Root Port and so its config
> > > > space should conform to the PCI Bridge. It should not trigger the Warm reset.
> > > > 
> > > 
> > > This is not set in stone. Technically speaking, PERST# belongs to a Root Port
> > > though the base spec or CEM is not clear in defining it, but we do place the
> > > PERST# signal in the Root Port devicetree nodes.
> > 
> > That is correct. The endpoint device is connected to the Root Port and
> > for resetting the line from the root port (which triggers the reset of
> > the endpoint device) there are many options how to do it: cold reset,
> > warm reset, hot reset, function level reset, (maybe more? I do not
> > remember now).
> > 
> > Warm reset is out-of-band type of reset via PERST# pin and hence it
> > makes sense to define it as part of the Root port.
> > 
> > But it is not important how the Warm reset is done. Theoretically
> > CPU/SoC could have a special register for it (not via GPIO subsystem)
> > and it will do it via its own to pull the PERST# pin. This is for
> > example case when using PCIe switches. They have one upstream PCIe port
> > and N downstream PCIe ports. PERST# pin for each downstream port can be
> > connected to CPU via GPIOs, or they can be controlled via proprietary
> > protocol of the ports of PCIe switch. I saw already saw it that some
> > special/extension of PCIe config space of the PCIe switch ports were
> > used to control PERST# pin of those ports, no GPIO at all.
> > 
> > So how to trigger the Warm reset is the thing of the driver which
> > controls PCIe Root port (GPIO, special thing, proprietary protocol,
> > etc...), and if it is GPIO, it makes sense to be in device tree node.
> > 
> > > But I do agree with you that this is not the *best place* to handle PERST#.
> > > Unfortunately, we do not have hooks in the PCI core to handle PERST# so far.
> > 
> > Maybe it should make sense to define helper function which triggers the
> > Warm Reset on the bus from the specified root port?
> > 
> > Because putting things here and there, in endpoint driver and controller
> > drive, in quirk table and other places... all this makes just a mess
> > without any system.
> > 
> > Anyway, I suggested this about 6 years ago, but nobody supported my idea.
> > Somewhere on the list should be my email with all details.
> > 
> > And we are returning here again.
> > 
> > Lets start with defining a simple API "int pci_warm_reset(struct dev*...);"
> > which will take the root port device and if the PERST# pin is defined in
> > DT, then it will use it for triggering PCIe Warm reset.
> > 
> > And drivers can start using it if they figure out that PCIe wifi card is
> > in broken state (because of HW bugs) from which it cannot be fixed via
> > in-band resets (like hot reset or function level reset).
> > 
> > Any opinion?
> > 
> 
> I agree with the API design. And we do have a proper place to define the API,
> pwrctrl framework. But the problem with controller drivers still parsing and
> owning the PERST# GPIOs is still here. Maybe we can have a callback for such
> controller drivers to assert/deassert PERST# from that API and use native
> control for others. We did discuss such design during the pwrctrl rework, but I
> deferred it due to the lack of real need.

What about doing it in small steps? Controller can provide callback and
if no callback exists then try to use PERST# GPIO from DT, maybe via
that pwrctrl framework?

Later controller drivers step by step, could be cleanup and move their
own logic PERST# logic into pwrctrl framework (or any other which would
fit for PCI subsystem).

But at least provide a direction or way how new drivers or new changes
should be moved. Because right now the logic which belongs to
endpoint/card drivers is spread across whole linux codebase and every
one controller driver is doing PERST# thing on it own.

It is important to note that Warm resets and its timings are defined in
PCIe spec, so controller drivers could be unified and do not have to
implement each one that sleeps and retries for Warm resets (PERST# pin).
This logic is not controller driver specific, but is generic to PCIe at
all. The only specific thing is how to set state of PERST# pin.

I was looking for my old emails and I found these:

https://lore.kernel.org/linux-pci/20211022183808.jdeo7vntnagqkg7g@pali/
- how to extract common code from pcie controller drivers to some helper
  functions or common pci code

https://lore.kernel.org/linux-pci/20210301171221.3d42a55i7h5ubqsb@pali/
- doing hot reset via sysfs

Some ideas from them can be still useful, even when the API was replaced
changed (e.g. to pwrctrl).

Reason why controller drivers are still parsing and owning PERST# GPIO
is that this was not extracted into common code yet.

> > > > If you have a problem with particular endpoint device, which requires
> > > > the PERST# reset, then it is either an issue with the endpoint device or
> > > > with endpoint driver. Afaik mwlwifi driver is not part of the linux
> > > > kernel and when I saw it in the past it was in bad shape, so I would not
> > > > be surprise if it does not work correctly with different types of
> > > > resets. If there is an (HW) issue with device and the Non-fundamental
> > > > reset is not enough, then the device driver should trigger the
> > > > fundamental reset. And not misusing the controller driver for triggering
> > > > the fundamental reset when non-fundamental was requested.
> > > > 
> > > 
> > > FYI: Most of the controller drivers handle PERST# on their own. There is a
> > > pwrctrl framework which is supposed to handle PERST# along with power to the
> > > downstream devices, but most of the controller drivers parse PERST# on their
> > > own. And since we do not have shared GPIO functionality, it becomes problematic
> > > to use PERST# in pwrctrl drivers.
> > > 
> > > - Mani
> > > 
> > > 
> > 
> > So this just proves that hacking the pci-mvebu PCI_BRIDGE_CTL_BUS_RESET
> > does not solve the reported problem at all. If the problematic endpoint
> > device is connected to any other system (e.g. to system which uses any
> > other controller) then the issue stay here. For example if you connect
> > that device on x86 system, the device would not work, because on x86,
> > triggering the PCI_BRIDGE_CTL_BUS_RESET (Hot reset) does not put the
> > endpoint device into fundamental warm reset (which the triggering PERST#
> > is doing).
> > 
> > This change here looks like an unsystematic hack for the out-of-tree
> > mwlwifi driver or hack for the broken PCIe wifi card itself (I saw many
> > of "not so good" wifi cards) which is not able to recover from some bad
> > state.
> 
> Hmm, I agree. There is no evidence that the devices failing to recover from Hot
> Reset can be recovered using PERST# assert+deassert. Maybe it is just this
> device's quirky behaviour after all.
> 
> - Mani
> 
> -- 
> மணிவண்ணன் சதாசிவம்

Yes, exactly.

And from my own experience, I worked with PCIe cards which were possible
to "break" by issuing Hot Reset at some specific time. And the only
working recover step was to do Warm Reset or Cold Reset.

So I'm not surprised that people are trying to issue Warm Reset if
something is broken. But as I said this does not belong to the PCIe Root
port or PCIe controller driver. This is something which is a quirk for
particular PCIe card = endpoint device.
