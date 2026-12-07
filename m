Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645255;
	b=Nf5Nlz8a+YVYif9Vxsmi5zHWTQmN9FqrAkA3EivXGk9RGyMChv5H7YMYYgzBKjAWOxjI
	 fQuxpOgM/yQvAFxW9HMGMnblKeVMm5exO+RWAXfx33JLeO03OqCRod1ivSM5+ChY/AMfw
	 6YEGYOkCHM5AlvMqLmIctmVkmOpND1fE5MjOqRVx1QFgehT+6MTeTZxhFbQolK41b6UHl
	 8SolpKXB9i4NEA/ZY62frsQMDQy3cFICe0DwdvhdlfGqb+ujIBs0kakMTRt2/bwL3PBD9
	 Qe2gpeoCJoIUPfxy7EONS/PBoBU6oVwyB00E9T16GmxU6HnNz794ZS7qn2JRxn5aOWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645255;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bFe6daseyG7Il94TBcnyz4i14Wv2e7T1HsCYifefU+w=;
	b=ozXZXtD7w9WmVX8NlFdYnYOEZGjaD0h2/XzE3pCIKCfI/YRI/8Vbyn0oBwBZc0hcTobC
	 33j6woF/MjEUFfP6yCU3TqwoHyt+fSplNWAIHA/UjLQFE7S9m6CynEpKrojury3VeUI/z
	 NoTIAFyd2KnvQXW/gTQDTivtZDo+ey+Jadu3LwFDT1tFpTtivXYM1EIuv54FCY5Hn/pv7
	 RlUZVmGCEoRqiX5oxB1xADHzSv+Vc90UHLlDFrvmE2futq4A/CfvjoCCMIX1FAvBzrech
	 LvPKj7k+3XKl23vNxZvWZriQJC1taq+TgTuG3+69ZBTYhQ1IS9iE8J2R1gjJbdoxSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRRvtJ6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B76606A31F;
	Mon,  7 Dec 2026 12:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRRvtJ6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951931F0093B;
	Mon,  7 Dec 2026 12:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645255;
	bh=bFe6daseyG7Il94TBcnyz4i14Wv2e7T1HsCYifefU+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TRRvtJ6hVwmfHCMFpEND9ohn0t1ObALrkEG5W4P75fShaUk7iQ+r0q5wiQ0bj0BF5
	 UWQSX1goCaChvwBNewGCJjAJzygFHubQ6sQKvAEiIi3qMZ7PgMLkPX3bPgSgNV7vmp
	 N3pXBUDVJnv6eclUkGOmkNlTeG7RafoP4XzB3FcZUCI7lEBlSPCM8c5wdTVnzTPPGO
	 +xFwOYXQtWMwNWlLga/xX1+8RaINYr9SfBkHj1C95XnKEg37C1rGg8r6wvVKiGebPE
	 xNS9imvH3bqPjpYdCuIKTRf6wRwmOs/UUdynw1B2I1wzDc7ssBKOYXnL1qmCEQXa9e
	 4w6TYp7T4zN6w==
Date: Mon, 7 Dec 2026 17:37:27 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Slark Xiao <slark_xiao@163.com>, mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-pci@vger.kernel.org
Subject: Re: bus: mhi: host: pci_generic: DW5930e does not come back from
 D3cold on a Latitude 9420
Message-ID: <axafv71RtE4Yt4Aq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com>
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
In-Reply-To: <20261106141605.2918662-1-sammiee5311@gmail.com>

Hi,

