Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936032;
	b=D/HMyEno2mPsOPXOoC2xPzZICJE+ybvDd3xS3tQdUqhjjtHbbtvmSZCgQTKmq3YxrHIy
	 srYaacqX+UjUAX+ozLXCC3v9/QikkIQxSo2Yg6xwyn+J1C8ghNFcn2dgZkxgP8q4G8uAn
	 oMf7aqORskxnGIlAK3DrLDKJvRnUR7icnwY0ivkyWrGhcfTCngA92ETAzmRQ7fhPSbkg2
	 ZEkd6jwJ7Wzo3wKSSfxBslQ+6zPiCiIRT6ynX1XwxsgE0Icfwkvi3LlbswH3dMdLy3Z7Y
	 fu6UWb60yM9JceP1zT2ONw9cW8jEcbIaHBZulepHJL0KJwN6GUSuOQA26zxyvZcnfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KardZDxjbNIhwRYOqN4nbN/kzzzpzVHKOtIsuDavK+w=;
	b=qo2lWOySXxI2kYTUBNVODT45zp+KqLCGkLeNbrMTn+5puz6uGv3lbhBVm5y2MVTbf6r+
	 WrFa8C7DIYaNiKq9i7HqDEcsOWa7yt8ckybtdxLO1Eg5LyPU0fRPFxXsW5SFJ5i2e4dRo
	 0ighjvhIfNhO5XdkQBOJQvWycnFO69ik0DSi6Ezj+08UcuYWuqaiGQz7o9xaYWS15IKu1
	 j4VwWYgv3oWJMRGvc87PeXBvxO1Nr+rNa0Gdmbck3kgLcVURQfuES8QZ0kFfH3NlWzGP3
	 LA1aYkatlHwS8pq7NIBNLyxe3lNNBNVL91kTpy8zg7SZrGM2TSB/IZs+OS/OHzboDaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2lu8ra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DA4606A31A;
	Thu, 10 Dec 2026 20:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2lu8ra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294AE1F0092B;
	Thu, 10 Dec 2026 20:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936032;
	bh=KardZDxjbNIhwRYOqN4nbN/kzzzpzVHKOtIsuDavK+w=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Ay2lu8raHVni3XEBOLj6Y+DAJht76so17v6oT+MqA6BYt6WXSf/w3PiLa5qgNcjHa
	 xZToUtMAM2eINyY8LiOXeB1joLLdf8zmGqDiNNc2z4awIKtySm1mulmok8HzKxZ6Qw
	 cCpIDv1FBkpEV7XoxCseRYjXkpNZB/J3AKS7qtb3KXeO83Hrw73N7ssAin8H47e+6v
	 4x1Sa+F6s4Ko8/xqGhKLpWE+FYLgSjL/5DCZeAzO435DstbM7MIhC00rggdCBQ/Mx8
	 xVXzVowuhB8lfxjfxgfXMgK+MGfUrf/eaF85jzTJaTePCblGCNN4u6EV/1mdx58z0n
	 3bsdZx8P1jyQw==
Date: Thu, 10 Dec 2026 14:53:51 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Fix kernel oops on user-mode external aborts
Message-ID: <20261210205351.GA1760965@bhelgaas>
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
In-Reply-To: <20261124131432.695946-1-stefan.ghetu@nxp.com>

On Tue, Nov 24, 2026 at 03:14:32PM +0200, Stefan Ghetu wrote:
> From: Richard Zhu <hongxing.zhu@nxp.com>
> 
> When a user-space process (e.g., memtool) accesses an OP-TEE protected
> memory region, the SoC raises an external abort (FSR code 8). The
> imx6q_pcie_abort_handler() registered for this fault code attempts to
> decode the faulting instruction by directly dereferencing the saved PC:
> 
>     unsigned long instr = *(unsigned long *)pc;
> 
> However, for user-mode aborts, the PC points to user-space memory. This
> unchecked dereference from kernel mode triggers a secondary domain fault,
> which is not hooked by any handler. The fault then escalates to an
> "Internal error: Oops" and crashes the kernel:
> 
>     Unhandled fault: page domain fault (0x01b) at 0x006e3316
>     Internal error: : 1b [#1] SMP ARM
>     CPU: 0 UID: 0 PID: 1415 Comm: memtool
>     PC is at imx6q_pcie_abort_handler+0x4/0x7c
>     LR is at do_DataAbort+0x3c/0xb0
> 
> The abort handler was designed only for kernel-mode PCIe configuration or
> I/O space accesses and never hardened for user-mode faults.
> 
> Fix this by:
> 
> 1. Checking if the abort occurred in user mode and returning early to let
>    the normal fault path deliver SIGBUS to the faulting task (as already
>    specified in the hook_fault_code() registration).
> 
> 2. Using get_kernel_nofault() to safely read the instruction for
>    kernel-mode aborts, preventing recursive faults if the kernel PC is
>    invalid.
> 
> This ensures user-mode aborts are handled gracefully without crashing the
> kernel, while preserving the existing fixup behavior for legitimate
> kernel-mode PCIe access faults.

A SIGBUG is definitely better than a kernel crash, so this is good.

I think the SIGBUS is different than the behavior users would see on
other arches, isn't it?  E.g., on x86, MMIO reads that terminate with
a PCIe error like Completion Timeout or Unsupported Request typically
look like reading ~0 data to a user program with no SIGBUS (and that's
what this function does for kernel reads).

This mentions OP-TEE specifically, but I suppose the SIGBUS behavior
also applies to accesses to a PCIe device that is powered off or
doesn't respond?

> Fixes: 415b6185c541 ("PCI: imx6: Fix config read timeout handling")
> Signed-off-by: Sahil Malhotra <sahil.malhotra@nxp.com>
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
>  drivers/pci/controller/dwc/pci-imx6.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> index 0377d72b54ea6..9a9cc35f6559f 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> @@ -669,8 +669,24 @@ static int imx6q_pcie_abort_handler(unsigned long addr,
>  		unsigned int fsr, struct pt_regs *regs)
>  {
>  	unsigned long pc = instruction_pointer(regs);
> -	unsigned long instr = *(unsigned long *)pc;
> -	int reg = (instr >> 12) & 15;
> +	unsigned long instr;
> +	int reg;
> +
> +	/*
> +	 * This handler is only for kernel-mode PCIe config/IO space accesses.
> +	 * User-mode aborts must be handled by the normal fault path, which will
> +	 * deliver SIGBUS to the faulting task. Dereferencing a user-mode PC
> +	 * from kernel context triggers a secondary fault that escalates to an
> +	 * unhandled kernel oops.
> +	 */
> +	if (user_mode(regs))
> +		return 1;
> +
> +	/* Safely read the faulting instruction to prevent recursive faults */
> +	if (get_kernel_nofault(instr, (unsigned long *)pc))
> +		return 1;
> +
> +	reg = (instr >> 12) & 15;
>  
>  	/*
>  	 * If the instruction being executed was a read,
> -- 
> 2.53.0
> 
