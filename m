Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672099;
	b=yjfSBajVpYU1+VSv8muLj1eahURfA2doGMB96qUnhZnrYaduyuWHO8qfal/QsILCPDIy
	 UJy3TfNgQEeiqOovy8PQ43d34srAdixWLR+jfywR2JvAGYlQHoJex1bHQbsHIZHCxeTuw
	 KRaQHM7AfntgMTfvYIjfm2MszLC89dqn7kCv9Q9VplOwfjxBDFxPjecJ3xPDduWFO7ZMC
	 BMKLlxpg1amwic6BPs494tIsGQ7LewtGnSdwdbgcXVuzhwHhR8cUsRT2eg3I/uSFV6v3x
	 RrTTndrgBT6328uZJK2kAwgnuTQNlvsQNdd83RTxMYLdMJ5y6MWVpYJzUQlLpGg3+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672099;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BDDQlWemGlihtg5UMMNLrdpzofhMJ4HVAG3B4yNTEjU=;
	b=MlW7u4T91F9BCARJN6Voj+WiJuawRHrmQSwnodXMhhI6M+bcygum+30aFkHKIiyBwtzH
	 0NCcTs0k8fys0F/KWo7fb5U5+9rr9UnGATI7FBW6c11345j1j6/KHvNUUpdoqIltyoRNX
	 db+gVIY0rPb5eGEGn3qicQG93atifXLxbhN3m8k8jI4jLzFo6iliOryhn7TulmOV6Wyfw
	 GDOmGixMqb4jMKIH7G5R9vCKR+HlchZqImjyfjyY2mdVkw7rPIyhRgloqRLxodNf6jZVe
	 cWh4Uev8bW6PI3Aji29tgagrw/janz/xcfNu6REcDLMH2kxdUiZYqLnzBqI2ReFp1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3dcUwKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A4606A31C;
	Mon,  7 Dec 2026 19:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3dcUwKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808A91F00936;
	Mon,  7 Dec 2026 19:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672098;
	bh=BDDQlWemGlihtg5UMMNLrdpzofhMJ4HVAG3B4yNTEjU=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=f3dcUwKxAHaEFdKfKQf1dfv83TziUgsd9lJGN/1zldmQNZC8RW7yGz6s+EqCAyt2K
	 lazSOOgcZHv0Gt7MrSwUaDkXSCAVfoH4S0MiBkzv1BcQDBFr5XQb/5jpWJ5CPvHxHw
	 8meCi6xhq6OlitiQe8TJO70sEPzUX9cVb7YrpywqhjEyHIqUelui9P/nYjB2Iz9X/5
	 4fO+KUBwR3BR2BZNy7ybl1t4/NDoOsR6gpDXgr4AKCRPKfwdHRlxwSWqcyGxYyvzPk
	 wWazE/UTUwI287lUdoijgdjxYoPXYxy66WDUf3DNczDl1d8JmvpzMgdW0UtfIU91zy
	 WOFJksSCUinUw==
Date: Mon, 7 Dec 2026 13:34:57 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-pci@vger.kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>,
	kwilczynski@kernel.org, Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Yuho Choi <dbgh9129@gmail.com>, Koichiro Den <den@valinux.co.jp>,
	Niklas Cassel <cassel@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Hans Zhang <18255117159@163.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] PCI: keystone: Set ks_pcie->pci before requesting the
 error IRQ
Message-ID: <20261207193457.GA1350506@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu.cn>

On Tue, Dec 08, 2026 at 02:56:40AM +0800, Yuanfu Xie wrote:

Remove the double space in subject.  It would be even better if the
subject could say something about why this is important, e.g., what
problem it solves, instead of just restating the code.

Everything an interrupt handler uses must be in place before the
handler is registered.  IIUC the problem here is that
ks_pcie_err_irq_handler() is registered before that's the case.

I think there is or was a kernel option to run handlers immediately on
registration to expose issues like this.

