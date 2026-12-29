Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555354;
	b=RQDdC4Bz4dYOExE4LURaUnhI0DXKIgjwum52tlTMTMUPAU5ZJ4PfTfs4CJaS9NB0tB7S
	 +2bQ3zApEoz1uiD2FwgP2KPITraWFnXkijNfpqRKuIyolNxihDJg6nc2BF8fgO5osoGFK
	 8fVCfmBXt93ksBaRFGnkdLQuWb8iB5nTbmEovObll/AWuJ0UIKlkfPXZgw5zqM5l4zfVK
	 qQvH3HbMBGe6JVXKjj1YyVLMozPpGCLDtz5AhWW184YI6zgeCKnuhSUs/oZzrcqqHtcbI
	 1eU8yE9yioqcr9uUOkzPqIpKbGH0Uu8eoghSTB6Y1TSSRS2wIAm8Foy8myb1mMTriEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555354;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=T4WB5OPHXZlEyTGiMm+l+6CjjmfWy8gYadXDDTNgOXo=;
	b=u9NEt+FSVJ7nVrttiX0otPuIm0rb4vOMIPJOCNyvsVedUR6qOB+U0NPFemvgJtTVGWUy
	 nhJ/mvGoy42PM2kBvE+xMu0B8Ov4bEOvn/F4WHWTxcA9ywPAcw3u1DqhlYdwpkKcOGHY+
	 vQfWvTgFYD75EudpfL/w/XCd1+p6c3OQ/LXumhshONMxHYyIu86DEtVAb3VRvSvyOAhUk
	 EpXWmO+3E4Ae0j8MJYyZyBouNwx985Ju1NTbP9TWvDFzZyOVTH/jMeCmlLvAxadrv8rvR
	 yDKvtyactjeDH/0d3hXsEhGN5WxJUSnBPMwSiwGU5AK9pz4b4uLAJaPHuRSKCFDY6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFl9gSVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3581E606A31F;
	Tue, 29 Dec 2026 14:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFl9gSVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31E11F000DA;
	Tue, 29 Dec 2026 14:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555354;
	bh=T4WB5OPHXZlEyTGiMm+l+6CjjmfWy8gYadXDDTNgOXo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jFl9gSVQrLrYqpzcPuZ9jk4oaHeJ/aQrAcxRoFHea8jCZ8T5KgxseTHW2QTZLacch
	 zYMCtmuLWdGz0gD3/TOzsu6+ZO1sAiKAaO4ddeGSPXxtGGqRbKdK0jw/1dTeiJHGqv
	 nNvhPvcGTPloS7oiVkYBrm9KWv2srqqONGrJ1xM9zTp1wzwi3+IJExnDeI+oYiPAey
	 3YoXcGSh0bqAaMvOnhiAaeHuYMEwnnZGjuT69g0nyqjIVA7n7ja/3LrFP7tJzIvjPH
	 DpGDRhQ3kpXn1byyYpnu2Nc0nM6bzZ8cwYkhKKhKhBPXxik381gQmIlJwrj4KFTvHV
	 wuYSF0eQAfrSw==
Message-ID: <ec36b004-2237-4861-bcb2-71bc92976a8c@kernel.org>
Date: Tue, 29 Dec 2026 08:42:32 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>,
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 3:44 PM, Mario Limonciello (AMD) wrote:
> On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
> tunneling cannot deliver its own PME as an MSI. The PME for this root
> port is internally shadowed while in D3 and doesn't get properly updated.
> It returns Unsupported Request for the MSI write while the Root Port is
> in D3hot.
> 
> On some platforms this triggers DPC, which disables the tunneled link,
> so a device hot-plugged in this state never enumerates.  This needs to
> be investigated separately.
> 
I got an explanation for this from HW team.  See 7.9.14.3:

"DPC is enabled and is triggered when the downstream port detects an 
unmasked uncorrectable error or when the downstream port receives an 
ERR_FATAL message".

That is - Trigger of 01b limits only the *received* error messages to fatal.

Any unmasked uncorrectable error the ROOT PORT ITSELF detects triggers 
the DPC, *no matter the severity*.