On Fri, Nov 06, 2026 at 11:16:05PM +0900, HyeongJun An wrote:
> Hello Mani,
> 
> On a Dell Latitude 9420, the Foxconn DW5930e (105b:e0b0, firmware
> T99W175.F0.1.0.0.9.DF.015) fails every runtime resume from D3cold. I
> would like to ask which way you want it fixed before I send anything.
> 
> The modem sits under root port 00:1c.4. The modem's _PR0 and _PR3 and
> the root port's _PR0 all use the same ACPI power resource
> (\_SB.PC00.RP05.PXP_). When the modem runtime suspends, it goes to
> D3cold. On 7.4-rc1 the first resume after boot gives this, and the
> modem is gone until reboot:
> 
> [   24.704019] mhi-pci-generic 0000:a5:00.0: Unable to change power state from D3cold to D0, device inaccessible
> [   24.706039] mhi-pci-generic 0000:a5:00.0: Unable to change power state from D3cold to D0, device inaccessible
> [   24.706667] mhi mhi0: Resuming from non M3 state (SYS ERROR)
> [   24.707418] mhi-pci-generic 0000:a5:00.0: failed to resume device: -22
> [   24.707731] mhi-pci-generic 0000:a5:00.0: device recovery started
> [   24.728030] mhi-pci-generic 0000:a5:00.0: Unable to change power state from D3cold to D0, device inaccessible

'Unable to change power state from D3cold to D0, device inaccessible' log gives
you the indication that the device is dead. So MHI can't do much here and
even the recovery won't bring back the device if the power to the device was
truly lost.

> [   24.730020] mhi-pci-generic 0000:a5:00.0: reset
> [   26.742093] pcieport 0000:00:1c.4: unlocked secondary bus reset via: pci_reset_bus_function+0x1a9/0x1d0
> [   26.885444] mhi mhi0: Requested to power ON
> [   26.885794] mhi mhi0: Power on setup success
> [   47.157078] mhi-pci-generic 0000:a5:00.0: failed to power up MHI controller
> 
> On 7.3-rc7, Ubuntu's 7.0 and a mainline 6.15.11, the reset brings it
> back to mission mode instead. The mhi_pci_status_cb() then calls
> pm_runtime_allow(), the modem runtime suspends to D3cold again, and the
> same failure repeats every 58 seconds (7.3-rc7) or 79 seconds (7.0,
> 6.15.11). After 3 to 20 rounds the reset fails with "Failed to reset
> MHI due to syserr state" and the modem is gone. On 7.0, and in the
> first rounds on 6.15.11, the resume fails with "Did not enter M0
> state, MHI state: M3, PM state: M3->M0" and -5 instead of -22. These
> kernels also log DMAR write faults from a5:00.0 in every round. 7.4-rc1
> logged none.
> 
> Setting d3cold_allowed=0 on the modem from boot stops all of this.
> There are no errors, runtime suspend to D3hot works, and s2idle works.
> But then 00:1c.4 stays in D0, and the PCH never reaches S0ix (SLP_S0
> residency 0, SPB not power gated). So disabling D3cold looks like the
> wrong fix on this machine.
> 

MHI driver handles the D3Cold to D0 transition well if the device is back during
resume. But it looks like the device is not fully back again.

> Is this modem expected to resume from D3cold with M3 -> M0 at all?

Yes, most of the platforms do retain power during suspend (especially during
runtime suspend).

> If
> not, should the driver treat a resume from D3cold as a cold start
> instead of going through the recovery?

The sequence is, the driver attempts M3->M0 transition (most common flow) and if
it fails then it assumes that the power was lost and it tries recovery.

> Or does this look like a
> platform problem with how PXP_ is turned back on, in which case I will
> take it to the PCI and ACPI side.
> 

I guess the issue is in the PCI/ACPI layer. I asked LLM to do a visual bisect
and it spotted below commits which could be the culprit:

2f4ddf2bd1ba ACPI: scan: Stop calling acpi_bus_init_power() early
5636eebb7bb1 ACPI: PM: Drop parent state update from acpi_device_get_power()

Try reverting them separately and see if it helps. If not, then I'd suggest
running git bisect to find the real culprit. In any case, please keep me in loop
as I'm curious to know what breaks the power sequencing during suspend.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