> ks_pcie_probe() registers ks_pcie_err_irq_handler() with IRQF_SHARED
> before it stores the dw_pcie object in ks_pcie->pci.  Once
> devm_request_irq() has returned, any interrupt on that line runs the
> handler, and the first thing the handler does is to read
> ks_pcie->pci->dev.  If that happens before the assignment further down
> in ks_pcie_probe(), the kernel dereferences NULL in hard interrupt
> context and panics:
> 
> BUG: KASAN: null-ptr-deref in ks_pcie_err_irq_handler+0x2d/0x120 [kscombo]
> Read of size 8 at addr 0000000000000000 by task sh/76
> Call Trace:
>  <IRQ>
>  ks_pcie_err_irq_handler+0x2d/0x120 [kscombo]
>  __handle_irq_event_percpu+0x115/0x430
>  handle_irq_event+0x59/0xc0
>  handle_edge_irq+0x1a1/0x360
>  __common_interrupt+0x58/0x120
>  </IRQ>
> RIP: 0010:ks_pcie_err_irq_handler+0x30/0x120 [kscombo]
> CR2: 0000000000000000 CR3: 000000000b08c006 CR4: 0000000000770ef0
> Kernel panic - not syncing: Fatal exception in interrupt

Indent quoted material a couple spaces.

> Move the assignment ahead of devm_request_irq().  The handler only
> reads pci->dev, which is already set there, and nothing else between
> the old and the new location reads ks_pcie->pci.
> 
> Fixes: 0790eb175ee0 ("PCI: keystone: Cleanup error_irq configuration")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.3 in an x86_64 QEMU guest (KASAN, lockdep).  The
> unmodified pci-keystone.c and DWC core sources of that tree were built
> as an out-of-tree module (kscombo above) and bound to a synthetic
> ti,keystone-pcie platform device whose error IRQ line is shared with
> the 16550 UART; a second CPU kept writing to that UART while the driver
> probed.
> 
>   without this patch: NULL deref in ks_pcie_err_irq_handler() in 8 of 8
>     boots with the probe window stretched to 2 s by a kretprobe module,
>     and in 5 of 12 boots with unmodified timing
>   with this patch: no splat in 7 boots with the window stretched and in
>     6 boots with unmodified timing, under the same conditions; in a
>     separate run with a kretprobe counter on the handler, IRQ 4 fired
>     57,678 times during the probe and the handler ran 57,201 times
>   a boot with no UART traffic prints the same kernel messages from the
>     module load onward with and without the patch
>   both module builds are warning-free
> 
>   Rechecked on master (Linux v7.4-rc6, commit 292ac9b693fa) with the
>   unmodified driver, built the same way as an out-of-tree kscombo
>   module from that tree, bound to the same synthetic platform device
>   with the shared 16550 UART IRQ and the kretprobe window stretched to
>   2000 ms: 3 of 3 boots reproduced with the same signature,
>   BUG: KASAN: null-ptr-deref in
>   ks_pcie_err_irq_handler+0x2d/0x120 [kscombo].
> 
> On master the patch was only applied with git am and run through
> checkpatch --strict; it was not built or run there.  A reproducer is
> available privately on request.
> ---
>  drivers/pci/controller/dwc/pci-keystone.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
> index ebf341b45cd6..ce5bc9a4ff15 100644
> --- a/drivers/pci/controller/dwc/pci-keystone.c
> +++ b/drivers/pci/controller/dwc/pci-keystone.c
> @@ -1185,6 +1185,12 @@ static int ks_pcie_probe(struct platform_device *pdev)
>  	if (irq < 0)
>  		return irq;
>  
> +	/*
> +	 * The error IRQ is shared, so the handler can run as soon as it is
> +	 * registered and it dereferences ks_pcie->pci unconditionally.
> +	 */
> +	ks_pcie->pci = pci;
> +
>  	ret = devm_request_irq(dev, irq, ks_pcie_err_irq_handler, IRQF_SHARED,
>  			       "ks-pcie-error-irq", ks_pcie);
>  	if (ret < 0) {
> @@ -1211,7 +1217,6 @@ static int ks_pcie_probe(struct platform_device *pdev)
>  	}
>  
>  	ks_pcie->np = np;
> -	ks_pcie->pci = pci;
>  	ks_pcie->num_lanes = num_lanes;
>  	ks_pcie->phy = phy;
>  
> -- 
> 2.43.0
> 
