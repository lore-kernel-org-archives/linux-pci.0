Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045753;
	b=wASpGeNXGoBYcF8TQbJYP2MSyNT/Wye+adJx8n4bblaV20ZajrleLhKRqbxwZmiw/SZA
	 0mF3o3LbGcALNnScM7JYpWpf+V5v7RYCnHcaIZHKJ096af8UuW0E/b1CazMkobdb0mrkq
	 W4PPPWlKetojIFQAFi88yvVmReiOx5pIet87L82B0NgIeQjqAxSHU8QU47xd2+lc+yiKB
	 he5f1gA/vl0CHwZsk52XKU1t8EjO709KgNV2VRVXdXyBSTsWmyEKzL3P/Xev3If+CPg8h
	 Mnf6LvalTQreazYxDa6UtwhDuW81/4yxHFnNWWKSqGHEfL3kTT98G7R59pFyhLRnZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045753;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nDTxAsRubIMWOsSHHTLr1O/Qitwz7S4MV40x/dtgd/c=;
	b=TctrvpddGI6uxdSu9ZPxNIDePwHg4zhamfPg1JrOxYyduoWIpy2irr2Qp3+/6oKafpTY
	 AE9KFPlNFE2IgXdjfgxzRPqmtJuXJwwbV2obD02JFVBomhAOeTU3+eRnxSfxgC2s5mU6b
	 +3/9LOOdI9lQifYriMw/O5dNXcFCblpW/B0g10bnUYyAXhJSv4cO58baHzOHjZP2b6MxP
	 HyJK6sQOq1sW5Ajb73uLsMVf2V1MwUpM1dVOI9ITqbompLE7A7zKkZWWz5RqkTVATbKq7
	 FYNoTqxNnbR3kRtzV5ge5BKutTf+W9l31+EQ3y95zAFqvCp+39Aru9plxd32yqIRleQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfAzXnot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1868606A31A;
	Wed, 23 Dec 2026 17:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfAzXnot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22671F000D9;
	Wed, 23 Dec 2026 17:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045753;
	bh=nDTxAsRubIMWOsSHHTLr1O/Qitwz7S4MV40x/dtgd/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FfAzXnot1A2Mc3jx5/85lJ6kODFbGD5lJd5b/5Vh+GWlTiviMSTQOO5pjlYeTHN9c
	 MILLkyom+1JUEWJNOP08pYLid1foQF5I1/ikdrEdyDyA7pu9prRsFjVuk+L7oxZcHF
	 axjKJQV8Qwc66g3E2jdPOTOuMaDkHW7UR3WhvjP7cFYx84hvZ3g7xAiFPrFWFM5JGZ
	 yQ9p8PFsS39vxHW/Ne2RMq3/1NueCDDKJcB8i9NJeOkxD7ivSrSyUG9o+zwrm0HjgZ
	 D1+kFo88a8+44hRg1IOvG+3TeiXmVG8K8AsyrJmaDi+bG979Hg65sDUm9OBeOMhShR
	 RTbp7kK8igr1A==
Date: Wed, 23 Dec 2026 22:39:06 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: jeff.hugo@oss.qualcomm.com, slark_xiao@163.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: bus: mhi: host: pci_generic: DW5930e does not come back from
 D3cold on a Latitude 9420
Message-ID: <aywAGJrkVI_vtGcq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com>
 <axafv71RtE4Yt4Aq@debian>
 <20261213024124.3949740-1-sammiee5311@gmail.com>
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
In-Reply-To: <20261213024124.3949740-1-sammiee5311@gmail.com>

On Sun, Dec 13, 2026 at 11:41:24AM +0900, HyeongJun An wrote:
> Hi Mani,
> 
> On Mon, Dec 07, 2026 at 12:07:27PM +0000, Manivannan Sadhasivam wrote:
> > 2f4ddf2bd1ba ACPI: scan: Stop calling acpi_bus_init_power() early
> > 5636eebb7bb1 ACPI: PM: Drop parent state update from acpi_device_get_power()
> >
> > Try reverting them separately and see if it helps. If not, then I'd suggest
> > running git bisect to find the real culprit.
> 
> Thanks for the pointers. I tried both on v7.4-rc6. Reverting
> 2f4ddf2bd1ba (together with its fix b91ad39f29ce, which conflicts
> otherwise) or 5636eebb7bb1 does not change anything. The first resume
> still fails with -22, and the loop repeats about every 58 seconds.
> 
> I then looked for a good kernel to start a bisect from, and found none.
> Mainline 6.1.193, 6.6.164 and 6.12.121 fail too. On these kernels the
> first resume from D3cold after boot works, and the second one fails.
> It starts with the same "Unable to change power state from D3cold to
> D0, device inaccessible", and about 20 seconds later:
> 
>   mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: M3->M0
>   mhi-pci-generic 0000:a5:00.0: failed to resume device: -5
> 
> The recovery then brings the modem back, it runtime suspends again,
> and the failure repeats about every 80 seconds.
> 
> The 6.1 kernel runs without DMA remapping and logs no DMAR faults, but
> it fails the same way. So the DMAR faults look like a result of the
> failure, not its cause.
> 
> So this does not look like a regression. It looks like the modem does
> not fully come back from D3cold on this machine, as you said. I will
> take it to the PCI and ACPI side next, unless you would like me to try
> something on the MHI side first.
> 

Sorry, MHI is hopeless here.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
